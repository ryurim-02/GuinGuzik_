<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<aside class="jb-sidebar">
  <div class="jb-profile">
    <div class="jb-avatar">
      <i class="bi bi-person-fill"></i>
    </div>
    <div class="jb-name">
      <c:choose>
        <c:when test="${not empty sessionScope.user_name}">${sessionScope.user_name}</c:when>
        <c:otherwise>${sessionScope.user_id}</c:otherwise>
      </c:choose>
    </div>
    <div class="jb-role">구직자</div>
  </div>
  <ul class="jb-menu">
    <li class="${activeMenu == 'home' ? 'active' : ''}">
      <a href="${pageContext.request.contextPath}/myPage/JobSeekerMyPage.do">
        <i class="bi bi-house-fill"></i> 사용자 홈
      </a>
    </li>
    <li class="${activeMenu == 'resume' ? 'active' : ''}">
      <a href="${pageContext.request.contextPath}/resume/resumeList.do">
        <i class="bi bi-file-earmark-text-fill"></i> 이력서 관리
      </a>
    </li>
    <li class="${activeMenu == 'apply' ? 'active' : ''}">
      <a href="${pageContext.request.contextPath}/jobseeker/applicationList.do">
        <i class="bi bi-clipboard-check-fill"></i> 입사지원 현황
      </a>
    </li>
    <li class="${activeMenu == 'wish' ? 'active' : ''}">
      <a href="#">
        <i class="bi bi-star-fill"></i> 관심 공고
      </a>
    </li>
    <li class="${activeMenu == 'update' ? 'active' : ''}">
      <a href="${pageContext.request.contextPath}/jobseeker/updateUserForm.do">
        <i class="bi bi-pencil-square"></i> 회원정보수정
      </a>
    </li>
    <li class="${activeMenu == 'alarm' ? 'active' : ''}">
      <a href="#">
        <i class="bi bi-bell-fill"></i> 알림함
      </a>
    </li>
    <li class="${activeMenu == 'inquiry' ? 'active' : ''}">
      <a href="#">
        <i class="bi bi-chat-dots-fill"></i> 문의하기
      </a>
    </li>
    <li class="logout-item">
      <a href="${pageContext.request.contextPath}/member/logout.do">
        <i class="bi bi-box-arrow-right"></i> 로그아웃
      </a>
    </li>
  </ul>
</aside>
