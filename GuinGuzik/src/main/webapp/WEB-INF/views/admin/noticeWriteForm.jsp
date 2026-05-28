<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>공지 작성</title>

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
					<h2>공지사항 작성</h2>
				</div>

				<form action="${pageContext.request.contextPath}/admin/noticeWrite.do"
	method="post" class="notice-form notice-normal-card">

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
						<input type="submit" value="등록" class="form-btn submit notice-normal-btn">
						<input type="reset" value="초기화" class="form-btn cancel notice-normal-btn">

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