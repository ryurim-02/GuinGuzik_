<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>공고 상세</title>

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/MY.css" type="text/css">

<style>
/* 관리자 공고 상세 패널 */
.admin-job-panel {
	margin-top: 18px;
	background: #fff;
	border-radius: 16px;
	box-shadow: 0 4px 14px rgba(15, 23, 42, 0.08);
	overflow: hidden;
}

.admin-job-info-grid {
	display: grid;
	grid-template-columns: repeat(2, 1fr);
	gap: 14px;
}

.admin-job-info-grid div {
	background: #f8fafc;
	border-radius: 12px;
	padding: 14px 16px;
}

.admin-job-info-grid span {
	display: block;
	font-size: 13px;
	color: #7b8494;
	margin-bottom: 7px;
}

.admin-job-info-grid strong {
	font-size: 15px;
	color: #111827;
}

.admin-panel-desc {
	margin: 18px 0 0;
	color: #6b7280;
	font-size: 14px;
	line-height: 1.6;
}

.admin-delete-reason-box {
	margin-top: 16px;
	padding: 16px;
	background: #fff7f7;
	border-radius: 12px;
	border: 1px solid #f3d2d2;
}

.admin-delete-reason-box span {
	display: block;
	margin-bottom: 8px;
	font-size: 13px;
	font-weight: 700;
	color: #b91c1c;
}

.admin-delete-reason-box p {
	margin: 0;
	color: #374151;
	line-height: 1.6;
	white-space: pre-line;
	word-break: break-word;
	overflow-wrap: anywhere;
}

.admin-inner-table {
	width: 100%;
	border-collapse: collapse;
	background: #fff;
	font-size: 14px;
}

.admin-inner-table th {
	background: #f8fafc;
	color: #111827;
	font-weight: 700;
	padding: 13px 10px;
	border-bottom: 1px solid #dbe3ef;
	text-align: center;
	white-space: nowrap;
}

.admin-inner-table td {
	padding: 13px 10px;
	border-bottom: 1px solid #edf0f5;
	text-align: center;
	color: #374151;
	vertical-align: middle;
}

.admin-inner-table tbody tr:hover td {
	background: #f9fbff;
}

.admin-empty-box {
	padding: 28px 16px;
	text-align: center;
	background: #f8fafc;
	border-radius: 12px;
	color: #6b7280;
	font-size: 14px;
}

.mini-admin-btn {
	min-width: 56px;
	height: 30px;
	padding: 0 10px;
	border: none;
	border-radius: 8px;
	background: #eef4ff;
	color: #2f5bd3;
	font-size: 13px;
	font-weight: 700;
	cursor: pointer;
}

.mini-admin-btn:hover {
	background: #dfe9ff;
}

/* 지원자 행 바로 아래 열리는 이력서 */
.resume-detail-row td {
	padding: 0 !important;
	background: #f8fafc !important;
}

.resume-detail-row .admin-resume-panel {
	margin: 0;
	border-radius: 0;
	border-left: none;
	border-right: none;
}

.admin-resume-panel {
	padding: 20px;
	background: #f8fafc;
	border-radius: 14px;
	border: 1px solid #e5e7eb;
}

.admin-resume-title {
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 16px;
	margin-bottom: 18px;
	padding-bottom: 14px;
	border-bottom: 1px solid #e5e7eb;
}

.admin-resume-title h4 {
	margin: 0;
	font-size: 18px;
	color: #111827;
}

.admin-resume-title span {
	font-size: 13px;
	color: #6b7280;
	font-weight: 700;
}

.admin-resume-grid {
	display: grid;
	grid-template-columns: repeat(3, 1fr);
	gap: 12px;
	margin-bottom: 18px;
}

.admin-resume-grid div {
	background: #fff;
	border-radius: 10px;
	padding: 13px 14px;
	border: 1px solid #edf0f5;
}

.admin-resume-grid span, .admin-resume-section span {
	display: block;
	margin-bottom: 7px;
	font-size: 13px;
	font-weight: 700;
	color: #7b8494;
}

