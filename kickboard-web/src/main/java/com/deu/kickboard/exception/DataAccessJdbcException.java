package com.deu.kickboard.exception;

import java.sql.SQLException;

public class DataAccessJdbcException extends RuntimeException {
    private final int errorCode;
    private final String sqlState;

    public DataAccessJdbcException(String message, SQLException cause) {
        super(message, cause);
        this.errorCode = cause.getErrorCode();
        this.sqlState = cause.getSQLState();
    }

    public int getErrorCode() {
        return errorCode;
    }

    public String getSqlState() {
        return sqlState;
    }
}
