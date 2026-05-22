<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:set var="activeMenu" value="job" scope="request" />

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>공고 지원자 관리</title>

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
						<i class="bi bi-people-fill"></i> 공고 지원자 관리
					</h2>

					<div class="job-summary-box">
						<div>
							<span>공고 제목</span> <strong>${job.post_title}</strong>
						</div>
						<div>
							<span>회사명</span> <strong>${job.company_name}</strong>
						</div>
						<div>
							<span>지원자 수</span> <strong>${applicantList.size()}명</strong>
						</div>
						<div class="summary-btn-box">
							<input type="button" value="공고 목록" class="detail-btn"
								onclick="location.href='${pageContext.request.contextPath}/admin/adminJobManage.do?pageNum=${pageNum}&keyfield=${keyfield}&keyword=${keyword}&post_status=${post_status}'">
						</div>
					</div>

					<div class="job-table-box">
						<table class="job-table">
							<thead>
								<tr>
									<th>지원번호</th>
									<th>지원자</th>
									<th>이메일</th>
									<th>전화번호</th>
									<th>지원일</th>
									<th>지원상태</th>
									<th>읽음</th>
									<th>관리</th>
								</tr>
							</thead>

							<tbody>
								<c:if test="${empty applicantList}">
									<tr>
										<td colspan="8" class="empty-row">이 공고에 지원한 지원자가 없습니다.</td>
									</tr>
								</c:if>

								<c:forEach var="app" items="${applicantList}">
									<tr>
										<td>${app.apply_num}</td>
										<td>${app.user_name}</td>
										<td>${app.user_email}</td>
										<td>${app.user_phone}</td>
										<td><fmt:formatDate value="${app.apply_date}"
												pattern="yyyy-MM-dd" /></td>
										<td><span class="status approved">${app.apply_status}</span>
										</td>
										<td><c:choose>
												<c:when test="${app.is_read == 'Y'}">
													<span class="status approved">읽음</span>
												</c:when>
												<c:otherwise>
													<span class="status pending">미확인</span>
												</c:otherwise>
											</c:choose></td>
										<td><input type="button" value="지원자" class="detail-btn"
											onclick="openApplicantModal('applicant-${app.apply_num}')">

											<input type="button" value="이력서" class="applicant-btn"
											onclick="location.href='${pageContext.request.contextPath}/admin/adminResumeDetail.do?resume_num=${app.resume_num}&post_num=${post_num}&pageNum=${pageNum}&keyfield=${keyfield}&keyword=${keyword}&post_status=${post_status}'">
										</td>
									</tr>

									<tr style="display: none;">
										<td colspan="8">
											<div id="applicant-${app.apply_num}"
												class="job-detail-hidden">
												<div class="modal-info-grid">
													<div>
														<span>지원번호</span> <strong>${app.apply_num}</strong>
													</div>
													<div>
														<span>지원자 번호</span> <strong>${app.user_num}</strong>
													</div>
													<div>
														<span>이름</span> <strong>${app.user_name}</strong>
													</div>
													<div>
														<span>이메일</span> <strong>${app.user_email}</strong>
													</div>
													<div>
														<span>전화번호</span> <strong>${app.user_phone}</strong>
													</div>
													<div>
														<span>지원 상태</span> <strong>${app.apply_status}</strong>
													</div>
													<div>
														<span>이력서 번호</span> <strong>${app.resume_num}</strong>
													</div>
													<div>
														<span>지원일</span> <strong> <fmt:formatDate
																value="${app.apply_date}" pattern="yyyy-MM-dd" />
														</strong>
													</div>
												</div>

												<div class="modal-content-box">
													<span>지원 메모</span>
													<p>
														<c:choose>
															<c:when test="${empty app.apply_memo}">
															등록된 메모가 없습니다.
														</c:when>
															<c:otherwise>
															${app.apply_memo}
														</c:otherwise>
														</c:choose>
													</p>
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

	<!-- 지원자 상세 모달 -->
	<div class="modal-bg" id="applicantModal">
		<div class="job-modal">
			<button type="button" class="modal-close"
				onclick="closeApplicantModal()">×</button>
			<h3>
				<i class="bi bi-person-lines-fill"></i> 지원자 상세 정보
			</h3>

			<div id="applicantModalBody"></div>
		</div>
	</div>

	<script>
		function openApplicantModal(detailId) {
			const detail = document.getElementById(detailId);
			const modal = document.getElementById('applicantModal');
			const modalBody = document.getElementById('applicantModalBody');

			if (detail) {
				modalBody.innerHTML = detail.innerHTML;
				modal.style.display = 'flex';
			}
		}

		function closeApplicantModal() {
			document.getElementById('applicantModal').style.display = 'none';
		}

		document.getElementById('applicantModal').addEventListener('click',
				function(event) {
					if (event.target === this) {
						closeApplicantModal();
					}
				});
	</script>

</body>
</html>