.admin-resume-grid strong {
	color: #111827;
	font-size: 14px;
}

.admin-resume-section {
	margin-top: 14px;
	background: #fff;
	border-radius: 10px;
	padding: 15px;
	border: 1px solid #edf0f5;
}

.admin-resume-section p {
	margin: 0;
	line-height: 1.7;
	color: #374151;
	white-space: pre-line;
	word-break: break-word;
	overflow-wrap: anywhere;
}

.resume-career-inner-table {
	margin-top: 8px;
}

.admin-report-status {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	min-width: 58px;
	height: 28px;
	padding: 0 10px;
	border-radius: 999px;
	font-size: 12px;
	font-weight: 700;
	background: #eef2f7;
	color: #475569;
}

.admin-report-status.waiting {
	background: #fff3cd;
	color: #9a6700;
}

.admin-report-status.complete {
	background: #e8f7ea;
	color: #1f8f4d;
}

.admin-report-status.rejected {
	background: #fdecec;
	color: #d14343;
}

.report-content-row td {
	background: #f8fafc !important;
	padding: 0 !important;
}

.admin-report-content-box {
	padding: 14px 18px;
	text-align: left;
	border-bottom: 1px solid #edf0f5;
}

.admin-report-content-box span {
	display: block;
	margin-bottom: 6px;
	font-size: 13px;
	font-weight: 700;
	color: #7b8494;
}

.admin-report-content-box p {
	margin: 0;
	color: #374151;
	line-height: 1.6;
	white-space: pre-line;
	word-break: break-word;
	overflow-wrap: anywhere;
}

.mini-admin-btn.danger {
	background: #fff0ef;
	color: #bd332b;
}

.mini-admin-btn.danger:hover {
	background: #ffe0dd;
	color: #9f2923;
}

.admin-done-text {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	min-width: 50px;
	height: 28px;
	border-radius: 999px;
	background: #f3f4f6;
	color: #6b7280;
	font-size: 12px;
	font-weight: 700;
}
/* 신고 내역 테이블 컬럼 고정 */
.admin-report-table {
	table-layout: fixed;
}

.admin-report-table th:nth-child(1), .admin-report-table td:nth-child(1)
	{
	width: 8%;
}

.admin-report-table th:nth-child(2), .admin-report-table td:nth-child(2)
	{
	width: 8%;
}

.admin-report-table th:nth-child(3), .admin-report-table td:nth-child(3)
	{
	width: 17%;
}

.admin-report-table th:nth-child(4), .admin-report-table td:nth-child(4)
	{
	width: 15%;
}

.admin-report-table th:nth-child(5), .admin-report-table td:nth-child(5)
	{
	width: 11%;
}

.admin-report-table th:nth-child(6), .admin-report-table td:nth-child(6)
	{
	width: 9%;
}

.admin-report-table th:nth-child(7), .admin-report-table td:nth-child(7)
	{
	width: 12%;
}

.admin-report-table th:nth-child(8), .admin-report-table td:nth-child(8)
	{
	width: 14%;
}

/* 상태 뱃지 */
.admin-report-status {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	min-width: 62px;
	height: 28px;
	padding: 0 10px;
	border-radius: 999px;
	font-size: 12px;
	font-weight: 700;
	white-space: nowrap;
	background: #eef2f7;
	color: #475569;
}

.admin-report-status.waiting {
	background: #fff3cd;
	color: #9a6700;
}

.admin-report-status.complete {
	background: #e8f7ea;
	color: #1f8f4d;
}

.admin-report-status.rejected {
	background: #fdecec;
	color: #d14343;
}

/* 관리 버튼 줄바꿈 방지 */
.report-action-box {
	display: flex;
	align-items: center;
	justify-content: center;
	gap: 6px;
	flex-wrap: nowrap;
	white-space: nowrap;
}

.report-click-row {
	cursor: pointer;
}

.report-click-row:hover td {
	background: #f9fbff;
}

