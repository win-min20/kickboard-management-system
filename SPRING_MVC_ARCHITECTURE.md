# 공유 킥보드 통합 관리 시스템 — Spring MVC & 순수 JDBC 설계 문서

> 본 문서는 2026년 2학기 데이터베이스프로그래밍 13조 최종 보고서의 **Spring Web MVC 설계 및 순수 JDBC 구현 구조** 정리를 위해 실제 구현된 소스코드(`kickboard-web/`)를 기준으로 작성되었습니다.

---

## 1. 전체 아키텍처 (Spring MVC + 순수 JDBC)

`JdbcTemplate`과 `JPA`를 배제하고 **표준 `java.sql.*` API**와 **`HikariCP`(`javax.sql.DataSource`)**만으로 데이터베이스 계층을 구성했습니다.

```mermaid
flowchart LR
    Browser["웹 브라우저 (Thymeleaf GUI)"] --> Controller["Controller 계층\n(Kickboard / Rental / Report)"]
    Controller --> Service["Service 계층\n(비즈니스 로직 · 수동 JDBC 트랜잭션 · 병행 제어)"]
    Service --> Repository["Repository 계층\n(순수 JDBC DAO 5종)"]
    Repository --> DataSource["JdbcConfig\n(HikariDataSource)"]
    DataSource --> Oracle["Oracle 18c XE (C##KICKBOARD)\n13개 테이블 · TRG_START_RENTAL · PROC_RETURN_KICKBOARD"]
```

### 계층별 책임 분리 원칙
1. **Controller 계층 (`com.deu.kickboard.controller`)**
   - HTTP 요청 수신, 폼 바인딩(`@ModelAttribute`, `@RequestParam`, `@PathVariable`), 회원 세션 관리(`MemberSessionHelper`), 뷰 이름 반환 및 PRG(Post-Redirect-Get) 리다이렉트만 담당합니다.
   - `Repository`나 `DataSource`, `java.sql.*`을 **직접 참조하지 않고 반드시 Service 계층만 호출**합니다.
2. **Service 계층 (`com.deu.kickboard.service`)**
   - 도메인 유효성 검증, Oracle 오류코드(`ORA-00001`, `ORA-02292`)를 사용자 친화적 `BusinessException`으로 변환, 다중 SQL·행 잠금·프로시저 호출의 **수동 JDBC 트랜잭션 경계**(`JdbcTransaction.execute`: `conn.setAutoCommit(false)` → `commit()` / `rollback()`)와 동시성 제어를 담당합니다.
3. **Repository 계층 (`com.deu.kickboard.repository`)**
   - `DataSource`에서 `Connection`을 획득하거나(단독 쿼리), Service가 연 트랜잭션 `Connection`을 파라미터로 전달받아(복합 트랜잭션) 순수 JDBC(`Statement`, `PreparedStatement`, `CallableStatement`, `ResultSet`) SQL을 실행하고 도메인 POJO로 매핑합니다.
   - 모든 JDBC 자원은 `try-with-resources`로 안전하게 해제합니다.

---

## 2. 순수 JDBC 기초 핵심 구성요소 적용 현황

