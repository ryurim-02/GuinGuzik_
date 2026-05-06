<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!doctype html>
<html lang="ko">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>1:1 문의 - 잡아따</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/DW.css">
  </head>
  <body>
    <header class="header">
      <div class="header-inner">
        <div class="logo"><a href="${pageContext.request.contextPath}/index.jsp">잡아따</a></div>
        <nav class="main-nav">
          <ul>
            <li><a href="posting-list.html">채용공고</a></li>
            <li>
              <a href="${pageContext.request.contextPath}/inquiryList.jsp" style="color: #2563eb">1:1 문의</a>
            </li>
            <li><a href="notice-list.html">공지사항</a></li>
          </ul>
        </nav>
        <div class="user-menu"></div>
      </div>
    </header>

    <div class="main-content">
      <div
        style="
          display: flex;
          justify-content: space-between;
          align-items: center;
          margin-bottom: 24px;
        "
      >
        <h2>💬 1:1 문의</h2>
        <a href="${pageContext.request.contextPath}/inquiryWrite.jsp" class="btn btn-primary">문의 작성</a>
      </div>

      <!-- 자주 묻는 질문 -->
      <div
        style="
          background: #fff;
          border-radius: 12px;
          padding: 24px;
          box-shadow: 0 1px 3px rgba(0, 0, 0, 0.08);
          margin-bottom: 30px;
        "
      >
        <h3 style="margin-bottom: 16px">❓ 자주 묻는 질문</h3>
        <div
          style="
            border-bottom: 1px solid #f1f5f9;
            padding: 12px 0;
            cursor: pointer;
          "
          onclick="
            this.querySelector('.faq-answer').style.display =
              this.querySelector('.faq-answer').style.display === 'block'
                ? 'none'
                : 'block'
          "
        >
          <strong>Q. 회원가입은 어떻게 하나요?</strong>
          <div
            class="faq-answer"
            style="
              display: none;
              margin-top: 8px;
              color: #64748b;
              padding-left: 20px;
            "
          >
            A. 메인페이지 상단의 '회원가입' 버튼을 클릭하여 필수 정보를
            입력하시면 됩니다.
          </div>
        </div>
        <div
          style="
            border-bottom: 1px solid #f1f5f9;
            padding: 12px 0;
            cursor: pointer;
          "
          onclick="
            this.querySelector('.faq-answer').style.display =
              this.querySelector('.faq-answer').style.display === 'block'
                ? 'none'
                : 'block'
          "
        >
          <strong>Q. 기업회원은 바로 이용이 가능한가요?</strong>
          <div
            class="faq-answer"
            style="
              display: none;
              margin-top: 8px;
              color: #64748b;
              padding-left: 20px;
            "
          >
            A. 기업회원은 관리자의 승인 후 이용이 가능합니다.
          </div>
        </div>
        <div
          style="padding: 12px 0; cursor: pointer"
          onclick="
            this.querySelector('.faq-answer').style.display =
              this.querySelector('.faq-answer').style.display === 'block'
                ? 'none'
                : 'block'
          "
        >
          <strong>Q. 지원 취소는 어떻게 하나요?</strong>
          <div
            class="faq-answer"
            style="
              display: none;
              margin-top: 8px;
              color: #64748b;
              padding-left: 20px;
            "
          >
            A. 마이페이지 > 입사지원 현황에서 '검토중' 상태 이전까지 취소가
            가능합니다.
          </div>
        </div>
      </div>

      <!-- 내 문의 목록 -->
      <h3 style="margin-bottom: 16px">📝 내 문의 내역</h3>
      <div class="table-container">
        <table>
          <thead>
            <tr>
              <th>번호</th>
              <th>제목</th>
              <th>작성일</th>
              <th>상태</th>
            </tr>
          </thead>
          <tbody>
            <tr
              style="cursor: pointer"
              onclick="location.href = 'board-write.html'"
            >
              <td>3</td>
              <td>공고 등록 관련 문의드립니다</td>
              <td>2026.04.22</td>
              <td>
                <span style="color: #f59e0b; font-weight: 600">답변대기</span>
              </td>
            </tr>
            <tr
              style="cursor: pointer"
              onclick="location.href = 'board-write.html'"
            >
              <td>2</td>
              <td>이력서 열람 관련 질문</td>
              <td>2026.04.20</td>
              <td>
                <span style="color: #22c55e; font-weight: 600">답변완료</span>
              </td>
            </tr>
            <tr
              style="cursor: pointer"
              onclick="location.href = 'board-write.html'"
            >
              <td>1</td>
              <td>회원가입 오류 문의</td>
              <td>2026.04.18</td>
              <td>
                <span style="color: #22c55e; font-weight: 600">답변완료</span>
              </td>
            </tr>
          </tbody>
        </table>
      </div>
      <div class="pagination">
        <a href="#">&lt;</a><span class="active">1</span><a href="#">&gt;</a>
      </div>
    </div>
    <footer class="footer">
      <div class="footer-inner">
        <div><h3>잡아따</h3></div>
        <div><p>© 2026 잡아따(JobAdda).</p></div>
      </div>
    </footer>
    <script>
	  localStorage.setItem("loginUser", JSON.stringify({
	    name: "(주)좋은회사",
	    role: "COMPANY",
	    id: "company1"
	  }));
	</script>
	<script src="${pageContext.request.contextPath}/js/app.js"></script>
  </body>
</html>