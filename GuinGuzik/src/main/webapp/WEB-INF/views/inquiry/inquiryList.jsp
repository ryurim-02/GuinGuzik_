<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<%
    request.setAttribute("activeMenu", "inquiry");
    // 알림 개수 테스트용
    request.setAttribute("notification_count", 5);
%>

<!doctype html>
<html lang="ko">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <title>1:1 문의 - 잡아따</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/DW.css">
	<link rel="stylesheet" href="${pageContext.request.contextPath}/css/footer.css">
    <link rel="stylesheet"
          href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined" />
</head>

<body>

    <jsp:include page="/WEB-INF/views/common/header.jsp"/>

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
        <c:if test="${sessionScope.user_auth != 9}">
			<a href="${pageContext.request.contextPath}/inquiry/inquiryWrite.do" class="btn btn-primary">문의 작성</a>
		</c:if>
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
    
	  <c:choose>
		  <c:when test="${sessionScope.user_auth == 9}">
			  <h3 id="inquiry-list" style="margin-bottom: 16px">📝 전체 문의 내역</h3>
		  </c:when>
	
		  <c:otherwise>
			  <h3 id="inquiry-list" style="margin-bottom: 16px">📝 내 문의 내역</h3>
		  </c:otherwise>
	  </c:choose>

      <div class="table-container inquiry-list-box">
  		<table class="inquiry-list-table">	
          <thead>
            <tr>
              <th>번호</th>
              <th>제목</th>
              <th>작성일</th>
              <th>상태</th>
            </tr>
          </thead>

          <tbody>

			  <c:if test="${empty list}">
			    <tr>
			      <td colspan="4" style="text-align:center;">
			        등록된 문의 내역이 없습니다.
			      </td>
			    </tr>
			  </c:if>
			
			  
			  <c:forEach var="inquiry" items="${list}">

					<c:choose>
				
						<%-- 관리자면 답변 페이지 이동 --%>
						<c:when test="${sessionScope.user_auth == 9}">
							<tr style="cursor:pointer"
								onclick="location.href='${pageContext.request.contextPath}/inquiry/inquiryAnswerForm.do?inq_no=${inquiry.inq_no}'">
						</c:when>
				
						<%-- 일반회원 + 답변대기면 수정 페이지 이동 --%>
						<c:when test="${inquiry.inq_status == 'PENDING'}">
							<tr style="cursor:pointer"
								onclick="location.href='${pageContext.request.contextPath}/inquiry/inquiryUpdateForm.do?inq_no=${inquiry.inq_no}'">
						</c:when>
				
						<%-- 답변완료면 상세 조회 페이지 이동 --%>
						<c:otherwise>
							<tr style="cursor:pointer"
								onclick="location.href='${pageContext.request.contextPath}/inquiry/inquiryDetail.do?inq_no=${inquiry.inq_no}'">
						</c:otherwise>
				
					</c:choose>
			      <td>${inquiry.inq_no}</td>
			
			      <td>${inquiry.inq_title}</td>
			
			      <td>
			        <fmt:formatDate value="${inquiry.inq_created_at}" pattern="yyyy.MM.dd"/>
			      </td>
			
			      <td>
			        <c:choose>
			
			          <c:when test="${inquiry.inq_status == 'PENDING'}">
			            <span style="color:#f59e0b; font-weight:600;">
			              답변대기
			            </span>
			          </c:when>
			
			          <c:when test="${inquiry.inq_status == 'COMPLETE'}">
			            <span style="color:#22c55e; font-weight:600;">
			              답변완료
			            </span>
			          </c:when>
			
			          <c:otherwise>
			            ${inquiry.inq_status}
			          </c:otherwise>
			
			        </c:choose>
			      </td>
			
			    </tr>
			  </c:forEach>
			
			</tbody>          

        </table>
      </div>

	  <div class="pagination">

			<c:choose>
				<c:when test="${pageNum > 1}">
					<a href="${pageContext.request.contextPath}/inquiry/inquiryList.do?pageNum=${pageNum - 1}">&lt;</a>
				</c:when>
				<c:otherwise>
					<span class="disabled">&lt;</span>
				</c:otherwise>
			</c:choose>
		
			<c:forEach var="i" begin="1" end="${pageCount}">
				<c:choose>
					<c:when test="${i == pageNum}">
						<span class="active">${i}</span>
					</c:when>
					<c:otherwise>
						<a href="${pageContext.request.contextPath}/inquiry/inquiryList.do?pageNum=${i}">${i}</a>
					</c:otherwise>
				</c:choose>
			</c:forEach>
		
			<c:choose>
				<c:when test="${pageNum < pageCount}">
					<a href="${pageContext.request.contextPath}/inquiry/inquiryList.do?pageNum=${pageNum + 1}">&gt;</a>
				</c:when>
				<c:otherwise>
					<span class="disabled">&gt;</span>
				</c:otherwise>
			</c:choose>
		
		</div>

    </div>

    <jsp:include page="/WEB-INF/views/common/footer.jsp"/>
<script>
  document.querySelectorAll(".pagination a").forEach(function(link) {
    link.addEventListener("click", function() {
      sessionStorage.setItem("scrollY", window.scrollY);
    });
  });

  window.addEventListener("load", function() {
    const scrollY = sessionStorage.getItem("scrollY");
    if (scrollY !== null) {
      window.scrollTo(0, parseInt(scrollY));
      sessionStorage.removeItem("scrollY");
    }
  });
</script>
</body>
</html>