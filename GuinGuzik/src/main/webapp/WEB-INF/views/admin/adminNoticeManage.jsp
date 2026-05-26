<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<c:set var="activeMenu" value="notice" scope="request" />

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
	href="${pageContext.request.contextPath}/css/adminsidebar.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/adminNotice.css">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">

<script>
function deleteNotice(nt_no) {
	if (confirm('정말 이 공지사항을 삭제하시겠습니까?')) {
		location.href = '${pageContext.request.contextPath}/admin/adminNoticeDelete.do?nt_no=' + nt_no;
	}
}
</script>
</head>

<body>
	<div class="page-wrapper">
		<jsp:include page="/WEB-INF/views/common/header.jsp" />

		<main class="admin-main-page">
			<div class="admin-layout">

				<jsp:include page="/WEB-INF/views/admin/adminSidebar.jsp" />

				<section class="admin-content admin-notice-container admin-notice-admin">
					<div class="page-top">
						<div>
							<h2>
								<i class="bi bi-megaphone-fill"></i> 공지사항 관리
							</h2>
						</div>

						<input type="button" value="공지 작성" class="write-btn"
							onclick="location.href='${pageContext.request.contextPath}/admin/adminNoticeWriteForm.do'">
					</div>

					<form action="${pageContext.request.contextPath}/admin/adminNoticeManage.do"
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
										<a href="${pageContext.request.contextPath}/admin/adminNoticeDetail.do?nt_no=${notice.nt_no}">
											${notice.nt_title}
										</a>
									</td>

									<td>${notice.nt_created_at}</td>

									<td>
										<input type="button" value="수정" class="small-btn edit"
											onclick="location.href='${pageContext.request.contextPath}/admin/adminNoticeUpdateForm.do?nt_no=${notice.nt_no}'">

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

			</div>
		</main>

		<jsp:include page="/WEB-INF/views/common/footer.jsp" />
	</div>
</body>
</html>