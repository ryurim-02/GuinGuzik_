<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt"%>

<c:set var="activeMenu" value="inquiry" scope="request" />

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>관리자 문의 상세</title>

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
	min-height: 560px;
}

.inquiry-title-box {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 16px;
}

.inquiry-title-box h3 {
	margin: 0;
	font-size: 22px;
	font-weight: 700;
	color: #111827;
}

.inquiry-title-box span {
	color: #64748b;
	font-size: 14px;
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
	min-height: 82px;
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

.meta-sub {
	display: block;
	margin-top: 5px;
	font-size: 12px;
	color: #94a3b8;
	font-weight: 600;
}

.status-badge {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	min-width: 72px;
	height: 28px;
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

.inquiry-content {
	min-height: 95px;
	line-height: 1.8;
	white-space: pre-line;
	color: #222;
	border-bottom: 1px solid #e5e7eb;
	padding: 8px 0 20px;
	margin-bottom: 20px;
	box-sizing: border-box;
}

.answer-box {
	background: #f9fbff;
	border-radius: 12px;
	padding: 22px 24px;
	line-height: 1.8;
	min-height: 170px;
	box-sizing: border-box;
	display: flex;
	flex-direction: column;
	justify-content: flex-start;
}

.answer-box h4 {
	margin: 0 0 18px;
	color: #111827;
	font-size: 16px;
	font-weight: 800;
}

.admin-btn-box {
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

.admin-btn.edit {
	background: #eef2ff;
	color: #3b5bdb;
}

.admin-btn.list {
	background: #f1f5f9;
	color: #475569;
}

.answer-content {
	white-space: pre-line;
	color: #222;
	line-height: 1.8;
	margin: 0;
	padding: 0;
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
						<i class="bi bi-chat-dots-fill"></i> 문의 상세
					</h2>

					<div class="admin-inquiry-card">

						<div class="inquiry-title-box">
							<h3>${inquiry.inq_title}</h3>
							<%-- <span>번호 ${inquiry.inq_no}</span> --%>
						</div>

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

						<div class="answer-box">
							<h4>관리자 답변</h4>

							<div class="answer-content">
								<c:choose>
									<c:when test="${empty inquiry.ans_content}">아직 등록된 답변이 없습니다.</c:when>
									<c:otherwise>${inquiry.ans_content}</c:otherwise>
								</c:choose>
							</div>
						</div>

						<div class="admin-btn-box">
							<input type="button" value="답변 수정" class="admin-btn edit"
								onclick="location.href='${pageContext.request.contextPath}/admin/adminInquiryAnswerForm.do?inq_no=${inquiry.inq_no}&pageNum=${pageNum}&scrollY=${scrollY}'">

							<input type="button" value="목록" class="admin-btn list"
								onclick="location.href='${pageContext.request.contextPath}/admin/adminInquiryManage.do?pageNum=${pageNum}&scrollY=${scrollY}'">
						</div>

					</div>
				</section>

			</div>
		</main>

		<jsp:include page="/WEB-INF/views/common/footer.jsp" />

	</div>
</body>
</html>