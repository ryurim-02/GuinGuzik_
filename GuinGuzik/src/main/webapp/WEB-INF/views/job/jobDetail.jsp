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
	href="${pageContext.request.contextPath }/css/MY.css" type="text/css">
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script type="text/javascript">
	$(function() {

		$('#bookmark-btn')
				.click(
						function() {

							const post_num = $(this).data('post');

							$
									.ajax({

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

													$('#bookmark-icon')
															.attr('src',
																	'${pageContext.request.contextPath}/images/bookmarked.png');

												} else {

													$('#bookmark-icon')
															.attr('src',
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

							<span class="job-badge job-state"> 게시중 </span>

							<c:if test="${applied}">
								<span class="job-badge job-applied-state"> 지원중 </span>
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

						<button type="button" class="sub-btn"
							onclick="location.href='${pageContext.request.contextPath}/company/jobList.do'">

							목록</button>

					</div>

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
								주소 <span> ${job.company_addr1} ${job.company_addr2} </span>
							</div>

							<div class="company-desc">${job.company_desc}</div>

						</div>

					</div>

				</div>

			</div>

		</div>

		<jsp:include page="/WEB-INF/views/common/footer.jsp" />

	</div>

</body>
</html>