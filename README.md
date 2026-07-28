# 잡아따 (GuinGuzik)

> 구인구직 매칭 플랫폼 — 구직자 · 기업 · 관리자 3-Role 웹 서비스

Spring 프레임워크 없이 **Servlet/JSP만으로 Model2 MVC 구조를 직접 구현**한 팀 프로젝트입니다.
DispatcherServlet과 Action 매핑 체계를 리플렉션 기반으로 직접 설계하여, 프레임워크가 내부적으로 무엇을 해주는지를 코드 레벨에서 이해하는 것을 목표로 했습니다.

<!-- TODO: 배포 URL 또는 시연 영상 링크가 있으면 여기에 -->

<br>

## 📌 프로젝트 개요

| 항목 | 내용 |
|---|---|
| 프로젝트명 | 잡아따 (GuinGuzik) |
| 개발 기간 | TODO: 2026.04.17 ~ 2026.06.02 |
| 팀 구성 | TODO: 4명 (팀장 1 / 팀원 3) |
| 담당 역할 | 팀장 / 기업 회원 전 기능, 인재 검색, 카테고리 관리, 공고 관련 기능 |
| 규모 | Java 193개 · JSP 83개 · 약 16,700 LOC · 테이블 17개 · Action 139개 |

<br>

## 🛠 기술 스택

**Backend**
`Java 17` `Jakarta Servlet 6.0` `JSP / JSTL 3.0` `JDBC` `WebSocket (jakarta.websocket)`

**Database**
`Oracle 21c XE` `Tomcat JNDI DataSource (DBCP)`

**Frontend**
`JSP` `JavaScript (ES6)` `jQuery` `AJAX` `CSS`

**Library**
`ojdbc8` `jBCrypt 0.4` `JavaMail 1.4.7` `Jackson 1.9.11`

**Environment**
`Apache Tomcat 10.1` `Eclipse IDE` `Git / GitHub`

<br>

## 🏗 아키텍처

### 프레임워크 없는 Model2 MVC — 직접 구현한 DispatcherServlet

Spring MVC를 사용하지 않고, 프론트 컨트롤러 패턴을 직접 구현했습니다.

```
Client ──► *.do ──► DispatcherServlet ──► Action 구현체 ──► DAO ──► Oracle
                          │                    │
                    (properties 기반          (VO 반환)
                     URL ↔ 클래스 매핑)          │
                          ▼                    ▼
                    ViewResolver ──────► /WEB-INF/views/*.jsp
```

**동작 방식**

1. `web.xml`에서 `*.do` 요청을 `DispatcherServlet` 단일 진입점으로 매핑
2. 서버 기동 시 `init()`에서 도메인별로 분리된 4개의 `.properties` 파일을 로드
   (`MY / DW / RR / MB.properties` — 팀원별 매핑 충돌을 방지하기 위해 파일을 분리)
3. `Class.forName().getDeclaredConstructor().newInstance()` 리플렉션으로 Action 객체를 생성해
   `Map<String, Action>` 커맨드 맵에 캐싱 → 요청마다 객체를 생성하지 않음
4. 요청 URI로 Action을 조회 → `execute()` 실행 → 반환된 뷰 경로를 `viewPath` 기준으로 조합해 forward
5. 모든 JSP는 `/WEB-INF/views/` 하위에 배치하여 URL 직접 접근을 차단

```properties
# MY.properties
/company/jobPost.do=kr.company.action.JobPostAction
/company/applicantList.do=kr.company.action.ApplicantListAction
```

> 이 구조 덕분에 신규 기능 추가 시 **Action 클래스 1개 + properties 1줄**만 추가하면 되어,
> 4명이 동시에 작업하면서도 컨트롤러 코드 충돌이 발생하지 않았습니다.

### 패키지 구조

```
src/main/java/kr/
├── controller/     # DispatcherServlet, Action 인터페이스
├── util/           # DBUtil, FileUtil, MailUtil, PagingUtil, StringUtil
├── member/         # 회원 인증 (로그인/회원가입/아이디·비밀번호 찾기)
├── company/        # 기업 회원 (공고 CRUD, 지원자 관리, 인재 검색)
├── jobseeker/      # 구직자 (이력서, 지원 현황, 북마크)
├── job/            # 채용공고 조회 · 검색
├── resume/         # 이력서
├── apply/          # 지원
├── chat/           # WebSocket 실시간 채팅
├── inbox/          # 알림함
├── bookmark/       # 스크랩 (공고 / 기업)
├── notice/         # 공지사항
├── inquiry/        # 1:1 문의
├── report/         # 공고 신고
├── category/       # 직무 · 지역 카테고리
└── admin/          # 관리자 (회원/기업/공고/신고/문의 관리)

src/main/webapp/
├── META-INF/context.xml     # JNDI DataSource 설정
├── WEB-INF/
│   ├── web.xml
│   ├── *.properties         # URL ↔ Action 매핑
│   └── views/               # JSP (외부 직접 접근 차단)
├── sql/                     # DDL 스크립트
├── css/ · images/
```

