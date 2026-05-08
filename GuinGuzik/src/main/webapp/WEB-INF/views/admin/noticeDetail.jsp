<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>공지 상세</title>
</head>
<body>

	<h2>공지사항 상세 페이지</h2>

	<p>번호 : ${notice.nt_no}</p>
	<p>제목 : ${notice.nt_title}</p>
	<p>작성일 : ${notice.nt_created_at}</p>

	<hr>

	<p>${notice.nt_content}</p>

	<hr>

	<a href="${pageContext.request.contextPath}/admin/noticeUpdateForm.do?nt_no=${notice.nt_no}">
		수정
	</a>

	<a href="${pageContext.request.contextPath}/admin/noticeDelete.do?nt_no=${notice.nt_no}">
		삭제
	</a>

	<a href="${pageContext.request.contextPath}/admin/noticeManage.do">
		목록
	</a>

</body>
</html>