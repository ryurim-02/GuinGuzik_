<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="stylesheet" href="${pageContext.request.contextPath }/css/companysidebar.css">
</head>
<div class="sidebar">

	<div class="company-profile">
		<img src="${pageContext.request.contextPath}/images/company.png">
		<div class="company-name">(주)좋은회사</div>
		<div class="company-role">기업회원</div>
	</div>

	<hr>

	<ul class="sidebar-menu">
		<li><a href="#" class="active"><i class="bi bi-house-door-fill"></i> 기업 홈</a></li>
		<li><a href="jobPostForm.do"><i class="bi bi-file-earmark-text-fill"></i> 공고 등록</a></li>
		<li><a href="#"><i class="bi bi-clipboard-check-fill"></i> 공고 관리</a></li>
		<li><a href="#"><i class="bi bi-people-fill"></i> 지원자 관리</a></li>
		<li><a href="#"><i class="bi bi-search"></i> 구직자 검색</a></li>
		<li><a href="#"><i class="bi bi-bell-fill"></i> 알림함</a></li>
		<li><a href="#"><i class="bi bi-chat-dots"></i> 문의하기</a></li>
		<li><a href="#" class="logout"><i class="bi bi-box-arrow-right"></i> 로그아웃</a></li>
	</ul>
</div>
</html>