<br>

## 🗂 데이터베이스 설계

**17개 테이블 / 15개 시퀀스**

핵심은 `user_account`를 **통합 계정 테이블**로 두고, 여기서 구직자(`user_detail`)와 기업(`company_profile`)이 각각 1:1로 확장되는 구조입니다.
채팅·북마크·신고 등 "누가 했는지"를 참조하는 모든 테이블이 `user_account` 하나만 바라보게 되어, 구직자든 기업이든 동일한 FK로 처리할 수 있습니다.

```
user_account (통합 계정 · user_auth로 권한 구분)
├── user_detail        (구직자 상세)  ─┬─ user_resume ── job_application
│                                     ├─ experience
│                                     └─ user_bookmark
├── company_profile    (기업 상세)    ─┬─ job_post ──┬── job_application
│                                     │             ├── reports
│                                     │             └── user_bookmark
│                                     └─ company_bookmark
├── chat_room ── chat_message
├── inbox      (알림)
├── notice · inquiry
└── JOB_CATEGORY · REGION_CATEGORY  (직무 / 지역 공통 코드)
```

<!-- TODO: ERD 이미지 첨부 시 아래 주석 해제
![ERD](./docs/erd.png)
-->

<br>

## ✨ 주요 기능

### 공통
- **BCrypt 단방향 해싱** 기반 회원가입 / 로그인 (구직자 · 기업 계정 분리)
- **Gmail SMTP 인증코드 발송**을 통한 아이디 / 비밀번호 찾기
- 직무 · 지역 2단계 카테고리 기반 공고 검색 + 페이징
- 공지사항 / 1:1 문의 게시판

### 구직자
- 이력서 작성 · 공개 여부 설정 · 경력(experience) 관리
- 공고 지원 및 지원 현황 조회
- 관심 공고 / 관심 기업 북마크 (AJAX 토글)
- 부적절 공고 신고

### 기업
- 채용공고 등록 · 수정 · 삭제 · 마감 상태 관리
- 지원자 목록 조회 및 지원 상태 변경 (서류검토 / 합격 / 불합격)
- 조건 기반 **인재 검색** 및 공개 이력서 열람
- 관심 인재 스크랩

### 관리자
- 기업 가입 승인 / 반려 처리
- 회원 정지 · 해제, 공고 및 신고 관리, 문의 답변
- 대시보드 통계

### 실시간 채팅
- `jakarta.websocket` 기반 구직자 ↔ 기업 1:1 채팅
- 별도 알림 Endpoint(`ChatNoticeEndpoint`)로 **읽지 않은 메시지 수 실시간 배지 갱신**

<br>

## 🔥 트러블슈팅

### 1. 기업 회원의 승인 상태에 따른 접근 제어

**문제**
기업 회원은 가입 즉시 모든 기능을 쓸 수 없고, 관리자 승인을 받아야 합니다. 그런데 "승인 대기", "반려", "승인 후 정보수정으로 재심사 대기" 등 상태가 뒤섞이면서 어떤 메뉴를 열어줘야 하는지 판단 로직이 각 Action에 흩어져 중복되고 있었습니다. 특히 **한 번 승인받은 적 있는 기업이 정보 수정으로 다시 대기 상태가 된 경우**, 기존 지원자 관리 기능까지 막혀버리는 문제가 있었습니다.

**해결**
`approval_status`(대기/승인/반려)와 `approved_once`(승인 이력 여부) **2개 축의 조합**으로 접근 범위를 재정의하고, 판단 로직을 `CompanyAuthUtil`로 중앙화했습니다.

| approval_status | approved_once | 접근 가능 범위 |
|---|---|---|
| 대기 | N | 기업 홈만 |
| 반려 | N | 기업 홈 + 정보수정 |
| 승인 | Y | 전체 |
| 반려 / 대기 | Y | 공고 등록 제외 전체 |

`canAccessGeneral()` · `canPostJob()` · `canModify()` 세 메서드로 분리하여, 각 Action은 조건문 대신 유틸 호출 한 줄로 권한을 검사하도록 정리했습니다.

> **배운 점** — 상태가 늘어날수록 if문을 추가하는 방식은 한계가 있고, 권한 판단은 한 곳에 모아야 상태 조합이 추가돼도 안전하게 확장된다는 것을 체감했습니다.

