<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<%
	request.setAttribute("activeMenu", "");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>기업회원 로그인 - 잡아따</title>

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/DW.css">

<style>
.login-error-message {
	background: #fde8e8;
	color: #dc2626;
	font-weight: 700;
	font-size: 14px;
	padding: 13px 14px;
	border-radius: 6px;
	margin-bottom: 18px;
	text-align: center;
	line-height: 1.4;
}
</style>
</head>

<body>

	<jsp:include page="/WEB-INF/views/common/header.jsp" />

	<div class="login-page">

		<div class="login-container">

			<h2 class="login-title">로그인</h2>

			<div class="login-tab">

				<a href="${pageContext.request.contextPath}/member/loginForm.do"
					class="tab-link">
					개인회원
				</a>

				<a href="${pageContext.request.contextPath}/company/companyLoginForm.do"
					class="tab-link active">
					기업회원
				</a>

			</div>

			<c:if test="${!empty login_error_msg}">
				<div class="login-error-message">
					${login_error_msg}
				</div>
			</c:if>

			<form action="companyLogin.do" method="post">

				<div class="login-form-group">
					<label for="company_id">아이디</label>
					<input type="text"
						id="company_id"
						name="company_id"
						placeholder="아이디를 입력하세요.">
				</div>

				<div class="login-form-group">
					<label for="company_passwd">비밀번호</label>
					<input type="password"
						id="company_passwd"
						name="company_passwd"
						placeholder="비밀번호를 입력하세요.">
				</div>

				<div class="login-check-wrap">

					<label class="check-label">
						<input type="checkbox" name="login_keep">
						로그인 유지
					</label>

					<label class="check-label">
						<input type="checkbox" name="id_save">
						아이디 저장
					</label>

				</div>

				<input type="submit" class="login-submit-btn" value="로그인">

			</form>

			<div class="login-bottom-menu">

				<a href="${pageContext.request.contextPath}/member/findAccountForm.do">
					아이디 / 비밀번호 찾기
				</a>

				<a href="${pageContext.request.contextPath}/company/companyRegisterForm.do">
					회원가입
				</a>

			</div>

		</div>

	</div>

	<jsp:include page="/WEB-INF/views/common/footer.jsp" />

</body>
</html>