.report-action-box {
	display: flex;
	align-items: center;
	justify-content: center;
	gap: 6px;
	flex-wrap: nowrap;
	white-space: nowrap;
}

.report-action-box {
	display: flex;
	align-items: center;
	justify-content: center;
	gap: 6px;
	flex-wrap: nowrap;
	white-space: nowrap;
}

.report-action-box .mini-admin-btn {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	min-width: 62px;
	height: 28px;
	padding: 0 8px;
	text-align: center;
	line-height: 1;
	white-space: nowrap;
}

.report-action-box .mini-admin-btn.danger {
	min-width: 44px;
	padding: 0 7px;
}

.mini-admin-btn.danger {
	background: #fff0ef;
	color: #bd332b;
}

.mini-admin-btn.danger:hover {
	background: #ffe0dd;
	color: #9f2923;
}

.admin-done-text {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	min-width: 50px;
	height: 28px;
	border-radius: 999px;
	background: #f3f4f6;
	color: #6b7280;
	font-size: 12px;
	font-weight: 700;
	white-space: nowrap;
}

.report-detail-row td {
	background: #f8fafc !important;
	padding: 0 !important;
}

.admin-report-content-box {
	padding: 15px 18px;
	text-align: left;
	border-bottom: 1px solid #edf0f5;
}

.admin-report-content-box span {
	display: block;
	margin-bottom: 8px;
	font-size: 13px;
	font-weight: 700;
	color: #7b8494;
}

.admin-report-content-box p {
	margin: 0;
	color: #374151;
	line-height: 1.6;
	white-space: pre-line;
	word-break: break-word;
	overflow-wrap: anywhere;
}
.admin-job-button-row {
	display: grid;
	grid-template-columns: repeat(5, 1fr);
	gap: 10px;
	width: 100%;
	margin-top: 18px;
	margin-bottom: 16px;
}

.admin-detail-btn {
	height: 46px;
	border: 1px solid #3867e8;
	border-radius: 10px;
	background: #fff;
	color: #3867e8;
	font-size: 14px;
	font-weight: 700;
	cursor: pointer;
	transition: 0.15s ease;
}

.admin-detail-btn:hover {
	background: #3867e8;
	color: #fff;
}

.admin-detail-btn.delete {
	border-color: #ef4444;
	color: #dc2626;
}

.admin-detail-btn.delete:hover {
	background: #ef4444;
	color: #fff;
}
</style>

<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>

