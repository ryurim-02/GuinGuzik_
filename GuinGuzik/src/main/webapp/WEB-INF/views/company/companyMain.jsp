<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>기업 메인</title>
</head>
<body>

	<h2>기업 메인 페이지</h2>

	<a href="${pageContext.request.contextPath}/company/jobPostForm.do">공고 등록</a>
	<a href="${pageContext.request.contextPath}/company/jobPostList.do">공고 관리</a>
	<a href="${pageContext.request.contextPath}/company/applicantList.do">지원자 관리</a>
	<a href="${pageContext.request.contextPath}/notice/noticeList.do">공지사항</a>
	<a href="${pageContext.request.contextPath}/member/loginForm.do">로그아웃</a>

</body>
</html>