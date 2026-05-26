<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>관리자 공지사항 관리</title>

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/header.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/footer.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/adminNotice.css?v=18">
</head>

<script>
function deleteNotice(nt_no) {
	if (confirm('정말 이 공지사항을 삭제하시겠습니까?')) {
		location.href = '${pageContext.request.contextPath}/admin/noticeDelete.do?nt_no=' + nt_no;
	}
}
</script>

<body>
	<div class="page-wrapper">
		<jsp:include page="/WEB-INF/views/common/header.jsp" />

		<main class="admin-notice-page">
			<section class="admin-notice-container">
				<div class="page-top">
					<div>
						<h2>공지사항 관리</h2>
					</div>

					<input type="button" value="공지 작성" class="write-btn"
						onclick="location.href='${pageContext.request.contextPath}/admin/noticeWriteForm.do'">
				</div>

				<form action="${pageContext.request.contextPath}/admin/noticeManage.do"
					method="get" class="search-box">
					<select name="keyfield">
						<option value="1" ${keyfield == '1' ? 'selected' : ''}>제목</option>
						<option value="2" ${keyfield == '2' ? 'selected' : ''}>내용</option>
					</select>

					<input type="search" name="keyword" value="${keyword}"
						placeholder="검색어를 입력하세요">

					<input type="submit" value="검색">
				</form>

				<table class="notice-table">
					<thead>
						<tr>
							<th>번호</th>
							<th>제목</th>
							<th>작성일</th>
							<th>관리</th>
						</tr>
					</thead>

					<tbody>
						<c:forEach var="notice" items="${list}">
							<tr>
								<td>${notice.nt_no}</td>

								<td class="title">
									<a href="${pageContext.request.contextPath}/admin/noticeDetail.do?nt_no=${notice.nt_no}">
										${notice.nt_title}
									</a>
								</td>

								<td>${notice.nt_created_at}</td>

								<td>
									<input type="button" value="수정" class="small-btn edit"
										onclick="location.href='${pageContext.request.contextPath}/admin/noticeUpdateForm.do?nt_no=${notice.nt_no}'">

									<input type="button" value="삭제" class="small-btn delete"
										onclick="deleteNotice(${notice.nt_no})">
								</td>
							</tr>
						</c:forEach>

						<c:if test="${empty list}">
							<tr>
								<td colspan="4" class="empty">등록된 공지사항이 없습니다.</td>
							</tr>
						</c:if>
					</tbody>
				</table>
			</section>
		</main>

		<jsp:include page="/WEB-INF/views/common/footer.jsp" />
	</div>
</body>
</html>