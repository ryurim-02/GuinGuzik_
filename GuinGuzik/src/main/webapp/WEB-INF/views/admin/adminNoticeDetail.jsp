<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<c:set var="activeMenu" value="notice" scope="request" />

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>관리자 공지사항 상세</title>

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/header.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/footer.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/adminsidebar.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/adminNotice.css?v=10">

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

			<section class="admin-content admin-notice-detail-admin">

				<div class="detail-top">
					<h2>
						<i class="bi bi-megaphone-fill"></i> 공지사항 상세
					</h2>
				</div>

				<div class="detail-card">
					<div class="detail-title-box">
						<h3>${notice.nt_title}</h3>
						<span>번호 ${notice.nt_no}</span>
					</div>

					<div class="detail-info">
						<span>작성일</span>
						<strong>${notice.nt_created_at}</strong>
					</div>

					<div class="detail-content">
						${notice.nt_content}
					</div>

					<div class="detail-btn-box">
						<input type="button" value="수정" class="small-btn edit"
							onclick="location.href='${pageContext.request.contextPath}/admin/adminNoticeUpdateForm.do?nt_no=${notice.nt_no}'">

						<input type="button" value="삭제" class="small-btn delete"
							onclick="deleteNotice(${notice.nt_no})">

						<input type="button" value="목록" class="small-btn list"
							onclick="location.href='${pageContext.request.contextPath}/admin/adminNoticeManage.do'">
					</div>
				</div>

			</section>

		</div>
	</main>

	<jsp:include page="/WEB-INF/views/common/footer.jsp" />

</div>

</body>
</html>