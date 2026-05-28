<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<c:set var="activeMenu" value="inquiry" scope="request" />

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>관리자 문의 답변</title>

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/header.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/footer.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/adminsidebar.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/adminMain.css">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">

<style>
.admin-inquiry-card {
	background: #fff;
	border-radius: 14px;
	padding: 32px 36px;
	box-shadow: 0 6px 18px rgba(0, 0, 0, 0.06);
	box-sizing: border-box;
	min-height: 500px;
}

.inquiry-view-box {
	border-bottom: 1px solid #e5e7eb;
	padding-bottom: 24px;
	margin-bottom: 24px;
}

.inquiry-view-box h3 {
	margin: 0 0 14px;
	font-size: 22px;
	color: #111827;
}

.inquiry-meta {
	background: #f8fafc;
	border-radius: 10px;
	padding: 14px 18px;
	margin-bottom: 20px;
	color: #475569;
	font-size: 14px;
}

.inquiry-content {
	min-height: 70px;
	line-height: 1.8;
	white-space: pre-line;
	color: #222;
}

.answer-form label {
	display: block;
	margin-bottom: 8px;
	font-weight: 700;
	color: #111827;
}

.answer-form textarea {
	width: 100%;
	height: 126px;
	border: 1px solid #d1d5db;
	border-radius: 10px;
	padding: 14px;
	font-size: 15px;
	line-height: 1.7;
	font-family: inherit;
	box-sizing: border-box;
	resize: vertical;
}

.answer-btn-box {
	display: flex;
	justify-content: flex-end;
	gap: 8px;
	margin-top: 24px;
}

.admin-btn {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	min-width: 72px;
	height: 36px;
	padding: 0 14px;
	border: none;
	border-radius: 8px;
	font-size: 13px;
	font-weight: 700;
	cursor: pointer;
	box-sizing: border-box;
}

.admin-btn.submit {
	background: #2563eb;
	color: #fff;
}

.admin-btn.list {
	background: #f1f5f9;
	color: #475569;
}

.inquiry-meta-card {
	display: grid;
	grid-template-columns: repeat(3, 1fr);
	gap: 12px;
	margin: 16px 0 22px;
}

.meta-item {
	background: #f8fafc;
	border: 1px solid #e5e7eb;
	border-radius: 12px;
	padding: 14px 16px;
	box-sizing: border-box;
}

.meta-label {
	display: block;
	margin-bottom: 6px;
	font-size: 12px;
	font-weight: 700;
	color: #64748b;
}

.meta-item strong {
	font-size: 15px;
	font-weight: 800;
	color: #111827;
}

.status-badge {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	min-width: 72px;
	height: 26px;
	padding: 0 12px;
	border-radius: 999px;
	font-size: 12px;
	font-weight: 800;
	box-sizing: border-box;
}

.status-badge.pending {
	background: #fff7ed;
	color: #f97316;
}

.status-badge.complete {
	background: #ecfdf5;
	color: #16a34a;
}

.meta-sub {
	display: block;
	margin-top: 5px;
	font-size: 12px;
	color: #94a3b8;
	font-weight: 600;
}
</style>
</head>

<body>
	<div class="page-wrapper">

		<jsp:include page="/WEB-INF/views/common/header.jsp" />

		<main class="admin-main-page">
			<div class="admin-layout">

				<jsp:include page="/WEB-INF/views/admin/adminSidebar.jsp" />

				<section class="admin-content">
					<h2>
						<i class="bi bi-chat-dots-fill"></i> 문의 답변
					</h2>

					<div class="admin-inquiry-card">

						<div class="inquiry-view-box">
							<h3>${inquiry.inq_title}</h3>

							<div class="inquiry-meta-card">
								<div class="meta-item">
									<span class="meta-label">문의번호</span> <strong>${inquiry.inq_no}</strong>
								</div>

								<div class="meta-item">
									<span class="meta-label">작성자</span> <strong>${inquiry.user_name}</strong>
									<span class="meta-sub">회원번호 ${inquiry.user_num}</span>
								</div>

								<div class="meta-item">
									<span class="meta-label">상태</span>

									<c:choose>
										<c:when test="${inquiry.inq_status == 'PENDING'}">
											<span class="status-badge pending">답변대기</span>
										</c:when>

										<c:when test="${inquiry.inq_status == 'COMPLETE'}">
											<span class="status-badge complete">답변완료</span>
										</c:when>

										<c:otherwise>
											<span class="status-badge">${inquiry.inq_status}</span>
										</c:otherwise>
									</c:choose>
								</div>
							</div>

							<div class="inquiry-content">${inquiry.inq_content}</div>
						</div>

						<form
							action="${pageContext.request.contextPath}/admin/adminInquiryAnswer.do"
							method="post" class="answer-form">

							<input type="hidden" name="inq_no" value="${inquiry.inq_no}">
							<input type="hidden" name="pageNum" value="${pageNum}"> <input
								type="hidden" name="scrollY" value="${scrollY}"> <label
								for="ans_content">답변 내용</label>
							<textarea id="ans_content" name="ans_content" required>${inquiry.ans_content}</textarea>

							<div class="answer-btn-box">
								<input type="submit" value="답변 저장" class="admin-btn submit">
								<input type="button" value="목록" class="admin-btn list"
									onclick="location.href='${pageContext.request.contextPath}/admin/adminInquiryManage.do?pageNum=${pageNum}&scrollY=${scrollY}'">
							</div>
						</form>

					</div>
				</section>

			</div>
		</main>

		<jsp:include page="/WEB-INF/views/common/footer.jsp" />

	</div>
</body>
</html>