| JDBC 핵심 요소 | 적용 클래스 / 메서드 | 역할 및 구현 포인트 |
| :--- | :--- | :--- |
| **`DataSource` (`HikariDataSource`)** | `JdbcConfig.dataSource()` | `oracle.jdbc.OracleDriver` 기반 커넥션 풀(`KickboardJdbcPool`) 구성 (`JdbcTemplate`·JPA 미사용) |
| **`Connection` 수동 트랜잭션** | `JdbcTransaction.execute()` (`RentalService`, `ReportService`) | `setAutoCommit(false)` → 작업 수행 → `commit()`, 예외 시 `rollback()` 및 `autoCommit` 상태 안전 복구 |
| **`Statement`** | `NoParkingZoneRepository.findAllZones()`<br>`MemberRepository.findAllMembers()`<br>`RentalRepository.nextRentalId()`<br>`ReportRepository.nextReportId()` | 바인딩 파라미터가 없는 단순 전체 목록 조회 및 `NVL(MAX(...), 0) + 1` 번호 채번 |
| **`PreparedStatement`** | `KickboardRepository.*`, `RentalRepository.*`, `MemberRepository.findById()`, `ReportRepository.*` | `?` 플레이스홀더 바인딩을 통한 안전한 **검색(SELECT)·삽입(INSERT)·갱신(UPDATE)·삭제(DELETE)** 및 **`SELECT ... FOR UPDATE`** 행 잠금 |
| **`CallableStatement`** | `RentalRepository.callReturnProcedure()` | `{call PROC_RETURN_KICKBOARD(?, ?, ?, ?)}` 호출 (`zoneId`가 비어 있으면 `cs.setNull(4, Types.VARCHAR)` 바인딩) |
| **`ResultSet`** | 각 Repository의 `map*()` 메서드 | `rs.next()`, `rs.getTimestamp()` → `LocalDateTime`, `rs.wasNull()`을 이용한 Nullable 숫자 컬럼 안전 매핑 |

---

## 3. Service 중심 Controller ↔ Service ↔ Repository 연관 메서드 매핑표

### 3.1 킥보드 조회 및 관리 (`KickboardService`)

| 기능 (CRUD) | Controller 메서드 (HTTP 매핑) | Service 메서드 | 호출 Repository 메서드 | JDBC 객체 · SQL/DB 동작 |
| :--- | :--- | :--- | :--- | :--- |
| 대여 가능 킥보드 검색 (**검색**) | `KickboardController.listAvailable()`<br>`GET /kickboards` | `KickboardService.getAvailableKickboards()`<br>`KickboardService.getAllMembers()` | `KickboardRepository.findAvailableKickboards()`<br>`MemberRepository.findAllMembers()` | `PreparedStatement` (`기기상태='대여가능'`, 키워드·배터리 필터)<br>`Statement` (`개인회원` 목록) |
| 전체 킥보드 조건 검색 (**검색**) | `KickboardController.manageKickboards()`<br>`GET /kickboards/manage` | `KickboardService.searchKickboards()`<br>`KickboardService.getAllMembers()` | `KickboardRepository.findAllKickboards()`<br>`MemberRepository.findAllMembers()` | `PreparedStatement` (상태·키워드 동적 조건 `SELECT`) |
| 킥보드 신규 등록 (**삽입**) | `KickboardController.createKickboard()`<br>`POST /kickboards` | `KickboardService.registerKickboard()` | `KickboardRepository.insertKickboard()` | `PreparedStatement` (`INSERT INTO 킥보드`), `ORA-00001` 중복 PK 방어 |
| 킥보드 수정 화면 조회 (**검색**) | `KickboardController.editForm()`<br>`GET /kickboards/{deviceId}/edit` | `KickboardService.getKickboard()` | `KickboardRepository.findById()` | `PreparedStatement` (`WHERE 기기ID = ?`) |
| 킥보드 정보 수정 (**갱신**) | `KickboardController.updateKickboard()`<br>`POST /kickboards/{deviceId}/edit` | `KickboardService.modifyKickboard()` | `KickboardRepository.updateKickboard()` | `PreparedStatement` (`UPDATE 킥보드 SET ... WHERE 기기ID = ?`) |
| 킥보드 삭제 (**삭제**) | `KickboardController.deleteKickboard()`<br>`POST /kickboards/{deviceId}/delete` | `KickboardService.removeKickboard()` | `KickboardRepository.deleteKickboard()` | `PreparedStatement` (`DELETE FROM 킥보드`), `ORA-02292` FK 참조 방어 |

### 3.2 대여 · 반납 · 결제 · 병행 제어 (`RentalService`)

