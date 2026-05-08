<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>공지 작성</title>
</head>
<body>

	<h2>공지 작성 페이지</h2>

	<form action="${pageContext.request.contextPath}/admin/noticeWrite.do" method="post">
		제목<br>
		<input type="text" name="nt_title"><br><br>

		내용<br>
		<textarea name="nt_content" rows="10" cols="50"></textarea><br><br>

		<input type="submit" value="등록">
	</form>

	<a href="${pageContext.request.contextPath}/admin/noticeManage.do">목록</a>

</body>
</html>