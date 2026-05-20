<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/jobseekersidebar.css">

<div class="jb-sidebar">
  <div class="jb-profile">
    <div class="jb-avatar">
      <img src="${pageContext.request.contextPath}/images/company.png" alt="프로필"
           onerror="this.style.display='none'; this.nextElementSibling.style.display='flex'">
      <span style="display:none; font-size:28px;">👤</span>
    </div>
    <div class="jb-name">
      <c:choose>
        <c:when test="${not empty sessionScope.user_name}">${sessionScope.user_name}</c:when>
        <c:otherwise>${sessionScope.user_id}</c:otherwise>
      </c:choose>
    </div>
    <div class="jb-role">구직자</div>
  </div>

  <hr style="margin:0; border-color:#f0f0f0;">

  <ul class="jb-menu">
    <li class="active">
      <a href="${pageContext.request.contextPath}/myPage/JobSeekerMyPage.do">
        <i class="bi bi-house-door-fill"></i> 사용자 홈
      </a>
    </li>
    <li>
      <li>
  	<a href="${pageContext.request.contextPath}/resume/resumeList.do">
    <i class="bi bi-file-earmark-text-fill"></i> 이력서 관리
  </a>
</li>
    </li>
    <li>
      <a href="#">
        <i class="bi bi-clipboard-check-fill"></i> 입사지원 현황
      </a>
    </li>
    <li>
      <a href="#">
        <i class="bi bi-people-fill"></i> 관심 공고
      </a>
    </li>
    <li>
      <a href="${pageContext.request.contextPath}/jobseeker/updateUserForm.do">
        <i class="bi bi-pencil-square"></i> 회원정보수정
      </a>
    </li>
    <li>
      <a href="#">
        <i class="bi bi-bell-fill"></i> 알림함
      </a>
    </li>
    <li>
      <a href="#">
        <i class="bi bi-chat-dots"></i> 문의하기
      </a>
    </li>
    <li class="logout-item">
      <a href="${pageContext.request.contextPath}/member/logout.do">
        <i class="bi bi-box-arrow-right"></i> 로그아웃
      </a>
    </li>
  </ul>
</div>