| 기능 (CRUD · DB 객체) | Controller 메서드 (HTTP 매핑) | Service 메서드 | 호출 Repository 메서드 | JDBC 객체 · SQL/트리거/프로시저 |
| :--- | :--- | :--- | :--- | :--- |
| 내 이용 내역 조회 (**검색 · JOIN**) | `RentalController.myRentals()`<br>`GET /rentals` | `RentalService.getMemberRentals()`<br>`RentalService.getAllMembers()` | `RentalRepository.findRentalHistoryByMemberId()`<br>`MemberRepository.findAllMembers()` | `PreparedStatement` (`대여이력` ⟕ `결제내역` ⟕ `벌금부과` 3테이블 LEFT JOIN) |
| 킥보드 대여 (**삽입 · 트리거 · 행 잠금**) | `RentalController.rentKickboard()`<br>`POST /rentals` | `RentalService.rentKickboard()` *(수동 JDBC 트랜잭션)* | `MemberRepository.findById()`<br>`KickboardRepository.findByIdForUpdate(conn)`<br>`RentalRepository.nextRentalId(conn)`<br>`RentalRepository.insertRental(conn)` | `PreparedStatement` (`SELECT ... FOR UPDATE`) → `Statement` (`MAX+1`) → `PreparedStatement` (`INSERT INTO 대여이력` → **`TRG_START_RENTAL`** 자동 실행으로 `'대여중'` 전환) → `conn.commit()` |
| 반납 화면 조회 (**검색**) | `RentalController.returnForm()`<br>`GET /rentals/{rentalId}/return` | `RentalService.getReturnFormData()` | `RentalRepository.findRentalById()`<br>`NoParkingZoneRepository.findAllZones()` | `PreparedStatement` (대여 단건 조회)<br>`Statement` (`주차금지구역` 16개 목록) |
| 킥보드 반납 처리 (**갱신+삽입 · 저장 프로시저**) | `RentalController.returnKickboard()`<br>`POST /rentals/{rentalId}/return` | `RentalService.returnKickboard()` *(수동 JDBC 트랜잭션)* | `RentalRepository.findRentalById()`<br>`RentalRepository.callReturnProcedure(conn)`<br>`RentalRepository.findReturnResultByRentalId()` | 기존 샘플 중복 결제행 사전 방어 → **`CallableStatement`** (`{call PROC_RETURN_KICKBOARD(?, ?, ?, ?)}`) → `conn.commit()` → `PreparedStatement` (생성된 결제·벌금 결과 4테이블 JOIN 조회) |
| 반납 결과 화면 조회 (**검색**) | `RentalController.returnResult()`<br>`GET /rentals/{rentalId}/result` | `RentalService.getReturnResult()` | `RentalRepository.findReturnResultByRentalId()` | `PreparedStatement` (`대여이력`·`결제내역`·`벌금부과`·`주차금지구역` JOIN) |
| 이용요금 결제 완료 (**갱신**) | `RentalController.completePayment()`<br>`POST /payments/{paymentId}/pay` | `RentalService.completePayment()` | `RentalRepository.updatePaymentStatus()` | `PreparedStatement` (`UPDATE 결제내역 SET 결제수단=?, 결제상태='결제완료'`) |
| 벌금 납부 완료 (**갱신**) | `RentalController.payFine()`<br>`POST /fines/{fineId}/pay` | `RentalService.payFine()` | `RentalRepository.updateFinePaidStatus()` | `PreparedStatement` (`UPDATE 벌금부과 SET 납부여부='예'`) |
| 동시 대여 테스트 (**병행 제어 시연**) | `RentalController.concurrencyPage()` (`GET /rentals/concurrency`)<br>`RentalController.runConcurrencyTest()` (`POST /rentals/concurrency`) | `RentalService.simulateConcurrentRental()` | 내부 2개 스레드가 `RentalService.rentKickboard()` 동시 호출 + `KickboardRepository.findById()` | `ExecutorService(2)` + `CountDownLatch`로 동시 진입 → `SELECT ... FOR UPDATE` 행 잠금으로 **1건 성공 / 1건 충돌 차단** 확인 |

### 3.3 고장 · 불법주차 신고 관리 (`ReportService`)

