<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<link rel="stylesheet"
      href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@24,400,1,0" />
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/header.css">
<script>
  const contextPath = "${pageContext.request.contextPath}";
  const loginUserNum = "${user_num}";
</script>
<script defer src="${pageContext.request.contextPath}/js/app.js"></script>

<header class="header">
  <div class="header-inner">

    <div class="logo">
      <a href="${pageContext.request.contextPath}/main/main.do">잡아따</a>
    </div>

    <nav class="main-nav">
      <ul>
        <li>
          <a href="${pageContext.request.contextPath}/company/jobList.do"
             class="${activeMenu == 'posting' ? 'active' : ''}">
            채용공고
          </a>
        </li>

        <li>
          <a href="${pageContext.request.contextPath}/inquiry/inquiryList.do"
             class="${activeMenu == 'inquiry' ? 'active' : ''}">
            1:1 문의
          </a>
        </li>

        <li>
          <c:choose>
            <c:when test="${!empty user_num && user_auth == 9}">
              <a href="${pageContext.request.contextPath}/admin/noticeManage.do"
                 class="${activeMenu == 'notice' ? 'active' : ''}">
                공지사항
              </a>
            </c:when>

            <c:otherwise>
              <a href="${pageContext.request.contextPath}/notice/noticeList.do"
                 class="${activeMenu == 'notice' ? 'active' : ''}">
                공지사항
              </a>
            </c:otherwise>
          </c:choose>
        </li>
      </ul>
    </nav>

    <div class="user-menu">

      <c:if test="${empty user_num}">
        <a href="${pageContext.request.contextPath}/member/loginForm.do"
           class="btn btn-outline">
          로그인
        </a>

        <a href="${pageContext.request.contextPath}/member/registerUserForm.do"
           class="btn btn-primary">
          회원가입
        </a>
      </c:if>

      <c:if test="${!empty user_num && user_auth == 2}">
        <span class="user-name">${user_name}님</span>

        <a href="${pageContext.request.contextPath}/myPage/JobSeekerMyPage.do"
           class="btn btn-outline btn-sm">
          마이페이지
        </a>

        <div class="notification-wrap">
        	<c:if test="${!empty user_num}">
				<input type="hidden" id="sessionUserNum" value="${user_num}">
			</c:if>

		  <button type="button" class="notification-btn" id="notificationBtn"
		          aria-label="알림">
		    <span class="material-symbols-outlined">notifications</span>
		
		    <span class="notification-badge" id="notificationBadge">0</span>
		  </button>
		
		  <%@ include file="/WEB-INF/views/common/notificationModal.jsp" %>
		
		</div>

        <a href="${pageContext.request.contextPath}/member/logout.do"
           class="btn btn-secondary btn-sm">
          로그아웃
        </a>
      </c:if>

      <c:if test="${!empty user_num && user_auth == 3}">
        <span class="user-name">${user_name}님</span>

        <a href="${pageContext.request.contextPath}/company/companyMypage.do"
           class="btn btn-outline btn-sm">
          기업관리
        </a>

        <div class="notification-wrap">
	        <c:if test="${!empty user_num}">
				<input type="hidden" id="sessionUserNum" value="${user_num}">
			</c:if>

		  <button type="button" class="notification-btn" id="notificationBtn"
		          aria-label="알림">
		    <span class="material-symbols-outlined">notifications</span>
		
		    <span class="notification-badge" id="notificationBadge">0</span>
		  </button>
		
		  <%@ include file="/WEB-INF/views/common/notificationModal.jsp" %>
		
		</div>

        <a href="${pageContext.request.contextPath}/member/logout.do"
           class="btn btn-secondary btn-sm">
          로그아웃 
        </a>
      </c:if>

      <c:if test="${!empty user_num && user_auth == 9}">
    <span class="user-name">관리자님</span>

    <a href="${pageContext.request.contextPath}/admin/adminMain.do"
       class="btn btn-outline btn-sm">
      관리자
    </a>

    <div class="notification-wrap">

        <input type="hidden"
               id="sessionUserNum"
               value="${user_num}">

        <button type="button"
                class="notification-btn"
                id="notificationBtn"
                aria-label="알림">

            <span class="material-symbols-outlined">
                notifications
            </span>

            <span class="notification-badge"
                  id="notificationBadge">
                0
            </span>
        </button>

        <%@ include file="/WEB-INF/views/common/adminNotificationModal.jsp" %>

    </div>

    <a href="${pageContext.request.contextPath}/member/logout.do"
       class="btn btn-secondary btn-sm">
      로그아웃
    </a>
</c:if>

    </div>
  </div>
</header>