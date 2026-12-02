package com.deu.kickboard.controller;

import com.deu.kickboard.domain.Member;
import com.deu.kickboard.exception.BusinessException;
import com.deu.kickboard.exception.DataAccessJdbcException;
import com.deu.kickboard.service.KickboardService;
import jakarta.servlet.http.HttpSession;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.TypeMismatchException;
import org.springframework.http.HttpStatus;
import org.springframework.http.HttpStatusCode;
import org.springframework.ui.ExtendedModelMap;
import org.springframework.web.ErrorResponse;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.servlet.ModelAndView;

import java.util.List;

@ControllerAdvice
public class GlobalExceptionHandler {
    private static final Logger LOGGER = LoggerFactory.getLogger(GlobalExceptionHandler.class);

    private final KickboardService kickboardService;

    public GlobalExceptionHandler(KickboardService kickboardService) {
        this.kickboardService = kickboardService;
    }

    @ExceptionHandler(BusinessException.class)
    public ModelAndView handleBusinessException(BusinessException exception, HttpSession session) {
        return error(HttpStatus.BAD_REQUEST, exception.getMessage(), session);
    }

    @ExceptionHandler(DataAccessJdbcException.class)
    public ModelAndView handleDataAccessException(DataAccessJdbcException exception, HttpSession session) {
        LOGGER.error("JDBC operation failed", exception);
        return error(HttpStatus.INTERNAL_SERVER_ERROR, exception.getMessage(), session);
    }

    @ExceptionHandler(Exception.class)
    public ModelAndView handleException(Exception exception, HttpSession session) {
        if (exception instanceof TypeMismatchException) {
            return error(HttpStatus.BAD_REQUEST, "요청 경로와 입력값을 확인해 주세요.", session);
        }
        if (exception instanceof ErrorResponse response && response.getStatusCode().is4xxClientError()) {
            String message = response.getStatusCode().value() == 404
                    ? "요청하신 페이지를 찾을 수 없습니다." : "요청 경로와 입력값을 확인해 주세요.";
            return error(response.getStatusCode(), message, session);
        }
        LOGGER.error("Unexpected web request failure", exception);
        return error(HttpStatus.INTERNAL_SERVER_ERROR, "요청을 처리하는 중 오류가 발생했습니다.", session);
    }

    private ModelAndView error(HttpStatusCode status, String message, HttpSession session) {
        List<Member> members;
        try {
            members = kickboardService.getAllMembers();
        } catch (RuntimeException exception) {
            LOGGER.warn("Could not load members for the error page", exception);
            members = List.of();
        }
        ExtendedModelMap model = new ExtendedModelMap();
        MemberSessionHelper.populateHeader(model, session, members);
        model.addAttribute("errorDetail", message);
        model.addAttribute("errorStatus", status.value());
        return new ModelAndView("error", model, status);
    }
}
