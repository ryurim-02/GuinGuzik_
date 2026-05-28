<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>공고 등록</title>
<!-- Bootstrap -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Bootstrap Icon -->
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath }/css/MY.css">
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script type="text/javascript">
$(function(){
	
	// 오늘 날짜 구하기
	let today = new Date().toISOString().split('T')[0];

	// 모집 시작일 최소 날짜
	$('#startdate').attr('min', today);

	// 모집 종료일 최소 날짜
	$('#enddate').attr('min', today);
	
	// 처음엔 소분류 선택 비활성화
	$('#subJobCategory').prop('disabled', true);
	$('#subRegionCategory').prop('disabled', true);
	
	/* 직무 카테고리 */
	$('#mainJobCategory').change(function(){

	let sort = $(this).val();

	// 소분류 활성화
	$('#subJobCategory').prop('disabled', false);

	$('#subJobCategory option').hide();
	$('#subJobCategory option:first').show();

	$('#subJobCategory option[data-sort="' + sort + '"]').show();

	$('#subJobCategory').val('');
	});
	
	/* 지역 카테고리 */
	$('#mainRegionCategory').change(function(){

	let sort = $(this).val();

	// 소분류 활성화
	$('#subRegionCategory').prop('disabled', false);

	$('#subRegionCategory option').hide();
	$('#subRegionCategory option:first').show();

	$('#subRegionCategory option[data-sort="' + sort + '"]').show();

	$('#subRegionCategory').val('');
	});


	/* 공고 등록 검증 */
	$('#postform').submit(function(){

		// 공고 제목
		if($('#post_title').val().trim() == ''){
			alert('공고 제목을 입력하세요');
			$('#post_title').focus();
			return false;
		}

		// 직무 대분류
		if($('#mainJobCategory').val() == ''){
			alert('직무 대분류를 선택하세요');
			$('#mainJobCategory').focus();
			return false;
		}

		// 직무 소분류
		if($('#subJobCategory').val() == ''){
			alert('직무 소분류를 선택하세요');
			$('#subJobCategory').focus();
			return false;
		}

		// 지역 대분류
		if($('#mainRegionCategory').val() == ''){
			alert('지역 대분류를 선택하세요');
			$('#mainRegionCategory').focus();
			return false;
		}

		// 지역 소분류
		if($('#subRegionCategory').val() == ''){
			alert('지역 소분류를 선택하세요');
			$('#subRegionCategory').focus();
			return false;
		}

		// 고용형태
		if($('#contract').val() == null){
			alert('고용형태를 지정하세요');
			$('#contract').focus();
			return false;
		}

		// 급여 공백 체크
		if($('#post_salary').val().trim() == ''){
			alert('급여를 입력하세요');
			$('#post_salary').focus();
			return false;
		}

		// 급여 범위 체크
		let salary = Number($('#post_salary').val());

		if(salary < 0 || salary > 999999999){
			alert('급여는 0~999999999 사이만 입력 가능합니다');
			$('#post_salary').focus();
			return false;
		}


		// 근무 시작 시간 공백 체크
		if($('#work_start_time').val().trim() == ''){
			alert('근무 시작 시간을 입력하세요');
			$('#work_start_time').focus();
			return false;
		}

		// 근무 시작 시간 범위 체크
		let startTime = Number($('#work_start_time').val());

		if(startTime < 0 || startTime > 23){
			alert('근무 시작 시간은 0~23 사이만 입력 가능합니다');
			$('#work_start_time').focus();
			return false;
		}


		// 근무 종료 시간 공백 체크
		if($('#work_end_time').val().trim() == ''){
			alert('근무 종료 시간을 입력하세요');
			$('#work_end_time').focus();
			return false;
		}

		// 근무 종료 시간 범위 체크
		let endTime = Number($('#work_end_time').val());

		if(endTime < 0 || endTime > 23){
			alert('근무 종료 시간은 0~23 사이만 입력 가능합니다');
			$('#work_end_time').focus();
			return false;
		}


		// 시작시간 == 종료시간 체크
		if(startTime == endTime){
			alert('근무 시작 시간과 종료 시간이 동일할 수 없습니다');
			$('#work_end_time').focus();
			return false;
		}

		// 복리후생
		if($('#benefit').val().trim() == ''){
			alert('복리후생을 입력하세요');
			$('#benefit').focus();
			return false;
		}

		// 모집 시작일
		if($('#startdate').val() == ''){
			alert('모집 시작일을 선택하세요');
			$('#startdate').focus();
			return false;
		}

		// 모집 종료일
		if($('#enddate').val() == ''){
			alert('모집 종료일을 선택하세요');
			$('#enddate').focus();
			return false;
		}
		
		let startDate = $('#startdate').val();
		let endDate = $('#enddate').val();

		if(startDate > endDate){
			alert('모집 종료일은 시작일 이후여야 합니다');
			$('#enddate').focus();
			return false;
		}

		// 상세내용
		if($('#post_content').val().trim() == ''){
			alert('상세내용을 입력하세요');
			$('#post_content').focus();
			return false;
		}
	
	});
	
	
});
</script>
</head>
<body>
	<jsp:include page="/WEB-INF/views/common/header.jsp" />
	<div class="page-wrap">
		<c:set var="menu" value="jobpost" scope="request" />
		<jsp:include page="companySidebar.jsp" />

		<div class="content-area">

			<div class="main-header">
    			<div class="main-title"><i class="bi bi-pencil-square"></i> 채용공고 등록</div>
			</div>

			<div class="recruit-card">

				<form action="${pageContext.request.contextPath}/company/jobPost.do"
					id="postform" method="post">

					<!-- 공고 제목 -->
					<div class="mb-3">
						<label class="form-label required" for="post_title"> 공고 제목
						</label> <input type="text" class="form-control" id="post_title"
							name="post_title" placeholder="채용 공고 제목을 입력하세요">
					</div>

					<!-- 직무 / 고용형태 -->
					<div class="row">
						<div class="col-md-6 mb-3">
							<label class="form-label required"> 직무 </label>

							<!-- 직무 대분류 -->
							<select id="mainJobCategory" name="job_sort"
								class="form-select mb-2">

								<option value="">직무 대분류 선택</option>

								<c:forEach var="jobMain" items="${jobMainList}">
									<option value="${jobMain.job_sort}">
										${jobMain.job_name}</option>
								</c:forEach>
							</select>

							<!-- 직무 소분류 -->
							<select id="subJobCategory" name="job_num" class="form-select">

								<option value="">직무 소분류 선택</option>

								<c:forEach var="job" items="${jobList}">
									<option value="${job.job_num}" data-sort="${job.job_sort}"
										style="display: none;">${job.job_details_name}</option>
								</c:forEach>
							</select>
						</div>

						<div class="col-md-6 mb-3">
							<label class="form-label required" for="contract"> 고용형태 </label>

							<select id="contract" name="contract" class="form-select">

								<option value="CHOOSE" selected disabled>선택하세요</option>

								<option value="PERMANENT">정규직</option>

								<option value="CONTRACT">계약직</option>

								<option value="PART-TIME">아르바이트</option>
							</select>
						</div>
					</div>

					<!-- 지역 -->
					<div class="mb-3">
						<label class="form-label required"> 근무지역 </label>

						<!-- 지역 대분류 -->
						<select id="mainRegionCategory" name="region_sort"
							class="form-select mb-2">

							<option value="">지역 대분류 선택</option>

							<c:forEach var="regionMain" items="${regionMainList}">
								<option value="${regionMain.region_sort}">
									${regionMain.region_name}</option>
							</c:forEach>
						</select>

						<!-- 지역 소분류 -->
						<select id="subRegionCategory" name="region_num"
							class="form-select">

							<option value="">지역 소분류 선택</option>

							<c:forEach var="region" items="${regionList}">
								<option value="${region.region_num}"
									data-sort="${region.region_sort}" style="display: none;">
									${region.region_details_name}</option>
							</c:forEach>
						</select>
					</div>

					<!-- 급여 / 근무시간 -->
					<div class="row">

						<div class="col-md-6 mb-3">
							<label class="form-label required"> 급여 </label>

							<div class="salary-wrap">

								<input type="number" class="form-control" id="post_salary"
									name="post_salary" min="0" max="999999999" placeholder="숫자만 입력">

								<span class="salary-unit">원</span>
							</div>
						</div>

						<div class="col-md-6 mb-3">
							<label class="form-label"> 근무시간 </label>

							<div class="work-time-wrap">

								<input type="number" class="form-control" id="work_start_time"
									name="work_start_time" min="0" max="23" placeholder="시작">

								<span class="time-divider">~</span> <input type="number"
									class="form-control" id="work_end_time" name="work_end_time"
									min="0" max="23" placeholder="종료">
							</div>
						</div>

					</div>

					<!-- 복리후생 -->
					<div class="mb-3">
						<label class="form-label"> 복리후생 </label> <input type="text"
							class="form-control" id="benefit" name="benefit"
							placeholder="예 : 식사제공, 교통비 지원">
					</div>

					<!-- 모집 기간 -->
					<div class="row">

						<div class="col-md-6 mb-3">
							<label class="form-label required"> 모집 시작일 </label> <input
								type="date" class="form-control" id="startdate" name="startdate">
						</div>

						<div class="col-md-6 mb-3">
							<label class="form-label required"> 모집 종료일 </label> <input
								type="date" class="form-control" id="enddate" name="enddate">
						</div>

					</div>

					<!-- 상세내용 -->
					<div class="mb-4">
						<label class="form-label required"> 상세 내용 </label>

						<textarea class="form-control recruit-textarea" id="post_content"
							name="post_content" placeholder="채용 공고의 상세 내용을 작성해주세요"></textarea>
					</div>

					<!-- 버튼 -->
					<div class="recruit-btn-wrap">
						<input type="submit" class="btn btn-primary recruit-btn"
							value="등록">
					</div>

				</form>

			</div>

		</div>

	</div>
	<jsp:include page="/WEB-INF/views/common/footer.jsp" />




</body>
</html>