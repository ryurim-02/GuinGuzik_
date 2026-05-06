<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<div>
		<form action="companyLogin.do" id="loginForm" method="post">
		<ul>
			<li>
				<label for="company_id">아이디</label>
				<input type="text" id="company_id" name="company_id">
			</li>
			<li>
				<label for="company_passwd">비밀번호</label>
				<input type="password" id="company_passwd" name="company_passwd">
			</li>
		</ul>
		<div>
			<input type="submit" value="로그인">
			<input type="submit" value="돌아가기" onclick="location.href='${pageContext.request.contextPath}/main/main.do'">
		</div>
		</form>
	</div>
</body>
</html>