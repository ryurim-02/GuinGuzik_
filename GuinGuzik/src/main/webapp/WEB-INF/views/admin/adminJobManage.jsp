<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:set var="activeMenu" value="job" scope="request" />

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>공고 관리</title>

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
						<i class="bi bi-clipboard-fill"></i> 공고 관리
					</h2>

					<!-- 상태 탭 -->
					<div class="job-status-filter">
						<a
							href="${pageContext.request.contextPath}/admin/adminJobManage.do?post_status=전체"
							class="${post_status == '전체' ? 'active' : ''}">전체</a> <a
							href="${pageContext.request.contextPath}/admin/adminJobManage.do?post_status=게시중"
							class="${post_status == '게시중' ? 'active' : ''}">게시중</a> <a
							href="${pageContext.request.contextPath}/admin/adminJobManage.do?post_status=마감"
							class="${post_status == '마감' ? 'active' : ''}">마감</a> <a
							href="${pageContext.request.contextPath}/admin/adminJobManage.do?post_status=신고됨"
							class="${post_status == '신고됨' ? 'active' : ''}">신고됨</a> <a
							href="${pageContext.request.contextPath}/admin/adminJobManage.do?post_status=삭제"
							class="${post_status == '삭제' ? 'active' : ''}">삭제</a>
					</div>

					<!-- 검색 -->
					<form class="job-search-box"
						action="${pageContext.request.contextPath}/admin/adminJobManage.do"
						method="get">

						<input type="hidden" name="post_status" value="${post_status}">
						<input type="hidden" name="scrollY" id="scrollY"
							value="${param.scrollY}"> <select name="keyfield">
							<option value="post_title"
								${keyfield == 'post_title' ? 'selected' : ''}>공고 제목</option>
							<option value="company_name"
								${keyfield == 'company_name' ? 'selected' : ''}>회사명</option>
							<option value="job_name"
								${keyfield == 'job_name' ? 'selected' : ''}>직무</option>
							<option value="region_name"
								${keyfield == 'region_name' ? 'selected' : ''}>지역</option>
							<option value="post_num"
								${keyfield == 'post_num' ? 'selected' : ''}>공고번호</option>
							<option value="company_num"
								${keyfield == 'company_num' ? 'selected' : ''}>기업번호</option>
							<option value="contract"
								${keyfield == 'contract' ? 'selected' : ''}>고용형태</option>
						</select> <input type="search" name="keyword" value="${keyword}"
							placeholder="검색어 입력"> <input type="submit" value="검색">
					</form>

					<!-- 목록 -->
					<div class="job-table-box">
						<table class="job-table">
							<thead>
								<tr>
									<th>번호</th>
									<th>회사명</th>
									<th>공고 제목</th>
									<th>직무</th>
									<th>지역</th>
									<th>고용형태</th>
									<th>마감일</th>
									<th>상태</th>
									<th>지원자</th>
									<th>신고</th>
									<th>관리</th>
								</tr>
							</thead>

							<tbody>
								<c:if test="${empty list}">
									<tr>
										<td colspan="11" class="empty-row">등록된 공고가 없습니다.</td>
									</tr>
								</c:if>

								<c:forEach var="job" items="${list}">
									<tr>
										<td>${job.post_num}</td>
										<td>${job.company_name}</td>
										<td class="title-cell">${job.post_title}</td>
										<td>${job.job_name}</td>
										<td>${job.region_name}</td>
										<td>${job.contract}</td>
										<td><fmt:formatDate value="${job.end_date}"
												pattern="yyyy-MM-dd" /></td>

										<td><c:choose>
												<c:when test="${job.is_delete == 'Y'}">
													<span class="status deleted">삭제</span>
												</c:when>
												<c:when test="${job.post_status == 'APPROVED'}">
													<span class="status approved">게시중</span>
												</c:when>
												<c:when test="${job.post_status == 'CLOSE'}">
													<span class="status closed">마감</span>
												</c:when>
												<c:otherwise>
													<span class="status pending">${job.post_status}</span>
												</c:otherwise>
											</c:choose></td>

										<td><span class="apply-count">${job.apply_count}</span>명
										</td>

										<td><c:choose>
												<c:when test="${job.report_count > 0}">
													<a class="report-link"
														href="${pageContext.request.contextPath}/admin/adminJobReport.do?post_num=${job.post_num}&pageNum=${pageNum}&keyfield=${keyfield}&keyword=${keyword}&post_status=${post_status}&scrollY=${param.scrollY}">
														<span class="report-count warning">${job.report_count}</span>건
													</a>
												</c:when>
												<c:otherwise>
													<span class="report-count">${job.report_count}</span>건
											</c:otherwise>
											</c:choose></td>

										<td><input type="button" value="상세" class="detail-btn"
											onclick="openJobModal('job-detail-${job.post_num}')">

											<input type="button" value="지원자" class="applicant-btn"
											onclick="location.href='${pageContext.request.contextPath}/admin/adminJobApplicant.do?post_num=${job.post_num}&pageNum=${pageNum}&keyfield=${keyfield}&keyword=${keyword}&post_status=${post_status}&scrollY=' + window.scrollY">

											<c:choose>
												<c:when test="${job.is_delete == 'Y'}">
													<input type="button" value="복구" class="restore-btn"
														onclick="restoreJob(${job.post_num})">
												</c:when>

												<c:otherwise>
													<input type="button" value="삭제" class="delete-btn"
														onclick="deleteJob(${job.post_num})">
												</c:otherwise>
											</c:choose></td>
									</tr>

									<!-- 상세 모달 내용 숨김 영역 -->
									<tr style="display: none;">
										<td colspan="11">
											<div id="job-detail-${job.post_num}"
												class="job-detail-hidden">
												<div class="modal-info-grid">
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
														<span>공고 제목</span> <strong>${job.post_title}</strong>
													</div>
													<div>
														<span>직무</span> <strong>${job.job_name} /
															${job.job_details_name}</strong>
													</div>
													<div>
														<span>지역</span> <strong>${job.region_name} /
															${job.region_details_name}</strong>
													</div>
													<div>
														<span>고용형태</span> <strong>${job.contract}</strong>
													</div>
													<div>
														<span>급여</span> <strong> <fmt:formatNumber
																value="${job.post_salary}" pattern="#,###" />원
														</strong>
													</div>
													<div>
														<span>근무시간</span> <strong>${job.work_start_time}시
															~ ${job.work_end_time}시</strong>
													</div>
													<div>
														<span>모집 시작일</span> <strong> <fmt:formatDate
																value="${job.start_date}" pattern="yyyy-MM-dd" />
														</strong>
													</div>
													<div>
														<span>모집 마감일</span> <strong> <fmt:formatDate
																value="${job.end_date}" pattern="yyyy-MM-dd" />
														</strong>
													</div>
													<div>
														<span>복리후생</span> <strong>${job.benefit}</strong>
													</div>
													<div>
														<span>공고 상태</span> <strong> <c:choose>
																<c:when test="${job.is_delete == 'Y'}">삭제</c:when>
																<c:when test="${job.post_status == 'APPROVED'}">게시중</c:when>
																<c:when test="${job.post_status == 'CLOSE'}">마감</c:when>
																<c:otherwise>${job.post_status}</c:otherwise>
															</c:choose>
														</strong>
													</div>
													<div>
														<span>삭제 여부</span> <strong>${job.is_delete}</strong>
													</div>
													<div>
														<span>수정일</span> <strong> <fmt:formatDate
																value="${job.post_updated_at}" pattern="yyyy-MM-dd" />
														</strong>
													</div>
												</div>

												<div class="modal-content-box">
													<span>공고 내용</span>
													<p>${job.post_content}</p>
												</div>

												<c:if test="${not empty job.delete_reason}">
													<div class="modal-content-box">
														<span>삭제 사유</span>
														<p>${job.delete_reason}</p>
													</div>
												</c:if>
											</div>
										</td>
									</tr>
								</c:forEach>
							</tbody>
						</table>
					</div>

					<!-- 페이징 -->
					<c:if test="${totalPage > 0}">
						<div class="page-btn-box">

							<c:choose>
								<c:when test="${pageNum > 1}">
									<a class="page-btn"
										href="${pageContext.request.contextPath}/admin/adminJobManage.do?pageNum=${pageNum - 1}&keyfield=${keyfield}&keyword=${keyword}&post_status=${post_status}&scrollY=${param.scrollY}">
										&lt; </a>
								</c:when>
								<c:otherwise>
									<span class="page-btn disabled">&lt;</span>
								</c:otherwise>
							</c:choose>

							<c:forEach var="i" begin="1" end="${totalPage}">
								<a class="page-btn ${pageNum == i ? 'current' : ''}"
									href="${pageContext.request.contextPath}/admin/adminJobManage.do?pageNum=${i}&keyfield=${keyfield}&keyword=${keyword}&post_status=${post_status}&scrollY=${param.scrollY}">
									${i} </a>
							</c:forEach>

							<c:choose>
								<c:when test="${pageNum < totalPage}">
									<a class="page-btn"
										href="${pageContext.request.contextPath}/admin/adminJobManage.do?pageNum=${pageNum + 1}&keyfield=${keyfield}&keyword=${keyword}&post_status=${post_status}&scrollY=${param.scrollY}">
										&gt; </a>
								</c:when>
								<c:otherwise>
									<span class="page-btn disabled">&gt;</span>
								</c:otherwise>
							</c:choose>

						</div>
					</c:if>

				</section>
			</div>
		</main>

		<jsp:include page="/WEB-INF/views/common/footer.jsp" />

	</div>

	<!-- 상세 모달 -->
	<div class="modal-bg" id="jobModal">
		<div class="job-modal">
			<button type="button" class="modal-close" onclick="closeJobModal()">×</button>
			<h3>
				<i class="bi bi-clipboard-check-fill"></i> 공고 상세 정보
			</h3>

			<div id="jobModalBody"></div>
		</div>
	</div>

	<script>
