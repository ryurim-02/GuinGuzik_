<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>잡아따 - 문의 상세</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/MY.css">
</head>
<body>
	<jsp:include page="/WEB-INF/views/common/header.jsp" />

	<div class="page-wrap">
		<c:set var="menu" value="chat" scope="request" />
		<jsp:include page="/WEB-INF/views/company/companySidebar.jsp" />

		<div class="content-area">

			<div class="myjob-header">
				<div class="myjob-title">
					<i class="bi bi-chat-text"></i> 문의 상세
				</div>
				<span class="apply-badge apply-badge-passed"> <i
					class="bi bi-check-circle"></i> 답변완료
				</span>
			</div>

			<!-- 문의 내용 -->
			<div class="info-card mb-3">
				<div class="info-title">
					<i class="bi bi-question-circle"></i> 문의 내용
				</div>

				<div class="row g-3">
					<div class="col-12">
						<label class="form-label fw-bold text-secondary"
							style="font-size: 12px;">제목</label>
						<div class="resume-field-value resume-main-title">${inquiry.inq_title}</div>
					</div>
					<div class="col-12">
						<label class="form-label fw-bold text-secondary"
							style="font-size: 12px;">작성일</label>
						<div class="resume-field-value">
							<fmt:formatDate value="${inquiry.inq_created_at}"
								pattern="yyyy.MM.dd" />
						</div>
					</div>
					<div class="col-12">
						<label class="form-label fw-bold text-secondary"
							style="font-size: 12px;">내용</label>
						<div class="resume-introduce">${inquiry.inq_content}</div>
					</div>
				</div>
			</div>

			<!-- 답변 내용 -->
			<div class="info-card">
				<div class="info-title" style="color: #16a34a;">
					<i class="bi bi-chat-left-dots"></i> 답변 내용
				</div>

				<div class="row g-3">
					<div class="col-12">
						<label class="form-label fw-bold text-secondary"
							style="font-size: 12px;">답변일</label>
						<div class="resume-field-value">
							<fmt:formatDate value="${inquiry.ans_at}" pattern="yyyy.MM.dd" />
						</div>
					</div>
					<div class="col-12">
						<label class="form-label fw-bold text-secondary"
							style="font-size: 12px;">답변</label>
						<textarea class="inquiry-answer-textarea" readonly rows="5"><c:choose>
    <c:when test="${not empty inquiry.ans_content}">${inquiry.ans_content}</c:when>
    <c:otherwise>아직 답변이 없습니다.</c:otherwise>
</c:choose></textarea>
					</div>
				</div>
			</div>

			<div class="btn-area mt-4">
				<button type="button" class="btn-save"
					onclick="location.href='${pageContext.request.contextPath}/company/companyInquiryList.do'">
					<i class="bi bi-list"></i> 목록
				</button>
			</div>

		</div>
	</div>

	<jsp:include page="/WEB-INF/views/common/footer.jsp" />
</body>
</html>
