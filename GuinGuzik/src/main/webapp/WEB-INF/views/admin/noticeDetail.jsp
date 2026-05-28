<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>공지 상세</title>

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
			<section class="notice-detail-container">

				<div class="detail-top">
					<h2>공지사항 상세</h2>
				</div>

				<div class="detail-card notice-normal-card">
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
						<input type="button" value="수정" class="small-btn edit notice-normal-btn"
							onclick="location.href='${pageContext.request.contextPath}/admin/noticeUpdateForm.do?nt_no=${notice.nt_no}'">

						<input type="button" value="삭제" class="small-btn delete notice-normal-btn"
							onclick="deleteNotice(${notice.nt_no})">

						<input type="button" value="목록" class="small-btn list notice-normal-btn"
							onclick="location.href='${pageContext.request.contextPath}/admin/noticeManage.do'">
					</div>
				</div>

			</section>
		</main>

		<jsp:include page="/WEB-INF/views/common/footer.jsp" />

	</div>

	<script>
	function deleteNotice(nt_no) {
		if (confirm('정말 이 공지사항을 삭제하시겠습니까?')) {
			location.href = '${pageContext.request.contextPath}/admin/noticeDelete.do?nt_no=' + nt_no;
		}
	}
	</script>

</body>
</html>