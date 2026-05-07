<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>관리자 메인</title>
</head>
<body>

	<h2>관리자 메인 페이지</h2>

	<a href="${pageContext.request.contextPath}/admin/memberManage.do">회원 관리</a>
	<a href="${pageContext.request.contextPath}/admin/companyManage.do">기업 관리</a>
	<a href="${pageContext.request.contextPath}/admin/jobManage.do">공고 관리</a>
	<a href="${pageContext.request.contextPath}/admin/noticeManage.do">공지 관리</a>
	<a href="${pageContext.request.contextPath}/admin/inquiryManage.do">문의 관리</a>
	<a href="${pageContext.request.contextPath}/member/loginForm.do">로그아웃</a>

</body>
</html>