function openJobModal(detailId) {
	const detail = document.getElementById(detailId);
	const modal = document.getElementById('jobModal');
	const modalBody = document.getElementById('jobModalBody');

	if(detail) {
		modalBody.innerHTML = detail.innerHTML;
		modal.style.display = 'flex';
	}
}

function closeJobModal() {
	document.getElementById('jobModal').style.display = 'none';
}

document.getElementById('jobModal').addEventListener('click', function(event) {
	if(event.target === this) {
		closeJobModal();
	}
});

function deleteJob(postNum) {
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
			+ '&current_status=${post_status}'
			+ '&pageNum=${pageNum}'
			+ '&keyfield=${keyfield}'
			+ '&keyword=${keyword}'
			+ '&scrollY=' + window.scrollY;
	}
}

function restoreJob(postNum) {
	if(confirm('이 공고를 복구하시겠습니까?')) {
		location.href = '${pageContext.request.contextPath}/admin/adminJobRestore.do'
			+ '?post_num=' + postNum
			+ '&current_status=${post_status}'
			+ '&pageNum=${pageNum}'
			+ '&keyfield=${keyfield}'
			+ '&keyword=${keyword}'
			+ '&scrollY=' + window.scrollY;
	}
}

window.addEventListener('load', function() {
	const scrollY = '${param.scrollY}';

	if(scrollY && scrollY !== '0') {
		window.scrollTo(0, parseInt(scrollY));
	}
});
</script>

</body>
</html>