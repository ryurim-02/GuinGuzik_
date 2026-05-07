<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>로그인</title>
</head>
<body>

	<h2>로그인 페이지</h2>

	<a href="${pageContext.request.contextPath}/job/jobList.do">채용공고</a>
	<a href="${pageContext.request.contextPath}/notice/noticeList.do">공지사항</a>
	<a href="${pageContext.request.contextPath}/inquiry/inquiryList.do">1:1문의</a>
	<a href="${pageContext.request.contextPath}/member/joinForm.do">회원가입</a>
	<a href="${pageContext.request.contextPath}/member/findAccountForm.do">아이디/비밀번호 찾기</a>

	<hr>

	<form action="${pageContext.request.contextPath}/member/login.do" method="post">
		<input type="hidden" name="member_type" id="member_type" value="jobseeker">

		<button type="button" onclick="document.getElementById('member_type').value='jobseeker'">
			개인회원 선택
		</button>

		<button type="button" onclick="document.getElementById('member_type').value='company'">
			기업회원 선택
		</button>

		<br><br>

		<input type="submit" value="로그인">
	</form>

</body>
</html>