<!-- TODO: 아래 항목들은 실제 겪은 내용으로 채우기. 아래는 뼈대 예시 -->

### 2. 동적 검색 조건에서의 PreparedStatement 파라미터 인덱스 관리

**문제**
공고 검색은 키워드 · 직무 · 지역 조건이 선택적으로 조합되기 때문에 SQL을 동적으로 만들어야 했습니다. 초기에는 조건을 문자열로 이어 붙였는데, 조건 개수에 따라 `?` 바인딩 순서가 어긋나 `ORA-01008: 일부 변수가 결합되지 않았습니다` 오류가 반복적으로 발생했습니다.

**해결**
조건절을 `sub_sql`로 분리해 조립하되 값은 절대 문자열에 넣지 않고 `?`로 유지하고, 바인딩 시점에 `cnt` 카운터 변수로 인덱스를 순차 증가시키도록 통일했습니다. COUNT 쿼리와 목록 쿼리가 동일한 `sub_sql`을 공유하게 만들어 조건 불일치로 인한 페이징 오류도 함께 제거했습니다.

> **배운 점** — 동적 SQL에서도 값 바인딩은 반드시 `?`로 유지해야 SQL Injection을 원천 차단할 수 있고, 조건절과 바인딩 로직을 같은 흐름에서 관리해야 인덱스가 어긋나지 않습니다.

### 3. <!-- TODO: 세 번째 트러블슈팅 -->

**문제**

**해결**

> **배운 점** —

<br>

## 🚀 실행 방법

### 요구 사항
- JDK 17
- Apache Tomcat 10.1 (Jakarta EE 9+ / `jakarta.*` 네임스페이스)
- Oracle Database 21c XE

### 1. DB 스키마 생성
```sql
-- src/main/webapp/sql/MY.sql 실행
```

### 2. DataSource 설정
`src/main/webapp/META-INF/context.xml.example`을 `context.xml`로 복사한 뒤 본인 환경에 맞게 수정합니다.

```xml
<Resource name="jdbc/xe"
          auth="Container"
          type="javax.sql.DataSource"
          username="YOUR_DB_USER"
          password="YOUR_DB_PASSWORD"
          driverClassName="oracle.jdbc.OracleDriver"
          url="jdbc:oracle:thin:@localhost:1521:xe"
          maxTotal="20" maxIdle="10" />
```

> ⚠️ `context.xml`은 `.gitignore`에 등록되어 있습니다. 실제 계정 정보를 커밋하지 마세요.

### 3. 메일 발송 환경변수 설정
이메일 인증 기능은 Gmail 앱 비밀번호를 환경변수로 읽습니다.

```bash
export GMAIL_ID="your@gmail.com"
export GMAIL_APP_PASSWORD="your-app-password"
```

### 4. 라이브러리
`ojdbc8.jar`는 라이선스 정책상 저장소에 포함하지 않았습니다.
[Oracle JDBC Driver 다운로드](https://www.oracle.com/database/technologies/appdev/jdbc-downloads.html) 후 `WEB-INF/lib`에 추가해 주세요.

### 5. 서버 기동
Tomcat 10.1에 배포 후 `http://localhost:8080/GuinGuzik/` 접속

<br>

## 👥 팀 구성 및 역할

<!-- TODO: 실제 팀원 정보로 교체 -->

| 이름 | 역할 | 담당 기능 |
|---|---|---|
| **본인 이름** | 팀장 | 기업 회원 전 기능, 인재 검색, 카테고리 관리, 공고 관련 기능 |
| 팀원 A | 관리자 기능, 공지사항
| 팀원 B | 알림 기능, 1:1채팅 기능, 문의 기능
| 팀원 C | 일반 회원 전 기능, 이력서 관리 기능

<br>

## 📝 회고

<!-- TODO: 2~3문단. 아래는 방향성 예시 -->

프레임워크 없이 MVC를 직접 구현하면서, Spring의 `@Controller`와 `@RequestMapping`이 실제로는 리플렉션 기반 커맨드 맵과 다르지 않다는 것을 코드로 확인할 수 있었습니다. 이후 Spring Boot 프로젝트를 진행할 때 `DispatcherServlet`과 `ViewResolver`의 동작을 추측이 아니라 경험으로 이해한 상태에서 접근할 수 있었던 것이 가장 큰 수확이었습니다.

아쉬웠던 점은 <!-- TODO: 예) DAO에 트랜잭션 처리가 분산되어 있어 재사용성이 떨어졌던 부분, 관리자 판별을 상수 배열로 하드코딩한 부분 등 -->

<br>
