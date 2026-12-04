--------------------------------------------------------
--  파일이 생성됨 - 금요일-12월-04-2026   
--------------------------------------------------------
--------------------------------------------------------
--  DDL for Sequence SEQ_MAINT_JOB
--------------------------------------------------------

   CREATE SEQUENCE  "C##KICKBOARD"."SEQ_MAINT_JOB"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 20 NOCACHE  NOORDER  NOCYCLE  NOKEEP  NOSCALE  GLOBAL ;
--------------------------------------------------------
--  DDL for Sequence SEQ_PAYMENT_NO
--------------------------------------------------------

   CREATE SEQUENCE  "C##KICKBOARD"."SEQ_PAYMENT_NO"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 35 NOCACHE  NOORDER  NOCYCLE  NOKEEP  NOSCALE  GLOBAL ;
--------------------------------------------------------
--  DDL for Sequence SEQ_PENALTY_NO
--------------------------------------------------------

   CREATE SEQUENCE  "C##KICKBOARD"."SEQ_PENALTY_NO"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 19 NOCACHE  NOORDER  NOCYCLE  NOKEEP  NOSCALE  GLOBAL ;
--------------------------------------------------------
--  DDL for Sequence SEQ_RENTAL_ID
--------------------------------------------------------

   CREATE SEQUENCE  "C##KICKBOARD"."SEQ_RENTAL_ID"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 40 NOCACHE  NOORDER  NOCYCLE  NOKEEP  NOSCALE  GLOBAL ;
--------------------------------------------------------
--  DDL for Sequence SEQ_REPORT_ID
--------------------------------------------------------

   CREATE SEQUENCE  "C##KICKBOARD"."SEQ_REPORT_ID"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 22 NOCACHE  NOORDER  NOCYCLE  NOKEEP  NOSCALE  GLOBAL ;
