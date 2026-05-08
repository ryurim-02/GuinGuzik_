<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>	
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>공지사항</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/notice.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/footer.css" type="text/css">
</head>
<body>

	<div class="page-main">

		<jsp:include page="/WEB-INF/views/common/header.jsp"/>

		<main class="content">

			<h2 class="page-title">📢 공지사항</h2>

			<form class="notice-search-box"
				action="${pageContext.request.contextPath}/notice/noticeList.do"
				method="get">
				<select name="keyfield">
					<option value="title">제목</option>
					<option value="content">내용</option>
				</select>
				<input type="text" name="keyword" placeholder="검색어를 입력하세요">
				<button type="submit">검색</button>
			</form>

			<table class="notice-table">
				<thead>
					<tr>
						<th>번호</th>
						<th>제목</th>
						<th>작성일</th>
						<th>조회수</th>
					</tr>
				</thead>
				<tbody>
					<c:if test="${empty noticeList}">
						<tr>
							<td colspan="4">등록된 공지사항이 없습니다.</td>
						</tr>
					</c:if>

					<c:forEach var="notice" items="${noticeList}">
						<tr>
							<td>${notice.nt_no}</td>
							<td class="title">
								<a href="${pageContext.request.contextPath}/notice/noticeDetail.do?nt_no=${notice.nt_no}">
									${notice.nt_title}
								</a>
							</td>
							<td>${notice.nt_created_at}</td>
							<td>-</td>
						</tr>
					</c:forEach>
				</tbody>
			</table>

			<div class="pagination">
				<button type="button">&lt;</button>
				<button type="button" class="active-page">1</button>
				<button type="button">&gt;</button>
			</div>

		</main>

		<jsp:include page="/WEB-INF/views/common/footer.jsp"/>

	</div>

</body>
</html>