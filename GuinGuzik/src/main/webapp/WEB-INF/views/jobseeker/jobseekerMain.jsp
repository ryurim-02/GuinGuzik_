<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>구직자 메인</title>
</head>
<body>

	<h2>구직자 메인 페이지</h2>

	<a href="${pageContext.request.contextPath}/job/jobList.do">채용공고</a>
	<a href="${pageContext.request.contextPath}/jobseeker/resumeList.do">이력서 관리</a>
	<a href="${pageContext.request.contextPath}/jobseeker/applicationList.do">지원내역</a>
	<a href="${pageContext.request.contextPath}/jobseeker/bookmarkList.do">북마크</a>
	<a href="${pageContext.request.contextPath}/notice/noticeList.do">공지사항</a>
	<a href="${pageContext.request.contextPath}/inquiry/inquiryList.do">1:1문의</a>
	<a href="${pageContext.request.contextPath}/member/loginForm.do">로그아웃</a>

</body>
</html>