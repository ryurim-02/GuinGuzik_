<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>메인</title>

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<%-- <link rel="stylesheet"
href="${pageContext.request.contextPath }/css/style.css"
type="text/css"> --%>
<link rel="stylesheet"
	href="${pageContext.request.contextPath }/css/MY.css" type="text/css">

</head>

<body>

	<div class="page-main">

		<jsp:include page="/WEB-INF/views/common/header.jsp" />

		<div class="main-container">

			<!-- 검색 영역 -->
			<div class="job-search-box">

				<div class="job-search-title">채용공고 검색</div>

				<div class="job-search-sub">조건에 맞는 채용공고를 검색해보세요</div>

				<form class="job-search-form"
					action="${pageContext.request.contextPath}/company/jobList.do"
					method="get">

					<!-- 1줄 -->
					<div class="job-filter-row">

						<!-- 직무 -->
						<select name="job_num" class="job-filter-select">

							<option value="0">직무 전체</option>

							<c:forEach var="jobMain" items="${jobMainList}">

								<option value="${jobMain.job_sort}">
									${jobMain.job_name}</option>

							</c:forEach>

						</select>

						<!-- 직무 소분류 -->
						<select name="job_detail_num" class="job-filter-select"
							id="jobDetailSelect">

							<option value="0">직무 소분류</option>
							<c:forEach var="job" items="${jobList}">

								<option value="${job.job_num}" data-parent="${job.job_sort}"
									style="display: none;">${job.job_details_name}</option>

							</c:forEach>
						</select>

						<!-- 지역 -->
						<select name="region_num" class="job-filter-select" id="">

							<option value="0">지역 전체</option>

							<c:forEach var="regionMain" items="${regionMainList}">

								<option value="${regionMain.region_sort}">
									${regionMain.region_name}</option>

							</c:forEach>

						</select>

						<!-- 지역 소분류 -->
						<select name="region_detail_num" class="job-filter-select"
							id="regionDetailSelect">

							<option value="0">지역 소분류</option>
							<c:forEach var="region" items="${regionList}">

								<option value="${region.region_num}"
									data-parent="${region.region_sort}" style="display: none;">

									${region.region_details_name}</option>

							</c:forEach>
						</select>

						<!-- 고용형태 -->
						<select name="contract" class="job-filter-select">

							<option value="ALL">고용형태 전체</option>

							<option value="PERMANENT">정규직</option>

							<option value="CONTRACT">계약직</option>

							<option value="PART-TIME">아르바이트</option>

						</select>

						<!-- 정렬 -->
						<select name="sort" class="job-filter-select">

							<option value="latest">최신순</option>

							<option value="salary">급여 높은순</option>

							<option value="deadline">마감 임박순</option>

						</select>

					</div>

					<!-- 2줄 -->
					<div class="job-keyword-row">

						<input type="text" name="keyword" class="job-keyword-input"
							placeholder="공고 제목 검색">

						<button type="submit" class="job-search-btn">

							<i class="bi bi-search"></i> 검색
						</button>

					</div>

				</form>

			</div>

			<!-- 채용 공고 -->
			<div class="main-section-title">

				<span> <i class="bi bi-megaphone-fill"></i> 최신 채용공고
				</span>

				<button type="button" class="main-more-btn"
					onclick="location.href='${pageContext.request.contextPath}/company/jobList.do'">

					전체 공고 보기</button>

			</div>

			<div class="main-job-list">

				<c:if test="${count == 0}">
					<div class="main-empty-result">검색 결과가 없습니다.</div>
				</c:if>

				<c:if test="${count > 0}">

					<c:forEach var="job" items="${list}">

						<a
							href="${pageContext.request.contextPath }/job/jobDetail.do?post_num=${job.post_num}"
							class="main-job-link">
							<div class="main-job-card">

								<div class="job-state-wrap">

									<c:choose>
										<%-- 마감일이 지난 경우 (days_left < 0) --%>
										<c:when test="${job.days_left < 0}">
											<div class="job-badge main-status-close">마감</div>
										</c:when>
										<%-- 기업이 수동 마감한 경우 --%>
										<c:when test="${job.post_status == 'CLOSE'}">
											<div class="job-badge main-status-close">마감</div>
										</c:when>
										<%-- 마감 3일 이내 --%>
								 		<c:when test="${job.days_left <= 3}">
											<div class="job-badge main-status-open">게시중</div>
											<div class="job-badge main-status-urgent">마감임박</div>
										</c:when>
										<%-- 게시중 --%>
										<c:otherwise>
											<div class="job-badge main-status-open">게시중</div>
										</c:otherwise>
									</c:choose>

									<c:if test="${appliedList.contains(job.post_num)}">
										<div class="job-badge job-applied-state">지원완료</div>
									</c:if>

								</div>
								<div class="main-job-title">${job.post_title}</div>

								<div class="main-job-salary">
									연봉 <fmt:formatNumber value="${job.post_salary}" pattern="#,###"/>원
								</div>

								<div class="main-job-info">

									<i class="bi bi-building"></i> ${job.company_name} &nbsp;&nbsp;

									<i class="bi bi-geo-alt-fill"></i> ${job.region_name}
									${job.region_details_name} &nbsp;&nbsp; <i
										class="bi bi-briefcase-fill"></i>

									<c:choose>

										<c:when test="${job.contract == 'PERMANENT'}">
                            정규직
                        </c:when>

										<c:when test="${job.contract == 'CONTRACT'}">
                            계약직
                        </c:when>

										<c:otherwise>
                            아르바이트
                        </c:otherwise>

									</c:choose>

								</div>

								<div class="main-job-date">${job.start_date}~
									${job.end_date}</div>

							</div>
						</a>

					</c:forEach>

				</c:if>

			</div>
			<c:if test="${count > 0}">
				<div class="main-page-box">${page}</div>
			</c:if>
		</div>

		<jsp:include page="/WEB-INF/views/common/footer.jsp" />

	</div>
	<script type="text/javascript">
		document.addEventListener('DOMContentLoaded', function() {

			// 직무
			const jobMain = document.querySelector('select[name="job_num"]');
			const jobDetail = document.getElementById('jobDetailSelect');

			jobMain.addEventListener('change', function() {

				const selected = this.value;

				jobDetail.selectedIndex = 0;

				jobDetail.querySelectorAll('option').forEach(function(option) {

					// 기본 option
					if (option.value === '0') {
						option.style.display = '';
						return;
					}

					// 선택된 대분류와 일치
					if (option.dataset.parent === selected) {
						option.style.display = '';
					} else {
						option.style.display = 'none';
					}
				});
			});

			// 지역
			const regionMain = document
					.querySelector('select[name="region_num"]');
			const regionDetail = document.getElementById('regionDetailSelect');

			regionMain.addEventListener('change', function() {

				const selected = this.value;

				regionDetail.selectedIndex = 0;

				regionDetail.querySelectorAll('option').forEach(
						function(option) {

							if (option.value === '0') {
								option.style.display = '';
								return;
							}

							if (option.dataset.parent === selected) {
								option.style.display = '';
							} else {
								option.style.display = 'none';
							}
						});
			});
			// 검색 submit 검사
			const searchForm = document.querySelector('.job-search-form');

			searchForm.addEventListener('submit', function(event) {

				const jobMainValue = jobMain.value;
				const jobDetailValue = jobDetail.value;

				const regionMainValue = regionMain.value;
				const regionDetailValue = regionDetail.value;

				// 직무 대분류만 선택한 경우
				if (jobMainValue !== '0' && jobDetailValue === '0') {

					alert('직무 소분류를 선택해주세요.');
					event.preventDefault();
					return;
				}

				// 지역 대분류만 선택한 경우
				if (regionMainValue !== '0' && regionDetailValue === '0') {

					alert('지역 소분류를 선택해주세요.');
					event.preventDefault();
					return;
				}
			});
		});
	</script>
</body>
</html>