<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>공지 수정</title>
</head>
<body>

	<h2>공지 수정 페이지</h2>

	<form action="${pageContext.request.contextPath}/admin/noticeUpdate.do" method="post">
		<input type="hidden" name="nt_no" value="${notice.nt_no}">

		제목<br>
		<input type="text" name="nt_title" value="${notice.nt_title}"><br><br>

		내용<br>
		<textarea name="nt_content" rows="10" cols="50">${notice.nt_content}</textarea><br><br>

		<input type="submit" value="수정">
	</form>

	<a href="${pageContext.request.contextPath}/admin/noticeDetail.do?nt_no=${notice.nt_no}">
		상세
	</a>

</body>
</html>