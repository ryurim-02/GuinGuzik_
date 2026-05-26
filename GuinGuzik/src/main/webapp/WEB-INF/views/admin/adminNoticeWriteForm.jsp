<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<c:set var="activeMenu" value="notice" scope="request" />

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>관리자 공지사항 작성</title>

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
</head>
<body>

<div class="page-wrapper">

	<jsp:include page="/WEB-INF/views/common/header.jsp" />

	<main class="admin-main-page">
		<div class="admin-layout">

			<jsp:include page="/WEB-INF/views/admin/adminSidebar.jsp" />

			<section class="admin-content admin-notice-form-admin">

				<div class="detail-top">
					<h2>
						<i class="bi bi-megaphone-fill"></i> 공지사항 작성
					</h2>
				</div>

				<form action="${pageContext.request.contextPath}/admin/adminNoticeWrite.do"
					method="post" class="notice-form">

					<div class="form-row">
						<label for="nt_title">제목</label>
						<input type="text" id="nt_title" name="nt_title"
							placeholder="공지 제목을 입력하세요" required>
					</div>

					<div class="form-row">
						<label for="nt_content">내용</label>
						<textarea id="nt_content" name="nt_content"
							placeholder="공지 내용을 입력하세요" required></textarea>
					</div>

					<div class="form-btn-box">
						<input type="submit" value="등록" class="form-btn submit">
						<input type="reset" value="초기화" class="form-btn cancel">

						<input type="button" value="목록" class="form-btn list"
							onclick="location.href='${pageContext.request.contextPath}/admin/adminNoticeManage.do'">
					</div>
				</form>

			</section>

		</div>
	</main>

	<jsp:include page="/WEB-INF/views/common/footer.jsp" />

</div>

</body>
</html>