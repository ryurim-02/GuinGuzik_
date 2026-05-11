<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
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
</head>
<body>
		<jsp:include page="/WEB-INF/views/common/header.jsp" />
		<div class="page-wrap">
		<!--  -->
		<jsp:include page="companySidebar.jsp" />


		<h2>공고 등록 페이지</h2>

	<a href="${pageContext.request.contextPath}/company/companyMypage.do">기업 마이페이지</a>
	<form action="jobPost.do" id="postform" method="post"></form>
	<div>
		<ul>
			<li>
				<label for="post_title">공고 제목</label>
				<input type="text" id="post_title" name="post_title">
			</li>
			<li>
				<label for="job_num">직무</label>
				<input type="text" id="job_num" name="job_num">
			</li>
			<li>
				<label for="job_num">지역</label>
				<input type="text" id="region_num" name="region_num">
			</li>
			<li>
				<label for="contract">고용형태</label>
				<input type="text" id="contract" name="contract">
			</li>
			<li>
				<label for="job_num">직무</label>
				<input type="text" id="job_num" name="job_num">
			</li>
			<li>
				<label for="post_salary">급여</label>
				<input type="text" id="post_salary" name="post_salary">
			</li>
			<li>
				<label for="work_start_time">근무시작 시간</label>
				<input type="text" id="work_start_time" name="work_start_time">
			</li>
			<li>
				<label for="work_end_time">근무종료 시간</label>
				<input type="text" id="work_end_time" name="work_end_time">
			</li>
			<li>
				<label for="benefit">복리후생</label>
				<textarea row="5" cols="30" id="benefit" name="benefit" ></textarea>
			</li>
			<li>
				<label for="startdate">모집시작일</label>
				<input type="date" id="startdate" name="startdate">
			</li>
			<li>
				<label for="enddate">모집종료일</label>
				<input type="date" id="enddate" name="enddate">
			</li>
		</ul>
		<label for="post_content">상세내용</label>
		<textarea row="5" cols="30" id="post_content" name="post_content" ></textarea>
		<input type="submit" value="등록">
		
	</div>

	</div>
	<jsp:include page="/WEB-INF/views/common/footer.jsp" />
	
	
	

</body>
</html>