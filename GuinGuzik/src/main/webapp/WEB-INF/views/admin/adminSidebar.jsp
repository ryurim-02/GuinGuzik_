<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/adminsidebar.css">

<div class="jb-sidebar">
	<div class="jb-profile">
		<div class="jb-avatar">
			<img src="${pageContext.request.contextPath}/images/admin.png"
				alt="관리자"
				onerror="this.style.display='none'; this.nextElementSibling.style.display='flex'">
			<span style="display: none; font-size: 28px;">🛡️</span>
		</div>

		<div class="jb-name">관리자</div>
		<div class="jb-role">ADMIN</div>
	</div>

	<hr style="margin: 0; border-color: #FBFBFB;">

	<ul class="jb-menu">
		<li class="${activeMenu == 'dashboard' ? 'active' : ''}"><a
			href="${pageContext.request.contextPath}/admin/adminMain.do"> <i
				class="bi bi-bar-chart-fill"></i> 대시보드
		</a></li>

		<li class="${activeMenu == 'member' ? 'active' : ''}"><a
			href="${pageContext.request.contextPath}/admin/memberManage.do">
				<i class="bi bi-people-fill"></i> 회원 관리
		</a></li>

		<li class="${activeMenu == 'company' ? 'active' : ''}"><a
			href="${pageContext.request.contextPath}/admin/adminCompanyManage.do">
				<i class="bi bi-building-fill"></i> 기업 관리
		</a></li>

		<li class="${activeMenu == 'job' ? 'active' : ''}"><a
			href="${pageContext.request.contextPath}/admin/adminJobManage.do">
				<i class="bi bi-clipboard-fill"></i> 공고 관리
		</a></li>

		<li class="${activeMenu == 'notice' ? 'active' : ''}"><a
			href="${pageContext.request.contextPath}/admin/adminNoticeManage.do">
				<i class="bi bi-megaphone-fill"></i> 공지사항 관리
		</a></li>

		<li class="${activeMenu == 'inquiry' ? 'active' : ''}"><a
			href="${pageContext.request.contextPath}/admin/adminInquiryManage.do">
				<i class="bi bi-chat-dots-fill"></i> 문의 관리
		</a></li>

		<li class="${activeMenu == 'category' ? 'active' : ''}"><a
			href="${pageContext.request.contextPath}/admin/adminCategoryManage.do"
			class="${activeMenu == 'category' ? 'active' : ''}"> <i
				class="bi bi-folder-fill"></i> 카테고리 관리
		</a></li>

		<li class="logout-item"><a
			href="${pageContext.request.contextPath}/member/logout.do"> <i
				class="bi bi-box-arrow-right"></i> 로그아웃
		</a></li>
	</ul>
</div>