<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:set var="activeMenu" value="job" scope="request" />

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>공고 신고 내역</title>

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/header.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/footer.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/adminsidebar.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/adminJob.css">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
</head>
<body>

<div class="page-wrapper">

	<jsp:include page="/WEB-INF/views/common/header.jsp" />

	<main class="admin-job-page">
		<div class="admin-layout">

			<jsp:include page="/WEB-INF/views/admin/adminSidebar.jsp" />

			<section class="admin-job-content">
				<h2>
					<i class="bi bi-exclamation-triangle-fill"></i> 공고 신고 내역
				</h2>

				<div class="job-summary-box">
					<div>
						<span>공고 제목</span>
						<strong>${job.post_title}</strong>
					</div>

					<div>
						<span>회사명</span>
						<strong>${job.company_name}</strong>
					</div>

					<div>
						<span>신고 수</span>
						<strong>${reportList.size()}건</strong>
					</div>

					<div class="summary-btn-box">
						<input type="button" value="공고 목록"
							class="detail-btn"
							onclick="location.href='${pageContext.request.contextPath}/admin/adminJobManage.do?pageNum=${pageNum}&keyfield=${keyfield}&keyword=${keyword}&post_status=${post_status}&scrollY=${scrollY}'">
					</div>
				</div>

				<div class="job-table-box">
					<table class="job-table report-table">
						<thead>
							<tr>
								<th>신고번호</th>
								<th>신고자</th>
								<th>이메일</th>
								<th>신고 사유</th>
								<th>신고일</th>
								<th>처리상태</th>
								<th>처리일</th>
								<th>관리</th>
							</tr>
						</thead>

						<tbody>
							<c:if test="${empty reportList}">
								<tr>
									<td colspan="8" class="empty-row">
										신고 내역이 없습니다.
									</td>
								</tr>
							</c:if>

							<c:forEach var="report" items="${reportList}">
								<tr>
									<td>${report.report_num}</td>
									<td>${report.user_name}</td>
									<td>${report.user_email}</td>
									<td>${report.report_reason}</td>
									<td>
										<fmt:formatDate value="${report.report_date}" pattern="yyyy-MM-dd" />
									</td>
									<td>
										<c:choose>
											<c:when test="${report.report_status == '대기'}">
												<span class="status pending">대기</span>
											</c:when>
											<c:when test="${report.report_status == '처리완료'}">
												<span class="status approved">처리완료</span>
											</c:when>
											<c:when test="${report.report_status == '반려'}">
												<span class="status rejected">반려</span>
											</c:when>
											<c:otherwise>
												<span class="status">${report.report_status}</span>
											</c:otherwise>
										</c:choose>
									</td>
									<td>
										<c:choose>
											<c:when test="${empty report.process_date}">
												-
											</c:when>
											<c:otherwise>
												<fmt:formatDate value="${report.process_date}" pattern="yyyy-MM-dd" />
											</c:otherwise>
										</c:choose>
									</td>

										<td><input type="button" value="상세" class="detail-btn"
											onclick="openReportModal('report-detail-${report.report_num}')">

											<c:if test="${report.report_status == '대기'}">
												<input type="button" value="처리완료" class="approve-btn"
													onclick="changeReportStatus(${report.report_num}, '처리완료')">

												<input type="button" value="반려" class="reject-btn"
													onclick="changeReportStatus(${report.report_num}, '반려')">
											</c:if> <c:if test="${job.is_delete != 'Y'}">
												<input type="button" value="공고삭제" class="delete-btn"
													onclick="deleteReportedJob(${report.report_num})">
											</c:if>
										</td>
									</tr>

								<tr style="display:none;">
									<td colspan="8">
										<div id="report-detail-${report.report_num}" class="job-detail-hidden">
											<div class="modal-info-grid">
												<div>
													<span>신고번호</span>
													<strong>${report.report_num}</strong>
												</div>
												<div>
													<span>공고번호</span>
													<strong>${report.post_num}</strong>
												</div>
												<div>
													<span>공고 제목</span>
													<strong>${report.post_title}</strong>
												</div>
												<div>
													<span>회사명</span>
													<strong>${report.company_name}</strong>
												</div>
												<div>
													<span>신고자 번호</span>
													<strong>${report.user_num}</strong>
												</div>
												<div>
													<span>신고자</span>
													<strong>${report.user_name}</strong>
												</div>
												<div>
													<span>신고자 이메일</span>
													<strong>${report.user_email}</strong>
												</div>
												<div>
													<span>신고 사유</span>
													<strong>${report.report_reason}</strong>
												</div>
												<div>
													<span>신고 상태</span>
													<strong>${report.report_status}</strong>
												</div>
												<div>
													<span>신고일</span>
													<strong>
														<fmt:formatDate value="${report.report_date}" pattern="yyyy-MM-dd" />
													</strong>
												</div>
											</div>

											<div class="modal-content-box">
												<span>신고 상세 내용</span>
												<p>${report.report_content}</p>
											</div>
										</div>
									</td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
				</div>

			</section>
		</div>
	</main>

	<jsp:include page="/WEB-INF/views/common/footer.jsp" />

</div>

<!-- 신고 상세 모달 -->
<div class="modal-bg" id="reportModal">
	<div class="job-modal">
		<button type="button" class="modal-close" onclick="closeReportModal()">×</button>
		<h3>
			<i class="bi bi-exclamation-triangle-fill"></i> 신고 상세 정보
		</h3>

		<div id="reportModalBody"></div>
	</div>
</div>

<script>
function openReportModal(detailId) {
	const detail = document.getElementById(detailId);
	const modal = document.getElementById('reportModal');
	const modalBody = document.getElementById('reportModalBody');

	if(detail) {
		modalBody.innerHTML = detail.innerHTML;
		modal.style.display = 'flex';
	}
}

function closeReportModal() {
	document.getElementById('reportModal').style.display = 'none';
}

document.getElementById('reportModal').addEventListener('click', function(event) {
	if(event.target === this) {
		closeReportModal();
	}
});

function changeReportStatus(reportNum, status) {
	if(confirm('신고 상태를 [' + status + ']로 변경하시겠습니까?')) {
		location.href = '${pageContext.request.contextPath}/admin/adminJobReportStatus.do'
			+ '?report_num=' + reportNum
			+ '&post_num=${post_num}'
			+ '&report_status=' + encodeURIComponent(status)
			+ '&pageNum=${pageNum}'
			+ '&keyfield=${keyfield}'
			+ '&keyword=${keyword}'
			+ '&post_status=${post_status}'
			+ '&scrollY=${scrollY}';
	}
}
function deleteReportedJob(reportNum) {
	const reason = prompt('공고 삭제 사유를 입력하세요.');

	if(reason == null) {
		return;
	}

	if(reason.trim() == '') {
		alert('삭제 사유를 입력하세요.');
		return;
	}

	if(confirm('이 신고 공고를 삭제 처리하시겠습니까?')) {
		location.href = '${pageContext.request.contextPath}/admin/adminJobReportDelete.do'
			+ '?post_num=${post_num}'
			+ '&report_num=' + reportNum
			+ '&delete_reason=' + encodeURIComponent(reason)
			+ '&pageNum=${pageNum}'
			+ '&keyfield=${keyfield}'
			+ '&keyword=${keyword}'
			+ '&post_status=${post_status}'
			+ '&scrollY=${scrollY}';
	}
}
</script>

</body>
</html>