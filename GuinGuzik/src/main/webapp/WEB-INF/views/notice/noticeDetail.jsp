<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>공지사항 상세</title>
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/notice.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/footer.css" type="text/css">
</head>
<body>

	<div class="page-main">

		<jsp:include page="/WEB-INF/views/common/header.jsp" />

		<main class="content">

			<h2 class="page-title">📢 공지사항 상세</h2>

			<c:if test="${empty notice}">
				<p>존재하지 않는 공지사항입니다.</p>
			</c:if>

			<c:if test="${!empty notice}">
				<table class="notice-detail-table">
					<tr>
						<th>제목</th>
						<td>${notice.nt_title}</td>
					</tr>
					<tr>
						<th>작성일</th>
						<td>${notice.nt_created_at}</td>
					</tr>
					<tr>
						<th>내용</th>
						<td class="notice-content">${notice.nt_content}</td>
					</tr>
				</table>
			</c:if>

			<div class="btn-area">
				<a href="${pageContext.request.contextPath}/notice/noticeList.do"
					class="list-btn">목록</a>
			</div>

		</main>

		<jsp:include page="/WEB-INF/views/common/footer.jsp"/>

	</div>

</body>
</html>