<script type="text/javascript">
	$(function() {
		$('#bookmark-btn').click(function() {
			const post_num = $(this).data('post');

			$.ajax({
				url : '${pageContext.request.contextPath}/bookmark/toggleBookmark.do',
				type : 'post',
				data : {
					post_num : post_num
				},
				dataType : 'json',
				success : function(param) {
					if (param.result == 'logout') {
						alert('로그인 후 이용하세요.');
						location.href = '${pageContext.request.contextPath}/member/loginForm.do';
					} else if (param.result == 'wrongAccess') {
						alert('구직자만 가능합니다.');
					} else if (param.result == 'success') {
						if (param.status == 'add') {
							$('#bookmark-icon').attr('src',
								'${pageContext.request.contextPath}/images/bookmarked.png');
						} else {
							$('#bookmark-icon').attr('src',
								'${pageContext.request.contextPath}/images/unbookmark.png');
						}
					}
				},
				error : function() {
					alert('네트워크 오류 발생');
				}
			});
		});
	});

	function openReportModal() {
		document.getElementById('reportModal').style.display = 'flex';
	}

	function closeReportModal() {
		document.getElementById('reportModal').style.display = 'none';
	}

	function checkReportForm() {
		const reason = document.getElementById('report_reason');
		const content = document.getElementById('report_content');

		if(reason.value.trim() == '') {
			alert('신고 사유를 선택하세요.');
			reason.focus();
			return false;
		}

		if(content.value.trim() == '') {
			alert('상세 내용을 입력하세요.');
			content.focus();
			return false;
		}

		return confirm('이 공고를 신고하시겠습니까?');
	}

	function deleteAdminJob(postNum) {
		const reason = prompt('삭제 사유를 입력하세요.');

		if(reason == null) {
			return;
		}

		if(reason.trim() == '') {
			alert('삭제 사유를 입력하세요.');
			return;
		}

		if(confirm('이 공고를 삭제 처리하시겠습니까?')) {
			location.href = '${pageContext.request.contextPath}/admin/adminJobDelete.do'
				+ '?post_num=' + postNum
				+ '&delete_reason=' + encodeURIComponent(reason)
				+ '&current_status=전체';
		}
	}

	function goBackToJobList() {
		if(document.referrer && document.referrer !== location.href) {
			history.back();
		} else {
			location.href = '${pageContext.request.contextPath}/main/main.do';
		}
	}

	function openAdminPanel(type) {
		const managePanel = document.getElementById('adminManagePanel');
		const applicantPanel = document.getElementById('adminApplicantPanel');
		const reportPanel = document.getElementById('adminReportPanel');

		if(managePanel) managePanel.style.display = 'none';
		if(applicantPanel) applicantPanel.style.display = 'none';
		if(reportPanel) reportPanel.style.display = 'none';

		if(type === 'manage' && managePanel) {
			managePanel.style.display = 'block';
			managePanel.scrollIntoView({ behavior: 'smooth', block: 'start' });
		}

		if(type === 'applicant' && applicantPanel) {
			applicantPanel.style.display = 'block';
			applicantPanel.scrollIntoView({ behavior: 'smooth', block: 'start' });
		}

		if(type === 'report' && reportPanel) {
			reportPanel.style.display = 'block';
			reportPanel.scrollIntoView({ behavior: 'smooth', block: 'start' });
		}
	}

	function toggleResumeRow(rowId) {
		const target = document.getElementById(rowId);

		if(!target) {
			return;
		}

		if(target.style.display === 'table-row') {
			target.style.display = 'none';
			return;
		}

		const rows = document.querySelectorAll('.resume-detail-row');

		rows.forEach(function(row) {
			row.style.display = 'none';
		});

		target.style.display = 'table-row';
	}
	function processJobReport(reportNum, status) {
		if(!confirm('이 신고를 ' + status + ' 처리하시겠습니까?')) {
			return;
		}

		location.href = '${pageContext.request.contextPath}/admin/adminJobReportStatus.do'
			+ '?report_num=' + reportNum
			+ '&post_num=${job.post_num}'
			+ '&report_status=' + encodeURIComponent(status)
			+ '&returnPage=jobDetail'
			+ '&adminPanel=report';
	}
	function toggleReportRow(rowId) {
		const target = document.getElementById(rowId);

		if(!target) {
			return;
		}

		if(target.style.display === 'table-row') {
			target.style.display = 'none';
			return;
		}

		const rows = document.querySelectorAll('.report-detail-row');

		rows.forEach(function(row) {
			row.style.display = 'none';
		});

		target.style.display = 'table-row';
	}

	window.addEventListener('load', function() {
		const reportModal = document.getElementById('reportModal');

		if(reportModal) {
			reportModal.addEventListener('click', function(event) {
				if(event.target === this) {
					closeReportModal();
				}
			});
		}

		const params = new URLSearchParams(window.location.search);
		const adminPanel = params.get('adminPanel');

		if(adminPanel === 'report') {
			openAdminPanel('report');
		}
	});
</script>
</head>

