<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    request.setAttribute("activeMenu", "inquiry");
%>

<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>문의글 작성 - 잡아따</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/DW.css">
</head>

<body>

<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="main-content">

    <div class="inquiry-write-container">
<!--  
<a href="${pageContext.request.contextPath}/inquiryWrite.jsp"
   class="btn btn-primary">
    문의 작성
</a>       

DB연결 전이라 form action="#"으로 둔 상태. 나중에 컨트롤러 만들면 action만 .do경로로 바꾸면 된다.
-->
        <h2 class="inquiry-write-title">
            💬 문의글 작성
        </h2>

        <form action="${pageContext.request.contextPath}/inquiry/inquiryWrite.do" method="post" id="inquiryWriteForm">

            <div class="inquiry-form-group">
                <label for="title">
                    제목 <span class="required">*</span>
                </label>

                <input type="text"
                       id="inq_title"
                       name="inq_title"
                       placeholder="문의 제목을 입력하세요.">
            </div>

            <div class="inquiry-form-group">
                <label for="content">
                    내용 <span class="required">*</span>
                </label>

                <textarea id="inq_content"
                          name="inq_content"
                          placeholder="문의 내용을 작성해주세요."></textarea>
            </div>

            <div class="inquiry-write-actions">
                <button type="submit" class="btn btn-primary inquiry-submit-btn">
                    등록
                </button>

                <a href="${pageContext.request.contextPath}/inquiry/inquiryList.do"
                   class="btn btn-outline inquiry-cancel-btn">
                    취소
                </a>
            </div>

        </form>

    </div>

</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>

</body>
</html>