| 기능 (CRUD) | Controller 메서드 (HTTP 매핑) | Service 메서드 | 호출 Repository 메서드 | JDBC 객체 · SQL/트랜잭션 |
| :--- | :--- | :--- | :--- | :--- |
| 신고 목록 검색 (**검색**) | `ReportController.listReports()`<br>`GET /reports` | `ReportService.getReports()`<br>`ReportService.getAllMembers()`<br>`ReportService.getAllKickboards()` | `ReportRepository.findAllReports()`<br>`MemberRepository.findAllMembers()`<br>`KickboardRepository.findAllKickboards()` | `PreparedStatement` (상태·키워드 검색 + `신고사진` 건수 서브쿼리) |
| 신고 접수 (**삽입**) | `ReportController.createReport()`<br>`POST /reports` | `ReportService.registerReport()` *(수동 JDBC 트랜잭션)* | `MemberRepository.findById()`<br>`KickboardRepository.findById()`<br>`ReportRepository.nextReportId(conn)`<br>`ReportRepository.insertReport(conn)` | `Statement` (`MAX+1`) → `PreparedStatement` (`INSERT INTO 신고관리`) → `conn.commit()` |
| 신고 처리상태 변경 (**갱신**) | `ReportController.updateStatus()`<br>`POST /reports/{reportId}/status` | `ReportService.changeReportStatus()` | `ReportRepository.updateReportStatus()` | `PreparedStatement` (`UPDATE 신고관리 SET 처리상태 = ? WHERE 신고번호 = ?`) |
| 신고 및 첨부사진 삭제 (**삭제 · 트랜잭션**) | `ReportController.deleteReport()`<br>`POST /reports/{reportId}/delete` | `ReportService.removeReport()` *(수동 JDBC 트랜잭션)* | `ReportRepository.deleteReportPhotos(conn)`<br>`ReportRepository.deleteReport(conn)` | `PreparedStatement` 자식(`신고사진`) 먼저 `DELETE` → 부모(`신고관리`) `DELETE` → `conn.commit()` (실패 시 전체 `rollback()`) |

---

## 4. 핵심 실행 시퀀스 (최종 보고서 다이어그램용)

```mermaid
sequenceDiagram
    actor User as 이용자(브라우저)
    participant RC as RentalController
    participant RS as RentalService
    participant KR as KickboardRepository
    participant RR as RentalRepository
    participant DB as Oracle 18c XE

    Note over User,DB: [흐름 1] 킥보드 대여 (SELECT FOR UPDATE + TRG_START_RENTAL)
    User->>RC: POST /rentals (deviceId, memberId)
    RC->>RS: rentKickboard(memberId, deviceId)
    RS->>DB: conn.setAutoCommit(false)
    RS->>KR: findByIdForUpdate(conn, deviceId)
    KR->>DB: SELECT ... FROM 킥보드 WHERE 기기ID=? FOR UPDATE
    RS->>RR: nextRentalId(conn) & insertRental(conn, ...)
    RR->>DB: INSERT INTO 대여이력 (...)
    DB-->>DB: TRG_START_RENTAL 자동 실행 (기기상태 → '대여중')
    RS->>DB: conn.commit()
    RC-->>User: 302 Redirect /rentals

    Note over User,DB: [흐름 2] 킥보드 반납 (CallableStatement → PROC_RETURN_KICKBOARD)
    User->>RC: POST /rentals/{id}/return (endLat, endLng, zoneId)
    RC->>RS: returnKickboard(rentalId, form)
    RS->>DB: conn.setAutoCommit(false)
    RS->>RR: callReturnProcedure(conn, rentalId, endLat, endLng, zoneId)
    RR->>DB: {call PROC_RETURN_KICKBOARD(?, ?, ?, ?)}
    DB-->>DB: 요금 계산 · 대여이력/킥보드 갱신 · 결제내역/벌금부과 생성
    RS->>DB: conn.commit()
    RS->>RR: findReturnResultByRentalId(rentalId)
    RC-->>User: 302 Redirect /rentals/{id}/result
```

---

## 5. 실행 및 테스트 방법

```powershell
# 1) 테스트 실행 (WebMvc 15개 + Oracle 18c XE 실DB 통합 테스트 6개)
cd kickboard-web
.\gradlew.bat test --no-daemon

# 2) 웹 서버 실행 (기본 포트: 8080)
.\gradlew.bat bootRun
# 브라우저 접속: http://localhost:8080
```
