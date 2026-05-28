<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>공지 수정</title>

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/header.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/footer.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/adminNotice.css">
</head>

<body>
	<div class="page-wrapper">

		<jsp:include page="/WEB-INF/views/common/header.jsp" />

		<main class="admin-notice-page">
			<section class="notice-form-container">

				<div class="detail-top">
					<h2>공지사항 수정</h2>
				</div>

				<form action="${pageContext.request.contextPath}/admin/noticeUpdate.do"
	method="post" class="notice-form notice-normal-card">

					<input type="hidden" name="nt_no" value="${notice.nt_no}">

					<div class="form-row">
						<label for="nt_title">제목</label>
						<input type="text" id="nt_title" name="nt_title"
							value="${notice.nt_title}" required>
					</div>

					<div class="form-row">
						<label for="nt_content">내용</label>
						<textarea id="nt_content" name="nt_content" required>${notice.nt_content}</textarea>
					</div>

					<div class="form-btn-box">
						<input type="submit" value="수정 완료" class="form-btn submit notice-normal-btn">

						<input type="button" value="상세" class="form-btn cancel notice-normal-btn"
							onclick="location.href='${pageContext.request.contextPath}/admin/noticeDetail.do?nt_no=${notice.nt_no}'">

						<input type="button" value="목록" class="form-btn list notice-normal-btn"
							onclick="location.href='${pageContext.request.contextPath}/admin/noticeManage.do'">
					</div>
				</form>

			</section>
		</main>

		<jsp:include page="/WEB-INF/views/common/footer.jsp" />

	</div>
</body>
</html>