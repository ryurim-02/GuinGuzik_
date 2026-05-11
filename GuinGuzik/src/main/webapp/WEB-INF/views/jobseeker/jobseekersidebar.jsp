<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="stylesheet" href="${pageContext.request.contextPath }/css/jobseekersidebar.css">
</head>
<div class="sidebar">

	<div class="jobseeker-profile">
		<img src="${pageContext.request.contextPath}/images/company.png">
		<div class="jobseeker-name">김구직</div>
		<div class="jobseeker-role">구직자</div>
	</div>

	<hr>

	<ul class="sidebar-menu">
		<li><a href="#" class="active"><i class="bi bi-house-door-fill"></i> 사용자 홈</a></li>
		<li><a href="jobPostForm.do"><i class="bi bi-file-earmark-text-fill"></i> 이력서 관리</a></li>
		<li><a href="#"><i class="bi bi-clipboard-check-fill"></i> 입사지원 현황</a></li>
		<li><a href="#"><i class="bi bi-people-fill"></i> 관심 공고</a></li>	
		<li><a href="#"><i class="bi bi-star-fill"></i> 구직자 검색</a></li>
		<li><a href="#"><i class="bi bi-bell-fill"></i> 알림함</a></li>
		<li><a href="#"><i class="bi bi-chat-dots"></i> 회원정보 관리</a></li>
		<li><a href="#" class="logout"><i class="bi bi-box-arrow-right"></i> 로그아웃</a></li>
	</ul>
</div>
</html>