--------------------------------------------------------
--  DDL for Table 개인회원
--------------------------------------------------------

  CREATE TABLE "C##KICKBOARD"."개인회원" 
   (	"회원ID" VARCHAR2(20 BYTE), 
	"비밀번호" VARCHAR2(20 BYTE), 
	"이름" VARCHAR2(20 BYTE), 
	"생년월일" DATE, 
	"연락처" VARCHAR2(20 BYTE), 
	"보유포인트" NUMBER DEFAULT 0, 
	"가입일" DATE DEFAULT SYSDATE, 
	"등급명" VARCHAR2(20 BYTE)
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table 결제내역
--------------------------------------------------------

  CREATE TABLE "C##KICKBOARD"."결제내역" 
   (	"결제번호" NUMBER, 
	"대여번호" NUMBER, 
	"결제금액" NUMBER, 
	"결제수단" VARCHAR2(50 BYTE), 
	"결제상태" VARCHAR2(30 BYTE)
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table 대여이력
--------------------------------------------------------

  CREATE TABLE "C##KICKBOARD"."대여이력" 
   (	"대여번호" NUMBER, 
	"회원ID" VARCHAR2(20 BYTE), 
	"기기ID" VARCHAR2(20 BYTE), 
	"대여시작일시" DATE, 
	"대여종료일시" DATE, 
	"시작위도" NUMBER(10,6), 
	"시작경도" NUMBER(10,6), 
	"종료위도" NUMBER(10,6), 
	"종료경도" NUMBER(10,6), 
	"총이용거리" NUMBER DEFAULT 0
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table 등급정책
--------------------------------------------------------

  CREATE TABLE "C##KICKBOARD"."등급정책" 
   (	"등급명" VARCHAR2(20 BYTE), 
	"할인율" NUMBER, 
	"우선예약권한" VARCHAR2(10 BYTE)
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table 벌금부과
--------------------------------------------------------

  CREATE TABLE "C##KICKBOARD"."벌금부과" 
   (	"벌금번호" NUMBER, 
	"대여번호" NUMBER, 
	"구역ID" VARCHAR2(20 BYTE), 
	"부과일시" DATE, 
	"최종벌금액" NUMBER, 
	"납부여부" VARCHAR2(10 BYTE)
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table 신고관리
--------------------------------------------------------

  CREATE TABLE "C##KICKBOARD"."신고관리" 
   (	"신고번호" NUMBER, 
	"회원ID" VARCHAR2(20 BYTE), 
	"기기ID" VARCHAR2(20 BYTE), 
	"신고유형" VARCHAR2(20 BYTE), 
	"신고내용" VARCHAR2(1000 BYTE), 
	"처리상태" VARCHAR2(30 BYTE), 
	"신고일시" DATE
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table 신고사진
--------------------------------------------------------

  CREATE TABLE "C##KICKBOARD"."신고사진" 
   (	"사진ID" VARCHAR2(20 BYTE), 
	"신고번호" NUMBER, 
	"사진URL" VARCHAR2(1000 BYTE)
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table 재배치이력
--------------------------------------------------------

  CREATE TABLE "C##KICKBOARD"."재배치이력" 
   (	"재배치번호" NUMBER, 
	"기기ID" VARCHAR2(20 BYTE), 
	"수거위도" NUMBER(10,6), 
	"수거경도" NUMBER(10,6), 
	"재배치위도" NUMBER(10,6), 
	"재배치경도" NUMBER(10,6), 
	"처리일시" DATE
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table 정비부품
--------------------------------------------------------

  CREATE TABLE "C##KICKBOARD"."정비부품" 
   (	"부품코드" VARCHAR2(20 BYTE), 
	"부품명" VARCHAR2(40 BYTE), 
	"단가" NUMBER, 
	"재고수량" NUMBER
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table 정비부품사용
--------------------------------------------------------

  CREATE TABLE "C##KICKBOARD"."정비부품사용" 
   (	"작업번호" NUMBER, 
	"기기ID" VARCHAR2(20 BYTE), 
	"부품코드" VARCHAR2(20 BYTE), 
	"사용수량" NUMBER
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table 정비작업
--------------------------------------------------------

  CREATE TABLE "C##KICKBOARD"."정비작업" 
   (	"작업번호" NUMBER, 
	"기기ID" VARCHAR2(20 BYTE), 
	"작업일시" DATE, 
	"작업유형" VARCHAR2(20 BYTE), 
	"소요시간" NUMBER
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table 주차금지구역
--------------------------------------------------------

  CREATE TABLE "C##KICKBOARD"."주차금지구역" 
   (	"구역ID" VARCHAR2(20 BYTE), 
	"구역명" VARCHAR2(50 BYTE), 
	"중심위도" NUMBER(10,6), 
	"중심경도" NUMBER(10,6), 
	"반경" NUMBER, 
	"위험등급" VARCHAR2(10 BYTE), 
	"기본벌금액" NUMBER
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table 킥보드
--------------------------------------------------------

  CREATE TABLE "C##KICKBOARD"."킥보드" 
   (	"기기ID" VARCHAR2(20 BYTE), 
	"모델명" VARCHAR2(30 BYTE), 
	"제조일자" DATE, 
	"누적주행거리" NUMBER DEFAULT 0, 
	"배터리잔량" NUMBER, 
	"위도" NUMBER(10,6), 
	"경도" NUMBER(10,6), 
	"기기상태" VARCHAR2(12 BYTE)
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
REM INSERTING into C##KICKBOARD."개인회원"
SET DEFINE OFF;
Insert into C##KICKBOARD."개인회원" ("회원ID","비밀번호","이름","생년월일","연락처","보유포인트","가입일","등급명") values ('user01','pass93','강태윤',to_date('95/11/05','RR/MM/DD'),'010-4321-0987',0,to_date('26/05/16','RR/MM/DD'),'그린');
Insert into C##KICKBOARD."개인회원" ("회원ID","비밀번호","이름","생년월일","연락처","보유포인트","가입일","등급명") values ('user02','pass12','최예은',to_date('02/11/03','RR/MM/DD'),'010-1234-5678',24000,to_date('26/05/24','RR/MM/DD'),'실버');
Insert into C##KICKBOARD."개인회원" ("회원ID","비밀번호","이름","생년월일","연락처","보유포인트","가입일","등급명") values ('user03','pass74','윤시우',to_date('92/03/14','RR/MM/DD'),'010-7654-3210',3500,to_date('26/05/03','RR/MM/DD'),'골드');
Insert into C##KICKBOARD."개인회원" ("회원ID","비밀번호","이름","생년월일","연락처","보유포인트","가입일","등급명") values ('user04','pass09','김지민',to_date('01/06/14','RR/MM/DD'),'010-2345-6789',150,to_date('26/05/27','RR/MM/DD'),'그린');
Insert into C##KICKBOARD."개인회원" ("회원ID","비밀번호","이름","생년월일","연락처","보유포인트","가입일","등급명") values ('user05','pass55','이준우',to_date('98/10/08','RR/MM/DD'),'010-8765-4321',8200,to_date('26/05/09','RR/MM/DD'),'실버');
Insert into C##KICKBOARD."개인회원" ("회원ID","비밀번호","이름","생년월일","연락처","보유포인트","가입일","등급명") values ('user06','pass31','정하윤',to_date('94/07/22','RR/MM/DD'),'010-5678-9012',0,to_date('26/05/20','RR/MM/DD'),'그린');
Insert into C##KICKBOARD."개인회원" ("회원ID","비밀번호","이름","생년월일","연락처","보유포인트","가입일","등급명") values ('user07','pass88','박건우',to_date('03/02/28','RR/MM/DD'),'010-3456-7890',11000,to_date('26/05/13','RR/MM/DD'),'VIP');
Insert into C##KICKBOARD."개인회원" ("회원ID","비밀번호","이름","생년월일","연락처","보유포인트","가입일","등급명") values ('user08','pass23','장재혁',to_date('97/05/18','RR/MM/DD'),'010-6789-0123',4500,to_date('26/04/28','RR/MM/DD'),'골드');
Insert into C##KICKBOARD."개인회원" ("회원ID","비밀번호","이름","생년월일","연락처","보유포인트","가입일","등급명") values ('user09','pass46','강다은',to_date('99/08/21','RR/MM/DD'),'010-3210-9876',900,to_date('26/05/25','RR/MM/DD'),'그린');
Insert into C##KICKBOARD."개인회원" ("회원ID","비밀번호","이름","생년월일","연락처","보유포인트","가입일","등급명") values ('user10','pass02','조현우',to_date('00/03/02','RR/MM/DD'),'010-9012-3456',0,to_date('26/05/06','RR/MM/DD'),'실버');
Insert into C##KICKBOARD."개인회원" ("회원ID","비밀번호","이름","생년월일","연락처","보유포인트","가입일","등급명") values ('user11','pass61','박수아',to_date('96/01/30','RR/MM/DD'),'010-2109-8765',13500,to_date('26/05/11','RR/MM/DD'),'골드');
Insert into C##KICKBOARD."개인회원" ("회원ID","비밀번호","이름","생년월일","연락처","보유포인트","가입일","등급명") values ('user12','pass15','최민수',to_date('01/12/25','RR/MM/DD'),'010-5432-1098',2700,to_date('26/05/23','RR/MM/DD'),'그린');
Insert into C##KICKBOARD."개인회원" ("회원ID","비밀번호","이름","생년월일","연락처","보유포인트","가입일","등급명") values ('user13','pass07','정우진',to_date('97/09/12','RR/MM/DD'),'010-7890-1234',600,to_date('26/05/14','RR/MM/DD'),'그린');
Insert into C##KICKBOARD."개인회원" ("회원ID","비밀번호","이름","생년월일","연락처","보유포인트","가입일","등급명") values ('user14','pass44','한승민',to_date('99/02/17','RR/MM/DD'),'010-4567-8901',19000,to_date('26/05/08','RR/MM/DD'),'VIP');
Insert into C##KICKBOARD."개인회원" ("회원ID","비밀번호","이름","생년월일","연락처","보유포인트","가입일","등급명") values ('user15','pass52','김도현',to_date('98/04/25','RR/MM/DD'),'010-6543-2109',0,to_date('26/05/21','RR/MM/DD'),'그린');
Insert into C##KICKBOARD."개인회원" ("회원ID","비밀번호","이름","생년월일","연락처","보유포인트","가입일","등급명") values ('user16','pass69','이서연',to_date('02/05/11','RR/MM/DD'),'010-8901-2345',5300,to_date('26/05/22','RR/MM/DD'),'실버');
Insert into C##KICKBOARD."개인회원" ("회원ID","비밀번호","이름","생년월일","연락처","보유포인트","가입일","등급명") values ('user17','pass17','송지아',to_date('95/03/12','RR/MM/DD'),'010-1111-2222',1000,to_date('26/05/26','RR/MM/DD'),'그린');
Insert into C##KICKBOARD."개인회원" ("회원ID","비밀번호","이름","생년월일","연락처","보유포인트","가입일","등급명") values ('user18','pass18','유재석',to_date('92/08/14','RR/MM/DD'),'010-3333-4444',5500,to_date('26/05/27','RR/MM/DD'),'실버');
Insert into C##KICKBOARD."개인회원" ("회원ID","비밀번호","이름","생년월일","연락처","보유포인트","가입일","등급명") values ('user19','pass19','김태리',to_date('99/11/22','RR/MM/DD'),'010-5555-6666',12000,to_date('26/05/27','RR/MM/DD'),'골드');
Insert into C##KICKBOARD."개인회원" ("회원ID","비밀번호","이름","생년월일","연락처","보유포인트","가입일","등급명") values ('user20','pass20','남주혁',to_date('98/02/01','RR/MM/DD'),'010-7777-8888',0,to_date('26/05/28','RR/MM/DD'),'그린');
Insert into C##KICKBOARD."개인회원" ("회원ID","비밀번호","이름","생년월일","연락처","보유포인트","가입일","등급명") values ('user21','pass21','박보검',to_date('01/06/16','RR/MM/DD'),'010-9999-0000',21000,to_date('26/05/28','RR/MM/DD'),'VIP');
Insert into C##KICKBOARD."개인회원" ("회원ID","비밀번호","이름","생년월일","연락처","보유포인트","가입일","등급명") values ('user22','pass22','한소희',to_date('97/12/30','RR/MM/DD'),'010-1212-3434',3000,to_date('26/05/29','RR/MM/DD'),'실버');
Insert into C##KICKBOARD."개인회원" ("회원ID","비밀번호","이름","생년월일","연락처","보유포인트","가입일","등급명") values ('user23','pass23','차은우',to_date('02/04/15','RR/MM/DD'),'010-4545-6767',800,to_date('26/05/29','RR/MM/DD'),'그린');
Insert into C##KICKBOARD."개인회원" ("회원ID","비밀번호","이름","생년월일","연락처","보유포인트","가입일","등급명") values ('user24','pass24','이지은',to_date('94/05/16','RR/MM/DD'),'010-7878-9090',14500,to_date('26/05/30','RR/MM/DD'),'골드');
Insert into C##KICKBOARD."개인회원" ("회원ID","비밀번호","이름","생년월일","연락처","보유포인트","가입일","등급명") values ('user25','pass25','안효섭',to_date('96/10/24','RR/MM/DD'),'010-2323-4545',0,to_date('26/05/30','RR/MM/DD'),'그린');
Insert into C##KICKBOARD."개인회원" ("회원ID","비밀번호","이름","생년월일","연락처","보유포인트","가입일","등급명") values ('user26','pass26','전여빈',to_date('93/07/26','RR/MM/DD'),'010-6767-8989',4200,to_date('26/05/31','RR/MM/DD'),'실버');
REM INSERTING into C##KICKBOARD."결제내역"
SET DEFINE OFF;
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (27,27,2500,null,'결제대기');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (28,30,1000,'신용카드','결제완료');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (29,29,1900,null,'결제대기');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (30,28,1900,'신용카드','결제완료');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (33,33,86350,null,'결제대기');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (1,1,2500,'신용카드','결제완료');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (2,2,1500,'카카오페이','결제완료');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (3,3,4000,'네이버페이','결제완료');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (4,4,1800,'신용카드','결제완료');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (5,5,2200,'토스페이','결제완료');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (6,6,4500,'신용카드','결제완료');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (7,7,1200,'카카오페이','결제완료');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (8,8,6000,'신용카드','결제완료');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (9,9,2000,'네이버페이','결제완료');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (10,10,2100,'토스페이','결제완료');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (11,11,1000,'카카오페이','결제완료');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (12,12,0,null,'결제대기');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (13,13,0,null,'결제대기');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (14,14,0,null,'결제대기');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (15,15,0,null,'결제대기');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (16,16,0,null,'결제대기');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (17,17,3250,'신용카드','결제완료');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (18,18,2500,'카카오페이','결제완료');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (19,19,4000,'네이버페이','결제완료');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (21,21,7000,'신용카드','결제완료');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (22,22,2800,'카카오페이','결제완료');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (23,23,3250,'토스페이','결제완료');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (24,24,0,null,'결제대기');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (25,25,0,null,'결제대기');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (26,26,0,null,'결제대기');
Insert into C##KICKBOARD."결제내역" ("결제번호","대여번호","결제금액","결제수단","결제상태") values (34,38,1300,null,'결제대기');
REM INSERTING into C##KICKBOARD."대여이력"
SET DEFINE OFF;
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (27,'user05','KB-005',to_date('26/11/14','RR/MM/DD'),to_date('26/11/14','RR/MM/DD'),37.565812,126.975123,37.4982,127.027,0);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (28,'user02','KB-009',to_date('26/12/03','RR/MM/DD'),to_date('26/12/03','RR/MM/DD'),37.551203,126.924812,37.551203,126.924812,0);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (30,'user01','KB-005',to_date('26/12/03','RR/MM/DD'),to_date('26/12/03','RR/MM/DD'),37.4982,127.027,37.4982,127.027,0);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (31,'user05','KB-014',to_date('26/12/03','RR/MM/DD'),null,35.159412,129.162354,null,null,0);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (32,'user05','KB-005',to_date('26/12/03','RR/MM/DD'),null,37.4982,127.027,null,null,0);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (33,'user02','KB-004',to_date('26/12/03','RR/MM/DD'),to_date('26/12/03','RR/MM/DD'),35.120451,129.041235,35.1448,129.032,0);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (29,'user02','KB-002',to_date('26/12/03','RR/MM/DD'),to_date('26/12/03','RR/MM/DD'),35.871142,128.601831,35.871142,128.601831,0);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (1,'user01','KB-001',to_date('26/05/10','RR/MM/DD'),to_date('26/05/10','RR/MM/DD'),35.134511,129.102341,35.1412,129.1105,1.2);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (2,'user02','KB-002',to_date('26/03/20','RR/MM/DD'),to_date('26/03/20','RR/MM/DD'),35.871142,128.601831,35.8655,128.595,0.8);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (3,'user03','KB-003',to_date('26/05/12','RR/MM/DD'),to_date('26/05/12','RR/MM/DD'),35.174201,129.078234,35.182,129.085,2.5);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (4,'user04','KB-004',to_date('26/04/05','RR/MM/DD'),to_date('26/04/05','RR/MM/DD'),35.120451,129.041235,35.125,129.048,0.9);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (5,'user05','KB-005',to_date('26/02/18','RR/MM/DD'),to_date('26/02/18','RR/MM/DD'),37.565812,126.975123,37.558,126.965,1.5);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (6,'user06','KB-006',to_date('26/05/15','RR/MM/DD'),to_date('26/05/15','RR/MM/DD'),37.512341,127.058922,37.521,127.045,3.1);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (7,'user07','KB-007',to_date('26/04/22','RR/MM/DD'),to_date('26/04/22','RR/MM/DD'),36.32145,127.41235,36.328,127.42,0.7);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (8,'user08','KB-008',to_date('26/05/20','RR/MM/DD'),to_date('26/05/20','RR/MM/DD'),35.85412,128.54231,35.842,128.555,4.2);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (9,'user09','KB-009',to_date('26/03/01','RR/MM/DD'),to_date('26/03/01','RR/MM/DD'),37.551203,126.924812,37.559,126.935,1.1);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (10,'user10','KB-010',to_date('26/05/18','RR/MM/DD'),to_date('26/05/18','RR/MM/DD'),37.498214,127.026451,37.491,127.032,1.3);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (11,'user11','KB-011',to_date('26/04/12','RR/MM/DD'),to_date('26/04/12','RR/MM/DD'),35.201452,129.091245,35.205,129.098,0.5);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (12,'user12','KB-012',to_date('26/05/19','RR/MM/DD'),null,37.54512,127.04231,null,null,0);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (13,'user13','KB-013',to_date('26/05/02','RR/MM/DD'),null,37.570123,126.982341,null,null,0);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (14,'user14','KB-014',to_date('26/01/15','RR/MM/DD'),null,35.159412,129.162354,null,null,0);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (15,'user15','KB-015',to_date('26/05/21','RR/MM/DD'),null,36.350811,127.38421,null,null,0);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (16,'user16','KB-016',to_date('26/05/22','RR/MM/DD'),null,37.491204,127.009432,null,null,0);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (17,'user17','KB-017',to_date('26/05/26','RR/MM/DD'),to_date('26/05/26','RR/MM/DD'),37.5665,126.978,37.57,126.982,1.5);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (18,'user18','KB-018',to_date('26/05/27','RR/MM/DD'),to_date('26/05/27','RR/MM/DD'),35.1796,129.0756,35.185,129.08,2.1);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (19,'user19','KB-019',to_date('26/05/27','RR/MM/DD'),to_date('26/05/27','RR/MM/DD'),37.4979,127.0276,37.504,127.035,3.4);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (21,'user21','KB-021',to_date('26/05/28','RR/MM/DD'),to_date('26/05/28','RR/MM/DD'),36.3504,127.3845,36.365,127.395,5.2);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (22,'user22','KB-023',to_date('26/05/29','RR/MM/DD'),to_date('26/05/29','RR/MM/DD'),35.1595,126.8526,35.165,126.86,1.1);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (23,'user23','KB-025',to_date('26/05/29','RR/MM/DD'),to_date('26/05/29','RR/MM/DD'),35.5384,129.3114,35.545,129.32,2.6);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (24,'user24','KB-022',to_date('26/05/30','RR/MM/DD'),null,37.2636,127.0286,null,null,0);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (25,'user25','KB-024',to_date('26/05/30','RR/MM/DD'),null,37.4563,126.7052,null,null,0);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (26,'user26','KB-026',to_date('26/05/31','RR/MM/DD'),null,37.3943,127.1111,null,null,0);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (38,'user01','KB-002',to_date('26/12/04','RR/MM/DD'),to_date('26/12/04','RR/MM/DD'),35.871142,128.601831,35.871142,128.601831,0);
Insert into C##KICKBOARD."대여이력" ("대여번호","회원ID","기기ID","대여시작일시","대여종료일시","시작위도","시작경도","종료위도","종료경도","총이용거리") values (39,'user02','KB-004',to_date('26/12/04','RR/MM/DD'),null,35.1448,129.032,null,null,0);
REM INSERTING into C##KICKBOARD."등급정책"
SET DEFINE OFF;
Insert into C##KICKBOARD."등급정책" ("등급명","할인율","우선예약권한") values ('그린',0,'아니요');
Insert into C##KICKBOARD."등급정책" ("등급명","할인율","우선예약권한") values ('실버',5,'아니요');
Insert into C##KICKBOARD."등급정책" ("등급명","할인율","우선예약권한") values ('골드',10,'예');
Insert into C##KICKBOARD."등급정책" ("등급명","할인율","우선예약권한") values ('VIP',20,'예');
REM INSERTING into C##KICKBOARD."벌금부과"
SET DEFINE OFF;
Insert into C##KICKBOARD."벌금부과" ("벌금번호","대여번호","구역ID","부과일시","최종벌금액","납부여부") values (16,27,'ZONE01',to_date('26/11/14','RR/MM/DD'),10000,'아니요');
Insert into C##KICKBOARD."벌금부과" ("벌금번호","대여번호","구역ID","부과일시","최종벌금액","납부여부") values (18,33,'ZONE01',to_date('26/12/03','RR/MM/DD'),10000,'아니요');
Insert into C##KICKBOARD."벌금부과" ("벌금번호","대여번호","구역ID","부과일시","최종벌금액","납부여부") values (1,1,'ZONE01',to_date('26/05/10','RR/MM/DD'),10000,'예');
Insert into C##KICKBOARD."벌금부과" ("벌금번호","대여번호","구역ID","부과일시","최종벌금액","납부여부") values (3,3,'ZONE03',to_date('26/05/12','RR/MM/DD'),15000,'아니요');
Insert into C##KICKBOARD."벌금부과" ("벌금번호","대여번호","구역ID","부과일시","최종벌금액","납부여부") values (6,6,'ZONE10',to_date('26/05/15','RR/MM/DD'),5000,'아니요');
Insert into C##KICKBOARD."벌금부과" ("벌금번호","대여번호","구역ID","부과일시","최종벌금액","납부여부") values (9,9,'ZONE02',to_date('26/03/01','RR/MM/DD'),10000,'아니요');
Insert into C##KICKBOARD."벌금부과" ("벌금번호","대여번호","구역ID","부과일시","최종벌금액","납부여부") values (12,12,'ZONE06',to_date('26/05/19','RR/MM/DD'),10000,'아니요');
Insert into C##KICKBOARD."벌금부과" ("벌금번호","대여번호","구역ID","부과일시","최종벌금액","납부여부") values (15,15,'ZONE14',to_date('26/05/21','RR/MM/DD'),10000,'아니요');
REM INSERTING into C##KICKBOARD."신고관리"
SET DEFINE OFF;
Insert into C##KICKBOARD."신고관리" ("신고번호","회원ID","기기ID","신고유형","신고내용","처리상태","신고일시") values (18,'user01','KB-002','고장','핸들이 흔들립니다','접수',to_date('26/12/03','RR/MM/DD'));
Insert into C##KICKBOARD."신고관리" ("신고번호","회원ID","기기ID","신고유형","신고내용","처리상태","신고일시") values (1,'user01','KB-001','불법주차','횡단보도 중앙에 주차되어 보행을 방해합니다.','완료',to_date('26/05/10','RR/MM/DD'));
Insert into C##KICKBOARD."신고관리" ("신고번호","회원ID","기기ID","신고유형","신고내용","처리상태","신고일시") values (2,'user02','KB-002','기기파손','계기판 액정이 완전히 깨져있습니다.','완료',to_date('26/03/20','RR/MM/DD'));
Insert into C##KICKBOARD."신고관리" ("신고번호","회원ID","기기ID","신고유형","신고내용","처리상태","신고일시") values (3,'user03','KB-003','불법주차','점자블록 한가운데 방치되어 시각장애인에게 위험합니다.','처리중',to_date('26/05/12','RR/MM/DD'));
Insert into C##KICKBOARD."신고관리" ("신고번호","회원ID","기기ID","신고유형","신고내용","처리상태","신고일시") values (4,'user04','KB-004','기능불량','브레이크 레버를 잡아도 감속이 제대로 되지 않습니다.','접수',to_date('26/04/05','RR/MM/DD'));
Insert into C##KICKBOARD."신고관리" ("신고번호","회원ID","기기ID","신고유형","신고내용","처리상태","신고일시") values (5,'user05','KB-005','불법주차','상가 차량 진출입로를 막아두고 갔습니다.','접수',to_date('26/02/18','RR/MM/DD'));
Insert into C##KICKBOARD."신고관리" ("신고번호","회원ID","기기ID","신고유형","신고내용","처리상태","신고일시") values (6,'user06','KB-006','방치기기','도로변 배수로 위에 쓰러진 채 방치되어 있습니다.','처리중',to_date('26/05/15','RR/MM/DD'));
Insert into C##KICKBOARD."신고관리" ("신고번호","회원ID","기기ID","신고유형","신고내용","처리상태","신고일시") values (7,'user07','KB-007','기능불량','단말기 QR코드 인식이 불가능해 대여할 수 없습니다.','완료',to_date('26/04/22','RR/MM/DD'));
Insert into C##KICKBOARD."신고관리" ("신고번호","회원ID","기기ID","신고유형","신고내용","처리상태","신고일시") values (8,'user08','KB-008','기기파손','지지대(킥스탠드)가 부러져 혼자 서있지 못합니다.','접수',to_date('26/05/20','RR/MM/DD'));
Insert into C##KICKBOARD."신고관리" ("신고번호","회원ID","기기ID","신고유형","신고내용","처리상태","신고일시") values (9,'user09','KB-009','불법주차','스쿨존 어린이보호구역 횡단보도 진입로 차단','접수',to_date('26/03/01','RR/MM/DD'));
Insert into C##KICKBOARD."신고관리" ("신고번호","회원ID","기기ID","신고유형","신고내용","처리상태","신고일시") values (10,'user10','KB-010','기능불량','주행 중 바퀴에서 심한 소음과 진동이 발생합니다.','처리중',to_date('26/05/18','RR/MM/DD'));
Insert into C##KICKBOARD."신고관리" ("신고번호","회원ID","기기ID","신고유형","신고내용","처리상태","신고일시") values (11,'user11','KB-011','기기파손','헤드라이트 커버가 깨져서 내부 전선이 노출됨','접수',to_date('26/04/12','RR/MM/DD'));
Insert into C##KICKBOARD."신고관리" ("신고번호","회원ID","기기ID","신고유형","신고내용","처리상태","신고일시") values (12,'user12','KB-012','불법주차','시내버스 정류장 승하차 구역 정중앙 방치','완료',to_date('26/05/19','RR/MM/DD'));
Insert into C##KICKBOARD."신고관리" ("신고번호","회원ID","기기ID","신고유형","신고내용","처리상태","신고일시") values (13,'user13','KB-013','기기파손','핸들 한쪽 고무 그립이 찢어져 탈락되어 있습니다.','접수',to_date('26/05/02','RR/MM/DD'));
Insert into C##KICKBOARD."신고관리" ("신고번호","회원ID","기기ID","신고유형","신고내용","처리상태","신고일시") values (14,'user14','KB-014','기능불량','엑셀 가속 레버가 뻑뻑해서 잘 안 움직입니다.','처리중',to_date('26/01/15','RR/MM/DD'));
Insert into C##KICKBOARD."신고관리" ("신고번호","회원ID","기기ID","신고유형","신고내용","처리상태","신고일시") values (15,'user15','KB-015','불법주차','지하철역 엘리베이터 입구를 막아서 주차됨','완료',to_date('26/05/21','RR/MM/DD'));
Insert into C##KICKBOARD."신고관리" ("신고번호","회원ID","기기ID","신고유형","신고내용","처리상태","신고일시") values (16,'user16','KB-016','배터리위험','하부 배터리 케이스 팩이 심하게 긁히고 찌그러짐','접수',to_date('26/05/22','RR/MM/DD'));
Insert into C##KICKBOARD."신고관리" ("신고번호","회원ID","기기ID","신고유형","신고내용","처리상태","신고일시") values (21,'user01','KB-009','고장','고장','접수',to_date('26/12/04','RR/MM/DD'));
REM INSERTING into C##KICKBOARD."신고사진"
SET DEFINE OFF;
Insert into C##KICKBOARD."신고사진" ("사진ID","신고번호","사진URL") values ('P_IMG01',1,'/images/report/crosswalk_blocking_01.jpg');
Insert into C##KICKBOARD."신고사진" ("사진ID","신고번호","사진URL") values ('P_IMG02',2,'/images/report/broken_lcd_screen.jpg');
Insert into C##KICKBOARD."신고사진" ("사진ID","신고번호","사진URL") values ('P_IMG03',3,'/images/report/tactile_paving_block.jpg');
Insert into C##KICKBOARD."신고사진" ("사진ID","신고번호","사진URL") values ('P_IMG04',4,'/images/report/brake_malfunction_lever.jpg');
Insert into C##KICKBOARD."신고사진" ("사진ID","신고번호","사진URL") values ('P_IMG05',5,'/images/report/store_entrance_blocked.jpg');
Insert into C##KICKBOARD."신고사진" ("사진ID","신고번호","사진URL") values ('P_IMG06',6,'/images/report/drainage_ditch_fall.jpg');
Insert into C##KICKBOARD."신고사진" ("사진ID","신고번호","사진URL") values ('P_IMG07',7,'/images/report/qr_code_scratched.jpg');
Insert into C##KICKBOARD."신고사진" ("사진ID","신고번호","사진URL") values ('P_IMG08',8,'/images/report/broken_kickstand.jpg');
Insert into C##KICKBOARD."신고사진" ("사진ID","신고번호","사진URL") values ('P_IMG09',9,'/images/report/school_zone_crosswalk.jpg');
Insert into C##KICKBOARD."신고사진" ("사진ID","신고번호","사진URL") values ('P_IMG10',10,'/images/report/wheel_noise_vibration.jpg');
Insert into C##KICKBOARD."신고사진" ("사진ID","신고번호","사진URL") values ('P_IMG11',11,'/images/report/headlight_cover_shattered.jpg');
Insert into C##KICKBOARD."신고사진" ("사진ID","신고번호","사진URL") values ('P_IMG12',12,'/images/report/bus_stop_center.jpg');
Insert into C##KICKBOARD."신고사진" ("사진ID","신고번호","사진URL") values ('P_IMG13',13,'/images/report/handle_grip_torn.jpg');
Insert into C##KICKBOARD."신고사진" ("사진ID","신고번호","사진URL") values ('P_IMG14',14,'/images/report/throttle_stuck.jpg');
Insert into C##KICKBOARD."신고사진" ("사진ID","신고번호","사진URL") values ('P_IMG15',15,'/images/report/subway_elevator_blocking.jpg');
Insert into C##KICKBOARD."신고사진" ("사진ID","신고번호","사진URL") values ('P_IMG16',16,'/images/report/battery_pack_dent.jpg');
REM INSERTING into C##KICKBOARD."재배치이력"
SET DEFINE OFF;
Insert into C##KICKBOARD."재배치이력" ("재배치번호","기기ID","수거위도","수거경도","재배치위도","재배치경도","처리일시") values (1,'KB-001',35.1412,129.1105,35.134511,129.102341,to_date('26/05/10','RR/MM/DD'));
Insert into C##KICKBOARD."재배치이력" ("재배치번호","기기ID","수거위도","수거경도","재배치위도","재배치경도","처리일시") values (2,'KB-002',35.8655,128.595,35.871142,128.601831,to_date('26/03/20','RR/MM/DD'));
Insert into C##KICKBOARD."재배치이력" ("재배치번호","기기ID","수거위도","수거경도","재배치위도","재배치경도","처리일시") values (3,'KB-003',35.182,129.085,35.174201,129.078234,to_date('26/05/13','RR/MM/DD'));
Insert into C##KICKBOARD."재배치이력" ("재배치번호","기기ID","수거위도","수거경도","재배치위도","재배치경도","처리일시") values (4,'KB-004',35.125,129.048,35.120451,129.041235,to_date('26/04/05','RR/MM/DD'));
Insert into C##KICKBOARD."재배치이력" ("재배치번호","기기ID","수거위도","수거경도","재배치위도","재배치경도","처리일시") values (5,'KB-005',37.558,126.965,37.565812,126.975123,to_date('26/02/18','RR/MM/DD'));
Insert into C##KICKBOARD."재배치이력" ("재배치번호","기기ID","수거위도","수거경도","재배치위도","재배치경도","처리일시") values (6,'KB-006',37.521,127.045,37.512341,127.058922,to_date('26/05/16','RR/MM/DD'));
Insert into C##KICKBOARD."재배치이력" ("재배치번호","기기ID","수거위도","수거경도","재배치위도","재배치경도","처리일시") values (7,'KB-007',36.328,127.42,36.32145,127.41235,to_date('26/04/22','RR/MM/DD'));
Insert into C##KICKBOARD."재배치이력" ("재배치번호","기기ID","수거위도","수거경도","재배치위도","재배치경도","처리일시") values (8,'KB-008',35.842,128.555,35.85412,128.54231,to_date('26/05/21','RR/MM/DD'));
Insert into C##KICKBOARD."재배치이력" ("재배치번호","기기ID","수거위도","수거경도","재배치위도","재배치경도","처리일시") values (9,'KB-009',37.559,126.935,37.551203,126.924812,to_date('26/03/01','RR/MM/DD'));
Insert into C##KICKBOARD."재배치이력" ("재배치번호","기기ID","수거위도","수거경도","재배치위도","재배치경도","처리일시") values (10,'KB-010',37.491,127.032,37.498214,127.026451,to_date('26/05/18','RR/MM/DD'));
Insert into C##KICKBOARD."재배치이력" ("재배치번호","기기ID","수거위도","수거경도","재배치위도","재배치경도","처리일시") values (11,'KB-011',35.205,129.098,35.201452,129.091245,to_date('26/04/12','RR/MM/DD'));
Insert into C##KICKBOARD."재배치이력" ("재배치번호","기기ID","수거위도","수거경도","재배치위도","재배치경도","처리일시") values (12,'KB-012',37.54512,127.04231,37.5401,127.0401,to_date('26/05/20','RR/MM/DD'));
Insert into C##KICKBOARD."재배치이력" ("재배치번호","기기ID","수거위도","수거경도","재배치위도","재배치경도","처리일시") values (13,'KB-013',37.570123,126.982341,37.565,126.98,to_date('26/05/03','RR/MM/DD'));
Insert into C##KICKBOARD."재배치이력" ("재배치번호","기기ID","수거위도","수거경도","재배치위도","재배치경도","처리일시") values (14,'KB-014',35.159412,129.162354,35.15,129.15,to_date('26/01/16','RR/MM/DD'));
Insert into C##KICKBOARD."재배치이력" ("재배치번호","기기ID","수거위도","수거경도","재배치위도","재배치경도","처리일시") values (15,'KB-015',36.350811,127.38421,36.34,127.37,to_date('26/05/22','RR/MM/DD'));
Insert into C##KICKBOARD."재배치이력" ("재배치번호","기기ID","수거위도","수거경도","재배치위도","재배치경도","처리일시") values (16,'KB-016',37.491204,127.009432,37.48,127,to_date('26/05/23','RR/MM/DD'));
Insert into C##KICKBOARD."재배치이력" ("재배치번호","기기ID","수거위도","수거경도","재배치위도","재배치경도","처리일시") values (17,'KB-003',35.1825,129.086,35.174201,129.078234,to_date('26/05/18','RR/MM/DD'));
Insert into C##KICKBOARD."재배치이력" ("재배치번호","기기ID","수거위도","수거경도","재배치위도","재배치경도","처리일시") values (18,'KB-003',35.183,129.087,35.174201,129.078234,to_date('26/05/20','RR/MM/DD'));
Insert into C##KICKBOARD."재배치이력" ("재배치번호","기기ID","수거위도","수거경도","재배치위도","재배치경도","처리일시") values (19,'KB-006',37.522,127.046,37.512341,127.058922,to_date('26/05/17','RR/MM/DD'));
Insert into C##KICKBOARD."재배치이력" ("재배치번호","기기ID","수거위도","수거경도","재배치위도","재배치경도","처리일시") values (20,'KB-006',37.523,127.047,37.512341,127.058922,to_date('26/05/21','RR/MM/DD'));
REM INSERTING into C##KICKBOARD."정비부품"
SET DEFINE OFF;
Insert into C##KICKBOARD."정비부품" ("부품코드","부품명","단가","재고수량") values ('P01','국산 리튬 배터리',150000,45);
Insert into C##KICKBOARD."정비부품" ("부품코드","부품명","단가","재고수량") values ('P02','솔리드 전방 타이어',22000,120);
Insert into C##KICKBOARD."정비부품" ("부품코드","부품명","단가","재고수량") values ('P03','솔리드 후방 타이어',24000,110);
Insert into C##KICKBOARD."정비부품" ("부품코드","부품명","단가","재고수량") values ('P04','전자식 브레이크 패드',8500,250);
Insert into C##KICKBOARD."정비부품" ("부품코드","부품명","단가","재고수량") values ('P05','드럼 브레이크 케이블',4500,300);
Insert into C##KICKBOARD."정비부품" ("부품코드","부품명","단가","재고수량") values ('P06','GPS 통신 메인모듈',65000,35);
Insert into C##KICKBOARD."정비부품" ("부품코드","부품명","단가","재고수량") values ('P07','LED 전면 헤드라이트',12000,85);
Insert into C##KICKBOARD."정비부품" ("부품코드","부품명","단가","재고수량") values ('P08','고휘도 후미등 커버',3500,150);
Insert into C##KICKBOARD."정비부품" ("부품코드","부품명","단가","재고수량") values ('P09','알루미늄 핸들 그립',6000,180);
Insert into C##KICKBOARD."정비부품" ("부품코드","부품명","단가","재고수량") values ('P10','하부 고무 발판 패드',5000,95);
Insert into C##KICKBOARD."정비부품" ("부품코드","부품명","단가","재고수량") values ('P11','강화 플라스틱 휀더',9000,70);
Insert into C##KICKBOARD."정비부품" ("부품코드","부품명","단가","재고수량") values ('P12','사이드 킥스탠드 스프링',3000,400);
Insert into C##KICKBOARD."정비부품" ("부품코드","부품명","단가","재고수량") values ('P13','BLDC 구동 모터(350W)',95000,20);
Insert into C##KICKBOARD."정비부품" ("부품코드","부품명","단가","재고수량") values ('P14','메인보드 제어 컨트롤러',55000,40);
Insert into C##KICKBOARD."정비부품" ("부품코드","부품명","단가","재고수량") values ('P15','속도 표시용 LCD 계기판',28000,55);
Insert into C##KICKBOARD."정비부품" ("부품코드","부품명","단가","재고수량") values ('P16','스핀들 잠금 고정 볼트 세트',1500,999);
REM INSERTING into C##KICKBOARD."정비부품사용"
SET DEFINE OFF;
Insert into C##KICKBOARD."정비부품사용" ("작업번호","기기ID","부품코드","사용수량") values (1,'KB-001','P01',1);
Insert into C##KICKBOARD."정비부품사용" ("작업번호","기기ID","부품코드","사용수량") values (2,'KB-002','P02',1);
Insert into C##KICKBOARD."정비부품사용" ("작업번호","기기ID","부품코드","사용수량") values (2,'KB-002','P03',1);
Insert into C##KICKBOARD."정비부품사용" ("작업번호","기기ID","부품코드","사용수량") values (3,'KB-003','P02',1);
Insert into C##KICKBOARD."정비부품사용" ("작업번호","기기ID","부품코드","사용수량") values (3,'KB-003','P03',1);
Insert into C##KICKBOARD."정비부품사용" ("작업번호","기기ID","부품코드","사용수량") values (4,'KB-004','P04',1);
Insert into C##KICKBOARD."정비부품사용" ("작업번호","기기ID","부품코드","사용수량") values (5,'KB-005','P01',1);
Insert into C##KICKBOARD."정비부품사용" ("작업번호","기기ID","부품코드","사용수량") values (6,'KB-006','P13',1);
Insert into C##KICKBOARD."정비부품사용" ("작업번호","기기ID","부품코드","사용수량") values (7,'KB-007','P06',1);
Insert into C##KICKBOARD."정비부품사용" ("작업번호","기기ID","부품코드","사용수량") values (8,'KB-008','P16',1);
Insert into C##KICKBOARD."정비부품사용" ("작업번호","기기ID","부품코드","사용수량") values (9,'KB-009','P09',1);
Insert into C##KICKBOARD."정비부품사용" ("작업번호","기기ID","부품코드","사용수량") values (10,'KB-010','P04',1);
Insert into C##KICKBOARD."정비부품사용" ("작업번호","기기ID","부품코드","사용수량") values (11,'KB-011','P01',1);
Insert into C##KICKBOARD."정비부품사용" ("작업번호","기기ID","부품코드","사용수량") values (12,'KB-012','P02',1);
Insert into C##KICKBOARD."정비부품사용" ("작업번호","기기ID","부품코드","사용수량") values (12,'KB-012','P03',1);
Insert into C##KICKBOARD."정비부품사용" ("작업번호","기기ID","부품코드","사용수량") values (13,'KB-013','P06',1);
Insert into C##KICKBOARD."정비부품사용" ("작업번호","기기ID","부품코드","사용수량") values (14,'KB-014','P14',1);
Insert into C##KICKBOARD."정비부품사용" ("작업번호","기기ID","부품코드","사용수량") values (15,'KB-015','P13',1);
Insert into C##KICKBOARD."정비부품사용" ("작업번호","기기ID","부품코드","사용수량") values (16,'KB-016','P16',2);
Insert into C##KICKBOARD."정비부품사용" ("작업번호","기기ID","부품코드","사용수량") values (19,'KB-009','P16',1);
REM INSERTING into C##KICKBOARD."정비작업"
SET DEFINE OFF;
Insert into C##KICKBOARD."정비작업" ("작업번호","기기ID","작업일시","작업유형","소요시간") values (17,'KB-002',to_date('26/12/03','RR/MM/DD'),'고장수리',60);
Insert into C##KICKBOARD."정비작업" ("작업번호","기기ID","작업일시","작업유형","소요시간") values (1,'KB-001',to_date('26/05/10','RR/MM/DD'),'배터리교체',15);
Insert into C##KICKBOARD."정비작업" ("작업번호","기기ID","작업일시","작업유형","소요시간") values (2,'KB-002',to_date('26/03/20','RR/MM/DD'),'정기점검',30);
Insert into C##KICKBOARD."정비작업" ("작업번호","기기ID","작업일시","작업유형","소요시간") values (3,'KB-003',to_date('26/05/13','RR/MM/DD'),'타이어교체',45);
Insert into C##KICKBOARD."정비작업" ("작업번호","기기ID","작업일시","작업유형","소요시간") values (4,'KB-004',to_date('26/04/06','RR/MM/DD'),'브레이크수리',25);
Insert into C##KICKBOARD."정비작업" ("작업번호","기기ID","작업일시","작업유형","소요시간") values (5,'KB-005',to_date('26/02/19','RR/MM/DD'),'배터리교체',20);
Insert into C##KICKBOARD."정비작업" ("작업번호","기기ID","작업일시","작업유형","소요시간") values (6,'KB-006',to_date('26/05/16','RR/MM/DD'),'모터정비',60);
Insert into C##KICKBOARD."정비작업" ("작업번호","기기ID","작업일시","작업유형","소요시간") values (7,'KB-007',to_date('26/04/23','RR/MM/DD'),'단말기교체',35);
Insert into C##KICKBOARD."정비작업" ("작업번호","기기ID","작업일시","작업유형","소요시간") values (8,'KB-008',to_date('26/05/21','RR/MM/DD'),'프레임용접',90);
Insert into C##KICKBOARD."정비작업" ("작업번호","기기ID","작업일시","작업유형","소요시간") values (9,'KB-009',to_date('26/03/02','RR/MM/DD'),'정기점검',30);
Insert into C##KICKBOARD."정비작업" ("작업번호","기기ID","작업일시","작업유형","소요시간") values (10,'KB-010',to_date('26/05/19','RR/MM/DD'),'브레이크수리',20);
Insert into C##KICKBOARD."정비작업" ("작업번호","기기ID","작업일시","작업유형","소요시간") values (11,'KB-011',to_date('26/04/13','RR/MM/DD'),'배터리교체',15);
Insert into C##KICKBOARD."정비작업" ("작업번호","기기ID","작업일시","작업유형","소요시간") values (12,'KB-012',to_date('26/05/20','RR/MM/DD'),'타이어교체',40);
Insert into C##KICKBOARD."정비작업" ("작업번호","기기ID","작업일시","작업유형","소요시간") values (13,'KB-013',to_date('26/05/03','RR/MM/DD'),'단말기교체',30);
Insert into C##KICKBOARD."정비작업" ("작업번호","기기ID","작업일시","작업유형","소요시간") values (14,'KB-014',to_date('26/01/16','RR/MM/DD'),'정기점검',30);
Insert into C##KICKBOARD."정비작업" ("작업번호","기기ID","작업일시","작업유형","소요시간") values (15,'KB-015',to_date('26/05/22','RR/MM/DD'),'모터정비',75);
Insert into C##KICKBOARD."정비작업" ("작업번호","기기ID","작업일시","작업유형","소요시간") values (16,'KB-016',to_date('26/05/23','RR/MM/DD'),'전체오버홀',120);
Insert into C##KICKBOARD."정비작업" ("작업번호","기기ID","작업일시","작업유형","소요시간") values (19,'KB-009',to_date('26/12/04','RR/MM/DD'),'고장수리',60);
REM INSERTING into C##KICKBOARD."주차금지구역"
SET DEFINE OFF;
Insert into C##KICKBOARD."주차금지구역" ("구역ID","구역명","중심위도","중심경도","반경","위험등급","기본벌금액") values ('ZONE01','강남역 10번출구 앞 버스정류장',37.4982,127.027,15,'상',10000);
Insert into C##KICKBOARD."주차금지구역" ("구역ID","구역명","중심위도","중심경도","반경","위험등급","기본벌금액") values ('ZONE02','홍대입구역 도보 밀집지역',37.5565,126.9235,20,'상',10000);
Insert into C##KICKBOARD."주차금지구역" ("구역ID","구역명","중심위도","중심경도","반경","위험등급","기본벌금액") values ('ZONE03','부산 서면교차로 횡단보도',35.1585,129.062,10,'최상',15000);
Insert into C##KICKBOARD."주차금지구역" ("구역ID","구역명","중심위도","중심경도","반경","위험등급","기본벌금액") values ('ZONE04','대전역 광장 진입로',36.332,127.432,25,'중',5000);
Insert into C##KICKBOARD."주차금지구역" ("구역ID","구역명","중심위도","중심경도","반경","위험등급","기본벌금액") values ('ZONE05','대구 동성로 소방차 전용구역',35.87,128.6,12,'최상',15000);
Insert into C##KICKBOARD."주차금지구역" ("구역ID","구역명","중심위도","중심경도","반경","위험등급","기본벌금액") values ('ZONE06','광주 종합버스터미널 택시강선',35.1601,126.881,18,'상',10000);
Insert into C##KICKBOARD."주차금지구역" ("구역ID","구역명","중심위도","중심경도","반경","위험등급","기본벌금액") values ('ZONE07','수원역 환승센터 계단 하부',37.266,127.0005,15,'중',5000);
Insert into C##KICKBOARD."주차금지구역" ("구역ID","구역명","중심위도","중심경도","반경","위험등급","기본벌금액") values ('ZONE08','울산 삼산동 현대백화점 사거리',35.542,129.338,15,'상',10000);
Insert into C##KICKBOARD."주차금지구역" ("구역ID","구역명","중심위도","중심경도","반경","위험등급","기본벌금액") values ('ZONE09','인천 부평역 지하상가 출입구',37.4895,126.724,10,'최상',15000);
Insert into C##KICKBOARD."주차금지구역" ("구역ID","구역명","중심위도","중심경도","반경","위험등급","기본벌금액") values ('ZONE10','성남 판교역 테크노밸리 육교 밑',37.3948,127.1112,22,'중',5000);
Insert into C##KICKBOARD."주차금지구역" ("구역ID","구역명","중심위도","중심경도","반경","위험등급","기본벌금액") values ('ZONE11','고양 일산문화광장 자전거도로',37.658,126.772,15,'상',10000);
Insert into C##KICKBOARD."주차금지구역" ("구역ID","구역명","중심위도","중심경도","반경","위험등급","기본벌금액") values ('ZONE12','청주 성안길 보행자 전용도로',36.635,127.489,12,'최상',15000);
Insert into C##KICKBOARD."주차금지구역" ("구역ID","구역명","중심위도","중심경도","반경","위험등급","기본벌금액") values ('ZONE13','전주 한옥마을 메인 진입교량',35.814,127.152,20,'중',5000);
Insert into C##KICKBOARD."주차금지구역" ("구역ID","구역명","중심위도","중심경도","반경","위험등급","기본벌금액") values ('ZONE14','천안 터미널 앞 스크린도어 인근',36.819,127.156,15,'상',10000);
Insert into C##KICKBOARD."주차금지구역" ("구역ID","구역명","중심위도","중심경도","반경","위험등급","기본벌금액") values ('ZONE15','창원 상남동 분수광장 코너구역',35.223,128.682,10,'상',10000);
Insert into C##KICKBOARD."주차금지구역" ("구역ID","구역명","중심위도","중심경도","반경","위험등급","기본벌금액") values ('ZONE16','제주 공항 게이트 앞 버스승강장',33.511,126.493,8,'최상',20000);
REM INSERTING into C##KICKBOARD."킥보드"
SET DEFINE OFF;
Insert into C##KICKBOARD."킥보드" ("기기ID","모델명","제조일자","누적주행거리","배터리잔량","위도","경도","기기상태") values ('KB-001','지쿠',to_date('22/12/01','RR/MM/DD'),310,12,35.134511,129.102341,'정비중');
Insert into C##KICKBOARD."킥보드" ("기기ID","모델명","제조일자","누적주행거리","배터리잔량","위도","경도","기기상태") values ('KB-002','스윙',to_date('25/03/15','RR/MM/DD'),85.2,65,35.871142,128.601831,'대여가능');
Insert into C##KICKBOARD."킥보드" ("기기ID","모델명","제조일자","누적주행거리","배터리잔량","위도","경도","기기상태") values ('KB-003','킥고잉',to_date('23/03/01','RR/MM/DD'),2450.8,10,35.174201,129.078234,'고장');
Insert into C##KICKBOARD."킥보드" ("기기ID","모델명","제조일자","누적주행거리","배터리잔량","위도","경도","기기상태") values ('KB-004','스윙',to_date('24/03/18','RR/MM/DD'),45.2,78,35.1448,129.032,'대여중');
Insert into C##KICKBOARD."킥보드" ("기기ID","모델명","제조일자","누적주행거리","배터리잔량","위도","경도","기기상태") values ('KB-005','지쿠',to_date('25/01/10','RR/MM/DD'),340.2,80,37.4982,127.027,'대여중');
Insert into C##KICKBOARD."킥보드" ("기기ID","모델명","제조일자","누적주행거리","배터리잔량","위도","경도","기기상태") values ('KB-006','스윙',to_date('25/04/01','RR/MM/DD'),15,19,37.512341,127.058922,'정비중');
Insert into C##KICKBOARD."킥보드" ("기기ID","모델명","제조일자","누적주행거리","배터리잔량","위도","경도","기기상태") values ('KB-007','킥고잉',to_date('24/06/20','RR/MM/DD'),890.5,32,36.32145,127.41235,'대여중');
Insert into C##KICKBOARD."킥보드" ("기기ID","모델명","제조일자","누적주행거리","배터리잔량","위도","경도","기기상태") values ('KB-008','지쿠',to_date('20/01/15','RR/MM/DD'),610.5,25,35.85412,128.54231,'고장');
Insert into C##KICKBOARD."킥보드" ("기기ID","모델명","제조일자","누적주행거리","배터리잔량","위도","경도","기기상태") values ('KB-009','씽씽',to_date('25/11/10','RR/MM/DD'),150.5,95,37.551203,126.924812,'고장');
Insert into C##KICKBOARD."킥보드" ("기기ID","모델명","제조일자","누적주행거리","배터리잔량","위도","경도","기기상태") values ('KB-010','지쿠',to_date('23/02/01','RR/MM/DD'),580.4,0,37.498214,127.026451,'정비중');
Insert into C##KICKBOARD."킥보드" ("기기ID","모델명","제조일자","누적주행거리","배터리잔량","위도","경도","기기상태") values ('KB-011','지쿠',to_date('25/08/12','RR/MM/DD'),420.1,55,35.201452,129.091245,'대여중');
Insert into C##KICKBOARD."킥보드" ("기기ID","모델명","제조일자","누적주행거리","배터리잔량","위도","경도","기기상태") values ('KB-012','킥고잉',to_date('24/05/10','RR/MM/DD'),1420,40,37.54512,127.04231,'고장');
Insert into C##KICKBOARD."킥보드" ("기기ID","모델명","제조일자","누적주행거리","배터리잔량","위도","경도","기기상태") values ('KB-013','킥고잉',to_date('24/06/21','RR/MM/DD'),1205.3,18,37.570123,126.982341,'대여중');
Insert into C##KICKBOARD."킥보드" ("기기ID","모델명","제조일자","누적주행거리","배터리잔량","위도","경도","기기상태") values ('KB-014','스윙',to_date('21/03/15','RR/MM/DD'),210.7,45,35.159412,129.162354,'대여중');
Insert into C##KICKBOARD."킥보드" ("기기ID","모델명","제조일자","누적주행거리","배터리잔량","위도","경도","기기상태") values ('KB-015','씽씽',to_date('24/07/15','RR/MM/DD'),750.8,5,36.350811,127.38421,'정비중');
Insert into C##KICKBOARD."킥보드" ("기기ID","모델명","제조일자","누적주행거리","배터리잔량","위도","경도","기기상태") values ('KB-016','씽씽',to_date('23/04/15','RR/MM/DD'),3100.2,0,37.491204,127.009432,'고장');
Insert into C##KICKBOARD."킥보드" ("기기ID","모델명","제조일자","누적주행거리","배터리잔량","위도","경도","기기상태") values ('KB-017','씽씽',to_date('23/01/10','RR/MM/DD'),150,49,37.5665,126.978,'대여가능');
Insert into C##KICKBOARD."킥보드" ("기기ID","모델명","제조일자","누적주행거리","배터리잔량","위도","경도","기기상태") values ('KB-018','지쿠',to_date('23/02/15','RR/MM/DD'),220,45,35.1796,129.0756,'대여중');
Insert into C##KICKBOARD."킥보드" ("기기ID","모델명","제조일자","누적주행거리","배터리잔량","위도","경도","기기상태") values ('KB-019','빔',to_date('23/03/20','RR/MM/DD'),85,92,37.4979,127.0276,'대여중');
Insert into C##KICKBOARD."킥보드" ("기기ID","모델명","제조일자","누적주행거리","배터리잔량","위도","경도","기기상태") values ('KB-021','킥고잉',to_date('23/05/12','RR/MM/DD'),50,100,36.3504,127.3845,'대여중');
Insert into C##KICKBOARD."킥보드" ("기기ID","모델명","제조일자","누적주행거리","배터리잔량","위도","경도","기기상태") values ('KB-022','지쿠',to_date('22/09/18','RR/MM/DD'),530,30,37.2636,127.0286,'대여중');
Insert into C##KICKBOARD."킥보드" ("기기ID","모델명","제조일자","누적주행거리","배터리잔량","위도","경도","기기상태") values ('KB-023','씽씽',to_date('23/04/22','RR/MM/DD'),120,76,35.1595,126.8526,'대여중');
Insert into C##KICKBOARD."킥보드" ("기기ID","모델명","제조일자","누적주행거리","배터리잔량","위도","경도","기기상태") values ('KB-024','빔',to_date('22/10/30','RR/MM/DD'),340,8,37.4563,126.7052,'대여중');
Insert into C##KICKBOARD."킥보드" ("기기ID","모델명","제조일자","누적주행거리","배터리잔량","위도","경도","기기상태") values ('KB-025','알파카',to_date('23/06/05','RR/MM/DD'),10,95,35.5384,129.3114,'대여중');
Insert into C##KICKBOARD."킥보드" ("기기ID","모델명","제조일자","누적주행거리","배터리잔량","위도","경도","기기상태") values ('KB-026','킥고잉',to_date('22/08/14','RR/MM/DD'),620,55,37.3943,127.1111,'대여중');
--------------------------------------------------------
--  DDL for Index PK_정비부품사용
--------------------------------------------------------

  CREATE UNIQUE INDEX "C##KICKBOARD"."PK_정비부품사용" ON "C##KICKBOARD"."정비부품사용" ("작업번호", "기기ID", "부품코드") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index PK_정비작업
--------------------------------------------------------

  CREATE UNIQUE INDEX "C##KICKBOARD"."PK_정비작업" ON "C##KICKBOARD"."정비작업" ("작업번호", "기기ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Trigger TRG_KICKBOARD_BROKEN
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TRIGGER "C##KICKBOARD"."TRG_KICKBOARD_BROKEN" 
AFTER UPDATE OF 기기상태 ON 킥보드
FOR EACH ROW
 WHEN (NEW.기기상태 = '고장' AND OLD.기기상태 <> '고장') BEGIN
    INSERT INTO 정비작업 (작업번호, 기기ID, 작업일시, 작업유형, 소요시간)
    VALUES (SEQ_MAINT_JOB.NEXTVAL, :NEW.기기ID, SYSDATE, '고장수리', 60);
END;
/
ALTER TRIGGER "C##KICKBOARD"."TRG_KICKBOARD_BROKEN" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_MAINT_PART_ASSIGN
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TRIGGER "C##KICKBOARD"."TRG_MAINT_PART_ASSIGN" 
AFTER INSERT ON 정비작업
FOR EACH ROW
 WHEN (NEW.작업유형 = '고장수리') BEGIN
    INSERT INTO 정비부품사용 (작업번호, 기기ID, 부품코드, 사용수량)
    VALUES (:NEW.작업번호, :NEW.기기ID, 'P16', 1);
END;
/
ALTER TRIGGER "C##KICKBOARD"."TRG_MAINT_PART_ASSIGN" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_PART_STOCK_DEDUCT
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TRIGGER "C##KICKBOARD"."TRG_PART_STOCK_DEDUCT" 
AFTER INSERT ON 정비부품사용
FOR EACH ROW
BEGIN
    UPDATE 정비부품
       SET 재고수량 = 재고수량 - :NEW.사용수량
     WHERE 부품코드 = :NEW.부품코드
       AND 재고수량 >= :NEW.사용수량;
END;
/
ALTER TRIGGER "C##KICKBOARD"."TRG_PART_STOCK_DEDUCT" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_REPORT_BREAKDOWN
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TRIGGER "C##KICKBOARD"."TRG_REPORT_BREAKDOWN" 
AFTER INSERT ON 신고관리
FOR EACH ROW
 WHEN (NEW.신고유형 LIKE '%고장%') BEGIN
    UPDATE 킥보드
       SET 기기상태 = '고장'
     WHERE 기기ID = :NEW.기기ID
       AND 기기상태 = '대여가능';
END;

/
ALTER TRIGGER "C##KICKBOARD"."TRG_REPORT_BREAKDOWN" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_START_RENTAL
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TRIGGER "C##KICKBOARD"."TRG_START_RENTAL" 
AFTER INSERT ON 대여이력
FOR EACH ROW
BEGIN
    -- 방금 대여된 킥보드의 상태를 '대여중'으로 자동 변경
    UPDATE 킥보드
    SET 기기상태 = '대여중'
    WHERE 기기ID = :NEW.기기ID;
END;
/
ALTER TRIGGER "C##KICKBOARD"."TRG_START_RENTAL" ENABLE;
--------------------------------------------------------
--  DDL for Procedure PROC_RETURN_KICKBOARD
--------------------------------------------------------
set define off;

  CREATE OR REPLACE NONEDITIONABLE PROCEDURE "C##KICKBOARD"."PROC_RETURN_KICKBOARD" (
    p_대여번호 IN NUMBER,
    p_종료위도 IN NUMBER,
    p_종료경도 IN NUMBER,
    p_구역ID   IN VARCHAR2
)
IS
    v_기기ID       대여이력.기기ID%TYPE;
    v_대여시작일시 대여이력.대여시작일시%TYPE;
    v_대여종료일시 대여이력.대여종료일시%TYPE;
    v_이용분       NUMBER;
    v_기본요금     NUMBER := 1000;
    v_총결제금액   NUMBER;
    v_기본벌금액   주차금지구역.기본벌금액%TYPE;
BEGIN
    SELECT 기기ID, 대여시작일시, 대여종료일시
      INTO v_기기ID, v_대여시작일시, v_대여종료일시
      FROM 대여이력
     WHERE 대여번호 = p_대여번호
       FOR UPDATE;

    IF v_대여종료일시 IS NOT NULL THEN
        RAISE_APPLICATION_ERROR(-20001, '이미 반납 처리된 대여입니다.');
    END IF;

    v_이용분 := (SYSDATE - v_대여시작일시) * 24 * 60;
    IF v_이용분 < 0 THEN
        v_이용분 := 0;
    END IF;
    v_총결제금액 := v_기본요금 + (TRUNC(v_이용분) * 150);

    UPDATE 대여이력
       SET 대여종료일시 = SYSDATE,
           종료위도     = p_종료위도,
           종료경도     = p_종료경도
     WHERE 대여번호 = p_대여번호;

    UPDATE 킥보드
       SET 기기상태 = '대여가능',
           위도     = p_종료위도,
           경도     = p_종료경도
     WHERE 기기ID = v_기기ID;

    INSERT INTO 결제내역 (결제번호, 대여번호, 결제금액, 결제상태)
    VALUES (SEQ_PAYMENT_NO.NEXTVAL, p_대여번호, v_총결제금액, '결제대기');

    IF p_구역ID IS NOT NULL THEN
        SELECT 기본벌금액 INTO v_기본벌금액
          FROM 주차금지구역
         WHERE 구역ID = p_구역ID;

        INSERT INTO 벌금부과 (벌금번호, 대여번호, 구역ID, 부과일시, 최종벌금액, 납부여부)
        VALUES (SEQ_PENALTY_NO.NEXTVAL, p_대여번호, p_구역ID, SYSDATE, v_기본벌금액, '아니요');
    END IF;
END;

/
--------------------------------------------------------
--  Constraints for Table 대여이력
--------------------------------------------------------

  ALTER TABLE "C##KICKBOARD"."대여이력" MODIFY ("대여시작일시" NOT NULL ENABLE);
  ALTER TABLE "C##KICKBOARD"."대여이력" MODIFY ("시작위도" NOT NULL ENABLE);
  ALTER TABLE "C##KICKBOARD"."대여이력" MODIFY ("시작경도" NOT NULL ENABLE);
  ALTER TABLE "C##KICKBOARD"."대여이력" ADD CONSTRAINT "CK_대여이력_총이용거리" CHECK (총이용거리 >= 0) ENABLE;
  ALTER TABLE "C##KICKBOARD"."대여이력" ADD PRIMARY KEY ("대여번호")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table 등급정책
--------------------------------------------------------

  ALTER TABLE "C##KICKBOARD"."등급정책" MODIFY ("할인율" NOT NULL ENABLE);
  ALTER TABLE "C##KICKBOARD"."등급정책" ADD CONSTRAINT "CK_등급정책_할인율" CHECK (할인율 BETWEEN 0 AND 100) ENABLE;
  ALTER TABLE "C##KICKBOARD"."등급정책" ADD CONSTRAINT "CK_등급정책_우선예약권한" CHECK (우선예약권한 IN ('예', '아니요')) ENABLE;
  ALTER TABLE "C##KICKBOARD"."등급정책" ADD PRIMARY KEY ("등급명")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table 정비부품
--------------------------------------------------------

  ALTER TABLE "C##KICKBOARD"."정비부품" MODIFY ("부품명" NOT NULL ENABLE);
  ALTER TABLE "C##KICKBOARD"."정비부품" ADD CONSTRAINT "CK_정비부품_단가" CHECK (단가 >= 0) ENABLE;
  ALTER TABLE "C##KICKBOARD"."정비부품" ADD CONSTRAINT "CK_정비부품_재고수량" CHECK (재고수량 BETWEEN 0 AND 10000) ENABLE;
  ALTER TABLE "C##KICKBOARD"."정비부품" ADD PRIMARY KEY ("부품코드")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table 정비부품사용
--------------------------------------------------------

  ALTER TABLE "C##KICKBOARD"."정비부품사용" ADD CONSTRAINT "CK_정비부품사용_사용수량" CHECK (사용수량 >= 1) ENABLE;
  ALTER TABLE "C##KICKBOARD"."정비부품사용" ADD CONSTRAINT "PK_정비부품사용" PRIMARY KEY ("작업번호", "기기ID", "부품코드")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table 정비작업
--------------------------------------------------------

  ALTER TABLE "C##KICKBOARD"."정비작업" MODIFY ("작업일시" NOT NULL ENABLE);
  ALTER TABLE "C##KICKBOARD"."정비작업" ADD CONSTRAINT "CK_정비작업_소요시간" CHECK (소요시간 > 0) ENABLE;
  ALTER TABLE "C##KICKBOARD"."정비작업" ADD CONSTRAINT "PK_정비작업" PRIMARY KEY ("작업번호", "기기ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table 개인회원
--------------------------------------------------------

  ALTER TABLE "C##KICKBOARD"."개인회원" MODIFY ("비밀번호" NOT NULL ENABLE);
  ALTER TABLE "C##KICKBOARD"."개인회원" MODIFY ("이름" NOT NULL ENABLE);
  ALTER TABLE "C##KICKBOARD"."개인회원" MODIFY ("연락처" NOT NULL ENABLE);
  ALTER TABLE "C##KICKBOARD"."개인회원" ADD CONSTRAINT "CK_개인회원_보유포인트" CHECK (보유포인트 >= 0) ENABLE;
  ALTER TABLE "C##KICKBOARD"."개인회원" ADD PRIMARY KEY ("회원ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table 신고사진
--------------------------------------------------------

  ALTER TABLE "C##KICKBOARD"."신고사진" MODIFY ("사진URL" NOT NULL ENABLE);
  ALTER TABLE "C##KICKBOARD"."신고사진" ADD PRIMARY KEY ("사진ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table 신고관리
--------------------------------------------------------

  ALTER TABLE "C##KICKBOARD"."신고관리" MODIFY ("신고일시" NOT NULL ENABLE);
  ALTER TABLE "C##KICKBOARD"."신고관리" ADD CONSTRAINT "CK_신고관리_처리상태" CHECK (처리상태 IN ('접수', '처리중', '완료')) ENABLE;
  ALTER TABLE "C##KICKBOARD"."신고관리" ADD PRIMARY KEY ("신고번호")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table 킥보드
--------------------------------------------------------

  ALTER TABLE "C##KICKBOARD"."킥보드" ADD CONSTRAINT "CK_킥보드_누적주행거리" CHECK (누적주행거리 >= 0) ENABLE;
  ALTER TABLE "C##KICKBOARD"."킥보드" ADD CONSTRAINT "CK_킥보드_배터리잔량" CHECK (배터리잔량 BETWEEN 0 AND 100) ENABLE;
  ALTER TABLE "C##KICKBOARD"."킥보드" ADD CONSTRAINT "CK_킥보드_기기상태" CHECK (기기상태 IN ('대여가능', '대여중', '정비중', '고장')) ENABLE;
  ALTER TABLE "C##KICKBOARD"."킥보드" ADD PRIMARY KEY ("기기ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table 주차금지구역
--------------------------------------------------------

  ALTER TABLE "C##KICKBOARD"."주차금지구역" MODIFY ("중심위도" NOT NULL ENABLE);
  ALTER TABLE "C##KICKBOARD"."주차금지구역" MODIFY ("중심경도" NOT NULL ENABLE);
  ALTER TABLE "C##KICKBOARD"."주차금지구역" MODIFY ("반경" NOT NULL ENABLE);
  ALTER TABLE "C##KICKBOARD"."주차금지구역" ADD CONSTRAINT "CK_주차금지구역_반경" CHECK (반경 > 0) ENABLE;
  ALTER TABLE "C##KICKBOARD"."주차금지구역" ADD CONSTRAINT "CK_주차금지구역_기본벌금액" CHECK (기본벌금액 >= 0) ENABLE;
  ALTER TABLE "C##KICKBOARD"."주차금지구역" ADD PRIMARY KEY ("구역ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table 결제내역
--------------------------------------------------------

  ALTER TABLE "C##KICKBOARD"."결제내역" MODIFY ("결제금액" NOT NULL ENABLE);
  ALTER TABLE "C##KICKBOARD"."결제내역" ADD CONSTRAINT "CK_결제내역_결제금액" CHECK (결제금액 >= 0) ENABLE;
  ALTER TABLE "C##KICKBOARD"."결제내역" ADD CONSTRAINT "CK_결제내역_결제상태" CHECK (결제상태 IN ('결제완료', '결제대기', '환불')) ENABLE;
  ALTER TABLE "C##KICKBOARD"."결제내역" ADD PRIMARY KEY ("결제번호")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
  ALTER TABLE "C##KICKBOARD"."결제내역" ADD UNIQUE ("대여번호")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table 벌금부과
--------------------------------------------------------

  ALTER TABLE "C##KICKBOARD"."벌금부과" ADD CONSTRAINT "CK_벌금부과_최종벌금액" CHECK (최종벌금액 >= 0) ENABLE;
  ALTER TABLE "C##KICKBOARD"."벌금부과" ADD CONSTRAINT "CK_벌금부과_납부여부" CHECK (납부여부 IN ('예', '아니요')) ENABLE;
  ALTER TABLE "C##KICKBOARD"."벌금부과" ADD PRIMARY KEY ("벌금번호")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
  ALTER TABLE "C##KICKBOARD"."벌금부과" ADD UNIQUE ("대여번호")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table 재배치이력
--------------------------------------------------------

  ALTER TABLE "C##KICKBOARD"."재배치이력" MODIFY ("수거위도" NOT NULL ENABLE);
  ALTER TABLE "C##KICKBOARD"."재배치이력" MODIFY ("수거경도" NOT NULL ENABLE);
  ALTER TABLE "C##KICKBOARD"."재배치이력" MODIFY ("재배치위도" NOT NULL ENABLE);
  ALTER TABLE "C##KICKBOARD"."재배치이력" MODIFY ("재배치경도" NOT NULL ENABLE);
  ALTER TABLE "C##KICKBOARD"."재배치이력" MODIFY ("처리일시" NOT NULL ENABLE);
  ALTER TABLE "C##KICKBOARD"."재배치이력" ADD PRIMARY KEY ("재배치번호")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table 개인회원
--------------------------------------------------------

  ALTER TABLE "C##KICKBOARD"."개인회원" ADD CONSTRAINT "FK_개인회원_등급정책" FOREIGN KEY ("등급명")
	  REFERENCES "C##KICKBOARD"."등급정책" ("등급명") ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table 결제내역
--------------------------------------------------------

  ALTER TABLE "C##KICKBOARD"."결제내역" ADD CONSTRAINT "FK_결제내역_대여이력" FOREIGN KEY ("대여번호")
	  REFERENCES "C##KICKBOARD"."대여이력" ("대여번호") ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table 대여이력
--------------------------------------------------------

  ALTER TABLE "C##KICKBOARD"."대여이력" ADD CONSTRAINT "FK_대여이력_개인회원" FOREIGN KEY ("회원ID")
	  REFERENCES "C##KICKBOARD"."개인회원" ("회원ID") ENABLE;
  ALTER TABLE "C##KICKBOARD"."대여이력" ADD CONSTRAINT "FK_대여이력_킥보드" FOREIGN KEY ("기기ID")
	  REFERENCES "C##KICKBOARD"."킥보드" ("기기ID") ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table 벌금부과
--------------------------------------------------------

  ALTER TABLE "C##KICKBOARD"."벌금부과" ADD CONSTRAINT "FK_벌금부과_대여이력" FOREIGN KEY ("대여번호")
	  REFERENCES "C##KICKBOARD"."대여이력" ("대여번호") ENABLE;
  ALTER TABLE "C##KICKBOARD"."벌금부과" ADD CONSTRAINT "FK_벌금부과_주차금지구역" FOREIGN KEY ("구역ID")
	  REFERENCES "C##KICKBOARD"."주차금지구역" ("구역ID") ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table 신고관리
--------------------------------------------------------

  ALTER TABLE "C##KICKBOARD"."신고관리" ADD CONSTRAINT "FK_신고관리_개인회원" FOREIGN KEY ("회원ID")
	  REFERENCES "C##KICKBOARD"."개인회원" ("회원ID") ENABLE;
  ALTER TABLE "C##KICKBOARD"."신고관리" ADD CONSTRAINT "FK_신고관리_킥보드" FOREIGN KEY ("기기ID")
	  REFERENCES "C##KICKBOARD"."킥보드" ("기기ID") ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table 신고사진
--------------------------------------------------------

  ALTER TABLE "C##KICKBOARD"."신고사진" ADD CONSTRAINT "FK_신고사진_신고관리" FOREIGN KEY ("신고번호")
	  REFERENCES "C##KICKBOARD"."신고관리" ("신고번호") ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table 재배치이력
--------------------------------------------------------

  ALTER TABLE "C##KICKBOARD"."재배치이력" ADD CONSTRAINT "FK_재배치이력_킥보드" FOREIGN KEY ("기기ID")
	  REFERENCES "C##KICKBOARD"."킥보드" ("기기ID") ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table 정비부품사용
--------------------------------------------------------

  ALTER TABLE "C##KICKBOARD"."정비부품사용" ADD CONSTRAINT "FK_정비부품사용_정비작업" FOREIGN KEY ("작업번호", "기기ID")
	  REFERENCES "C##KICKBOARD"."정비작업" ("작업번호", "기기ID") ENABLE;
  ALTER TABLE "C##KICKBOARD"."정비부품사용" ADD CONSTRAINT "FK_정비부품사용_정비부품" FOREIGN KEY ("부품코드")
	  REFERENCES "C##KICKBOARD"."정비부품" ("부품코드") ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table 정비작업
--------------------------------------------------------

  ALTER TABLE "C##KICKBOARD"."정비작업" ADD CONSTRAINT "FK_정비작업_킥보드" FOREIGN KEY ("기기ID")
	  REFERENCES "C##KICKBOARD"."킥보드" ("기기ID") ENABLE;
