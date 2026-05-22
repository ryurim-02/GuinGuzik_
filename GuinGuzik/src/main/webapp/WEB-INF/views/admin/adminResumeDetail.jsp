<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<c:set var="activeMenu" value="job" scope="request" />

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>이력서 상세</title>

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
						<i class="bi bi-file-earmark-person-fill"></i> 이력서 상세
					</h2>

					<c:if test="${resume == null}">
						<div class="resume-detail-box">
							<p class="empty-row">이력서 정보를 찾을 수 없습니다.</p>

							<div class="resume-btn-box">
								<input type="button" value="뒤로가기" class="detail-btn"
									onclick="history.back()">
							</div>
						</div>
					</c:if>

					<c:if test="${resume != null}">
						<div class="resume-detail-box">

							<div class="resume-title-box">
								<div>
									<span>이력서 제목</span>
									<h3>${resume.resume_title}</h3>
								</div>

								<div class="resume-btn-box">
									<c:choose>
										<c:when test="${not empty post_num}">
											<input type="button" value="지원자 목록" class="detail-btn"
												onclick="location.href='${pageContext.request.contextPath}/admin/adminJobApplicant.do?post_num=${post_num}&pageNum=${pageNum}&keyfield=${keyfield}&keyword=${keyword}&post_status=${post_status}'">
										</c:when>
										<c:otherwise>
											<input type="button" value="공고관리" class="detail-btn"
												onclick="location.href='${pageContext.request.contextPath}/admin/adminJobManage.do?pageNum=${pageNum}&keyfield=${keyfield}&keyword=${keyword}&post_status=${post_status}'">
										</c:otherwise>
									</c:choose>
								</div>
							</div>

							<div class="resume-info-grid">
								<div>
									<span>이력서 번호</span> <strong>${resume.resume_num}</strong>
								</div>

								<div>
									<span>회원 번호</span> <strong>${resume.user_num}</strong>
								</div>

								<div>
									<span>희망 직무 번호</span> <strong>${resume.job_num}</strong>
								</div>

								<div>
									<span>공개 여부</span> <strong>${resume.is_opened}</strong>
								</div>

								<div>
									<span>작성일</span> <strong> <fmt:formatDate
											value="${resume.resume_created_at}" pattern="yyyy-MM-dd" />
									</strong>
								</div>

								<div>
									<span>수정일</span> <strong> <c:choose>
											<c:when test="${empty resume.resume_modify_at}">
											-
										</c:when>
											<c:otherwise>
												<fmt:formatDate value="${resume.resume_modify_at}"
													pattern="yyyy-MM-dd" />
											</c:otherwise>
										</c:choose>
									</strong>
								</div>
							</div>

							<div class="resume-section">
								<h3>
									<i class="bi bi-mortarboard-fill"></i> 학력
								</h3>
								<div class="resume-content">
									<c:choose>
										<c:when test="${empty resume.resume_education}">
										등록된 학력 정보가 없습니다.
									</c:when>
										<c:otherwise>
										${resume.resume_education}
									</c:otherwise>
									</c:choose>
								</div>
							</div>

							<div class="resume-section">
								<h3>
									<i class="bi bi-tools"></i> 보유 기술
								</h3>
								<div class="resume-content">
									<c:choose>
										<c:when test="${empty resume.resume_skill}">
										등록된 기술 정보가 없습니다.
									</c:when>
										<c:otherwise>
										${resume.resume_skill}
									</c:otherwise>
									</c:choose>
								</div>
							</div>

							<div class="resume-section">
								<h3>
									<i class="bi bi-person-vcard-fill"></i> 자기소개
								</h3>
								<div class="resume-content">
									<c:choose>
										<c:when test="${empty resume.resume_introduce}">
										등록된 자기소개가 없습니다.
									</c:when>
										<c:otherwise>
										${resume.resume_introduce}
									</c:otherwise>
									</c:choose>
								</div>
							</div>

							<div class="resume-section">
								<h3>
									<i class="bi bi-briefcase-fill"></i> 경력
								</h3>

								<c:if test="${empty resume.careerList}">
									<div class="resume-content">등록된 경력 정보가 없습니다.</div>
								</c:if>

								<c:if test="${not empty resume.careerList}">
									<table class="resume-career-table">
										<thead>
											<tr>
												<th>회사명</th>
												<th>직무번호</th>
												<th>시작일</th>
												<th>종료일</th>
												<th>업무내용</th>
											</tr>
										</thead>
										<tbody>
											<c:forEach var="career" items="${resume.careerList}">
												<tr>
													<td>${career.company_name}</td>
													<td>${career.job_num}</td>
													<td><fmt:formatDate value="${career.start_date}"
															pattern="yyyy-MM-dd" /></td>
													<td><fmt:formatDate value="${career.end_date}"
															pattern="yyyy-MM-dd" /></td>
													<td>${career.job_desc}</td>
												</tr>
											</c:forEach>
										</tbody>
									</table>
								</c:if>
							</div>

						</div>
					</c:if>

				</section>
			</div>
		</main>

		<jsp:include page="/WEB-INF/views/common/footer.jsp" />

	</div>

</body>
</html>