<body>

	<div class="page-main">

		<jsp:include page="/WEB-INF/views/common/header.jsp" />

		<div class="main-content">

			<div class="job-detail-container">

				<!-- 좌측 -->
				<div class="job-left">

					<div class="job-top-card">

						<div class="job-state-wrap">

							<span class="job-badge job-state"> <c:choose>
									<c:when test="${job.post_status == 'CLOSE'}">마감</c:when>
									<c:otherwise>게시중</c:otherwise>
								</c:choose>
							</span>

							<c:if test="${applied}">
								<span class="job-badge job-applied-state">지원중</span>
							</c:if>

						</div>

						<h1 class="job-title">${job.post_title}</h1>

						<div class="job-company">${job.company_name}</div>

						<div class="job-salary">
							연봉
							<fmt:formatNumber value="${job.post_salary}" />
							원
						</div>

					</div>

					<div class="job-section">

						<div class="section-header">📌 기본 정보</div>

						<div class="section-body">

							<div class="job-info-item">
								<div class="job-info-label">직무</div>
								<div class="job-info-value">${job.job_name}
									${job.job_details_name}</div>
							</div>

							<div class="job-info-item">
								<div class="job-info-label">지역</div>
								<div class="job-info-value">${job.region_name}
									${job.region_details_name}</div>
							</div>

							<div class="job-info-item">
								<div class="job-info-label">고용형태</div>

								<c:choose>
									<c:when test="${job.contract == 'FULLTIME'}">
										<b>정규직</b>
									</c:when>
									<c:when test="${job.contract == 'PART-TIME'}">
										<b>아르바이트</b>
									</c:when>
									<c:when test="${job.contract == 'CONTRACT'}">
										<b>계약직</b>
									</c:when>
									<c:otherwise>
										<b>기타</b>
									</c:otherwise>
								</c:choose>
							</div>

							<div class="job-info-item">
								<div class="job-info-label">근무시간</div>
								<div class="job-info-value">${job.work_start_time}시~
									${job.work_end_time}시</div>
							</div>

							<div class="job-info-item">
								<div class="job-info-label">모집기간</div>
								<div class="job-info-value">${job.start_date}~
									${job.end_date}</div>
							</div>

						</div>

					</div>

					<div class="job-section">

						<div class="section-header">📝 상세 내용</div>

						<div class="section-body">
							<div class="content-box">${job.post_content}</div>
						</div>

					</div>

					<div class="job-section">

						<div class="section-header">🎁 복리후생</div>

						<div class="section-body">
							<div class="content-box">${job.benefit}</div>
						</div>

					</div>

					<div class="job-btn-area">

						<c:choose>
							<c:when test="${sessionScope.user_auth == 9}">

								<div class="admin-job-button-row">

									<button type="button" class="admin-detail-btn"
										onclick="openAdminPanel('manage')">관리 정보</button>

									<button type="button" class="admin-detail-btn"
										onclick="openAdminPanel('applicant')">지원자 보기</button>

									<button type="button" class="admin-detail-btn"
										onclick="openAdminPanel('report')">신고 내역</button>

									<button type="button" class="admin-detail-btn delete"
										onclick="deleteAdminJob(${job.post_num})">공고 삭제</button>

									<button type="button" class="admin-detail-btn"
										onclick="goBackToJobList()">뒤로가기</button>

								</div>

							</c:when>

							<c:otherwise>

								<button type="button" class="apply-btn"
									onclick="location.href='${pageContext.request.contextPath}/apply/applyInsertForm.do?post_num=${job.post_num}'">
									지원하기</button>

								<button type="button" class="bookmark-btn" id="bookmark-btn"
									data-post="${job.post_num}">

									<c:set var="bookmarkIcon" value="unbookmark.png" />

									<c:if test="${bookmark}">
										<c:set var="bookmarkIcon" value="bookmarked.png" />
									</c:if>

									<img id="bookmark-icon"
										src="${pageContext.request.contextPath}/images/${bookmarkIcon}">

									관심공고

								</button>

								<button type="button" class="report-btn"
									onclick="openReportModal()">신고하기</button>

								<button type="button" class="sub-btn"
									onclick="goBackToJobList()">뒤로가기</button>

							</c:otherwise>
						</c:choose>

					</div>

					<c:if test="${sessionScope.user_auth == 9}">

						<div class="admin-job-panel" id="adminManagePanel"
							style="display: none;">
							<div class="section-header">🛠 공고 관리 정보</div>

							<div class="section-body">
								<div class="admin-job-info-grid">

									<div>
										<span>공고번호</span> <strong>${job.post_num}</strong>
									</div>

									<div>
										<span>기업번호</span> <strong>${job.company_num}</strong>
									</div>

									<div>
										<span>회사명</span> <strong>${job.company_name}</strong>
									</div>

									<div>
										<span>사업자번호</span> <strong>${job.biz_reg_no}</strong>
									</div>

									<div>
										<span>공고상태</span> <strong> <c:choose>
												<c:when test="${job.post_status == 'APPROVED'}">게시중</c:when>
												<c:when test="${job.post_status == 'CLOSE'}">마감</c:when>
												<c:when test="${job.post_status == 'PENDING'}">승인대기</c:when>
												<c:when test="${job.post_status == 'REJECTED'}">반려</c:when>
												<c:otherwise>${job.post_status}</c:otherwise>
											</c:choose>
										</strong>
									</div>

									<div>
										<span>삭제 여부</span> <strong> <c:choose>
												<c:when test="${job.is_delete == 'Y'}">삭제됨</c:when>
												<c:otherwise>정상</c:otherwise>
											</c:choose>
										</strong>
									</div>

									<div>
										<span>지원자 수</span> <strong>${job.apply_count}명</strong>
									</div>

									<div>
										<span>신고 수</span> <strong>${job.report_count}건</strong>
									</div>

									<div>
										<span>최근 수정일</span> <strong>${job.post_updated_at}</strong>
									</div>

									<div>
										<span>모집기간</span> <strong>${job.start_date} ~
											${job.end_date}</strong>
									</div>

									<div>
										<span>고용형태</span> <strong> <c:choose>
												<c:when test="${job.contract == 'FULLTIME'}">정규직</c:when>
												<c:when test="${job.contract == 'PART-TIME'}">아르바이트</c:when>
												<c:when test="${job.contract == 'CONTRACT'}">계약직</c:when>
												<c:otherwise>기타</c:otherwise>
											</c:choose>
										</strong>
									</div>

									<div>
										<span>급여</span> <strong> <fmt:formatNumber
												value="${job.post_salary}" />원
										</strong>
									</div>

									<div>
										<span>직무</span> <strong>${job.job_name}
											${job.job_details_name}</strong>
									</div>

									<div>
										<span>지역</span> <strong>${job.region_name}
											${job.region_details_name}</strong>
									</div>

									<div>
										<span>대표자</span> <strong>${job.ceo_name}</strong>
									</div>

									<div>
										<span>담당자</span> <strong>${job.rep_name}</strong>
									</div>

								</div>

								<c:if test="${not empty job.delete_reason}">
									<div class="admin-delete-reason-box">
										<span>삭제 사유</span>
										<p>${job.delete_reason}</p>
									</div>
								</c:if>
							</div>
						</div>

						<div class="admin-job-panel" id="adminApplicantPanel"
							style="display: none;">
							<div class="section-header">👥 공고 지원자</div>

							<div class="section-body">

								<c:choose>
									<c:when test="${empty applicantList}">
										<div class="admin-empty-box">이 공고에 지원한 지원자가 없습니다.</div>
									</c:when>

									<c:otherwise>
										<table class="admin-inner-table">
											<thead>
												<tr>
													<th>지원번호</th>
													<th>지원자</th>
													<th>이메일</th>
													<th>연락처</th>
													<th>지원일</th>
													<th>상태</th>
													<th>관리</th>
												</tr>
											</thead>

											<tbody>
												<c:forEach var="applicant" items="${applicantList}">
													<c:set var="resume"
														value="${resumeMap[applicant.resume_num]}" />

													<tr>
														<td>${applicant.apply_num}</td>
														<td>${applicant.user_name}</td>
														<td>${applicant.user_email}</td>
														<td>${applicant.user_phone}</td>
														<td>${applicant.apply_date}</td>
														<td>${applicant.apply_status}</td>
														<td>
															<button type="button" class="mini-admin-btn"
																onclick="toggleResumeRow('resume-row-${applicant.resume_num}')">
																이력서</button>
														</td>
													</tr>

													<tr class="resume-detail-row"
														id="resume-row-${applicant.resume_num}"
														style="display: none;">
														<td colspan="8">
															<div class="admin-resume-panel">

																<c:choose>
																	<c:when test="${empty resume}">
																		<div class="admin-empty-box">이력서 정보를 불러올 수 없습니다.
																		</div>
																	</c:when>

																	<c:otherwise>
																		<div class="admin-resume-title">
																			<h4>${resume.resume_title}</h4>
																			<span>이력서 번호 ${resume.resume_num}</span>
																		</div>

																		<div class="admin-resume-grid">
																			<div>
																				<span>학력</span> <strong>${resume.resume_education}</strong>
																			</div>

																			<div>
																				<span>공개 여부</span> <strong>${resume.is_opened}</strong>
																			</div>

																			<div>
																				<span>작성일</span> <strong>${resume.resume_created_at}</strong>
																			</div>
																		</div>

																		<div class="admin-resume-section">
																			<span>기술/스킬</span>
																			<p>${resume.resume_skill}</p>
																		</div>

																		<div class="admin-resume-section">
																			<span>자기소개</span>
																			<p>${resume.resume_introduce}</p>
																		</div>

																		<div class="admin-resume-section">
																			<span>경력</span>

																			<c:choose>
																				<c:when test="${empty resume.careerList}">
																					<p>등록된 경력이 없습니다.</p>
																				</c:when>

																				<c:otherwise>
																					<table
																						class="admin-inner-table resume-career-inner-table">
																						<thead>
																							<tr>
																								<th>회사명</th>
																								<th>시작일</th>
																								<th>종료일</th>
																								<th>업무내용</th>
																							</tr>
																						</thead>

																						<tbody>
																							<c:forEach var="career"
																								items="${resume.careerList}">
																								<tr>
																									<td>${career.company_name}</td>
																									<td>${career.start_date}</td>
																									<td>${career.end_date}</td>
																									<td>${career.job_desc}</td>
																								</tr>
																							</c:forEach>
																						</tbody>
																					</table>
																				</c:otherwise>
																			</c:choose>
																		</div>
																	</c:otherwise>
																</c:choose>

															</div>
														</td>
													</tr>
												</c:forEach>
											</tbody>
										</table>
									</c:otherwise>
								</c:choose>

							</div>
						</div>

						<div class="admin-job-panel" id="adminReportPanel"
							style="display: none;">
							<div class="section-header">⚠ 공고 신고 내역</div>

							<div class="section-body">

								<c:choose>
									<c:when test="${empty reportList}">
										<div class="admin-empty-box">이 공고에 접수된 신고 내역이 없습니다.</div>
									</c:when>

									<c:otherwise>
										<table class="admin-inner-table admin-report-table">
											<thead>
												<tr>
													<th>신고번호</th>
													<th>신고자</th>
													<th>이메일</th>
													<th>신고 사유</th>
													<th>신고일</th>
													<th>상태</th>
													<th>처리일</th>
													<th>관리</th>
												</tr>
											</thead>

											<tbody>
												<c:forEach var="report" items="${reportList}">
													<tr class="report-click-row"
														onclick="toggleReportRow('report-row-${report.report_num}')">
														<td>${report.report_num}</td>
														<td>${report.user_name}</td>
														<td>${report.user_email}</td>
														<td>${report.report_reason}</td>
														<td>${report.report_date}</td>

														<td><c:choose>
																<c:when test="${report.report_status == '대기'}">
																	<span class="admin-report-status waiting">대기</span>
																</c:when>

																<c:when test="${report.report_status == '처리완료'}">
																	<span class="admin-report-status complete">처리완료</span>
																</c:when>

																<c:when test="${report.report_status == '반려'}">
																	<span class="admin-report-status rejected">반려</span>
																</c:when>

																<c:otherwise>
																	<span class="admin-report-status">${report.report_status}</span>
																</c:otherwise>
															</c:choose></td>

														<td><c:choose>
																<c:when test="${empty report.process_date}">
											-
										</c:when>
																<c:otherwise>
											${report.process_date}
										</c:otherwise>
															</c:choose></td>

														<td>
															<div class="report-action-box">
																<c:if test="${report.report_status == '대기'}">
																	<button type="button" class="mini-admin-btn"
																		onclick="event.stopPropagation(); processJobReport(${report.report_num}, '처리완료')">
																		처리완료</button>

																	<button type="button" class="mini-admin-btn danger"
																		onclick="event.stopPropagation(); processJobReport(${report.report_num}, '반려')">
																		반려</button>
																</c:if>

																<c:if test="${report.report_status != '대기'}">
																	<span class="admin-done-text">처리됨</span>
																</c:if>
															</div>
														</td>
													</tr>

													<tr class="report-detail-row"
														id="report-row-${report.report_num}"
														style="display: none;">
														<td colspan="8">
															<div class="admin-report-content-box">
																<span>신고 상세 내용</span>

																<c:choose>
																	<c:when test="${empty report.report_content}">
																		<p>상세 내용이 없습니다.</p>
																	</c:when>

																	<c:otherwise>
																		<p>${report.report_content}</p>
																	</c:otherwise>
																</c:choose>
															</div>
														</td>
													</tr>
												</c:forEach>
											</tbody>
										</table>
									</c:otherwise>
								</c:choose>

							</div>
						</div>

					</c:if>

				</div>

				<!-- 우측 -->
				<div class="job-right">

					<div class="company-card">

						<div class="section-header">🏢 기업 정보</div>

						<div class="company-body">

							<div class="company-row">
								대표자 <span>${job.ceo_name}</span>
							</div>

							<div class="company-row">
								담당자 <span>${job.rep_name}</span>
							</div>

							<div class="company-row">
								직원 수 <span>${job.emp_count}명</span>
							</div>

							<div class="company-row">
								설립일 <span>${job.founded_Date}</span>
							</div>

							<div class="company-row">
								우편번호 <span>${job.company_zipcode}</span>
							</div>

							<div class="company-row">
								주소 <span>${job.company_addr1} ${job.company_addr2}</span>
							</div>

							<div class="company-desc">${job.company_desc}</div>

						</div>

					</div>

				</div>

			</div>

		</div>

		<jsp:include page="/WEB-INF/views/common/footer.jsp" />

	</div>

	<!-- 공고 신고 모달 -->
	<div class="report-modal-bg" id="reportModal">
		<div class="report-modal">

			<button type="button" class="report-modal-close"
				onclick="closeReportModal()">×</button>

			<h3>
				<i class="bi bi-exclamation-triangle-fill"></i> 공고 신고
			</h3>

			<form action="${pageContext.request.contextPath}/job/jobReport.do"
				method="post" onsubmit="return checkReportForm()">

				<input type="hidden" name="post_num" value="${job.post_num}">

				<div class="report-form-row">
					<label for="report_reason">신고 사유</label> <select
						name="report_reason" id="report_reason">
						<option value="">신고 사유 선택</option>
						<option value="허위 공고">허위 공고</option>
						<option value="부적절한 내용">부적절한 내용</option>
						<option value="임금 정보 불명확">임금 정보 불명확</option>
						<option value="중복 공고">중복 공고</option>
						<option value="연락처 직접 기재">연락처 직접 기재</option>
						<option value="기타">기타</option>
					</select>
				</div>

				<div class="report-form-row">
					<label for="report_content">상세 내용</label>

					<textarea name="report_content" id="report_content"
						placeholder="신고 내용을 입력하세요."></textarea>
				</div>

				<div class="report-btn-box">
					<input type="button" value="취소" class="report-cancel-btn"
						onclick="closeReportModal()"> <input type="submit"
						value="신고 접수" class="report-submit-btn">
				</div>

			</form>

		</div>
	</div>

</body>
</html>