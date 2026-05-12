<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
	request.setAttribute("activeMenu", "inquiry");
%>

<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>문의 상세 - 잡아따</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/DW.css">
</head>

<body>

<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="main-content">

	<div class="inquiry-write-container">

		<h2 class="inquiry-write-title">
			📄 문의 상세
		</h2>

		<div class="inquiry-form-group">
			<label>문의 제목</label>

			<input type="text"
				   value="${inquiry.inq_title}"
				   readonly>
		</div>

		<div class="inquiry-form-group">
			<label>문의 내용</label>

			<textarea readonly>${inquiry.inq_content}</textarea>
		</div>

		<div class="inquiry-form-group">
			<label>답변 내용</label>

			<textarea readonly>${inquiry.ans_content}</textarea>
		</div>

		<div class="inquiry-write-actions">

			<a href="${pageContext.request.contextPath}/inquiry/inquiryList.do"
			   class="btn btn-primary">
				목록
			</a>

		</div>

	</div>

</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>

</body>
</html>