<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>공지사항 관리</title>
</head>
<body>

	<h2>관리자 공지사항 관리 페이지</h2>

	<a href="${pageContext.request.contextPath}/admin/noticeWriteForm.do">공지 작성</a>
	<a href="${pageContext.request.contextPath}/admin/adminMain.do">관리자 메인</a>

	<hr>
	
	<form action="${pageContext.request.contextPath}/admin/noticeManage.do" method="get">
	<select name="keyfield">
		<option value="title">제목</option>
		<option value="content">내용</option>
	</select>

	<input type="text" name="keyword">

	<input type="submit" value="검색">
</form>

	<c:if test="${empty list}">
		<p>등록된 공지사항이 없습니다.</p>
	</c:if>

	<c:if test="${!empty list}">
		<table border="1">
			<tr>
				<th>번호</th>
				<th>제목</th>
				<th>작성일</th>
				<th>관리</th>
			</tr>

			<c:forEach var="notice" items="${list}">
				<tr>
					<td>${notice.nt_no}</td>
					<td>
						<a href="${pageContext.request.contextPath}/admin/noticeDetail.do?nt_no=${notice.nt_no}">
							${notice.nt_title}
						</a>
					</td>
					<td>${notice.nt_created_at}</td>
					<td>
						<a href="${pageContext.request.contextPath}/admin/noticeUpdateForm.do?nt_no=${notice.nt_no}">
							수정
						</a>
						<a href="${pageContext.request.contextPath}/admin/noticeDelete.do?nt_no=${notice.nt_no}">
							삭제
						</a>
					</td>
				</tr>
			</c:forEach>
		</table>
	</c:if>

</body>
</html>