<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="stylesheet" href="${pageContext.request.contextPath }/css/companysidebar.css">
</head>

<%-- 승인 상태 변수 세팅 --%>
<c:set var="approval"     value="${sessionScope.approval_status}" />
<c:set var="approvedOnce" value="${sessionScope.approved_once}" />

<%--
  canGeneral : 승인/Y 또는 반려/Y → 공고등록 제외 일반 메뉴
  canPost    : 승인/Y 만            → 공고등록
  canModify  : 반려/N 또는 승인/Y   → 정보수정
--%>
<c:set var="canGeneral" value="${(approval == '승인' and approvedOnce == 'Y') or (approval == '반려' and approvedOnce == 'Y') or (approval == '대기' and approvedOnce == 'Y')}" />
<c:set var="canPost"    value="${approval == '승인' and approvedOnce == 'Y'}" />
<c:set var="canModify"  value="${(approval == '반려' and approvedOnce == 'N') or (approval == '승인' and approvedOnce == 'Y')}" />

<div class="sidebar">

    <div class="company-profile">
        <img src="${pageContext.request.contextPath}/images/company.png">
        <div class="company-name">${sessionScope.user_name}</div>
        <div class="company-role">기업회원</div>
        <%-- 승인 상태 배지 --%>
        <c:choose>
            <c:when test="${approval == '대기' and approvedOnce == 'N'}">
                <div class="approval-badge badge-pending">승인 대기중</div>
            </c:when>
            <c:when test="${approval == '대기' and approvedOnce == 'Y'}">
                <div class="approval-badge badge-pending">수정 검토중</div>
            </c:when>
            <c:when test="${approval == '반려' and approvedOnce == 'N'}">
                <div class="approval-badge badge-rejected">반려됨 (정보수정 후 재신청)</div>
            </c:when>
            <c:when test="${approval == '반려' and approvedOnce == 'Y'}">
                <div class="approval-badge badge-rejected">수정 반려됨</div>
            </c:when>
        </c:choose>
    </div>

    <hr>

    <ul class="sidebar-menu">

        <%-- 기업 홈: 항상 접근 가능 --%>
        <li>
            <a href="${pageContext.request.contextPath}/company/companyMypage.do"
               class="${menu == 'home' ? 'active' : ''}">
                <i class="bi bi-house-door-fill"></i>
                기업 홈
            </a>
        </li>

        <%-- 공고 등록: 승인/Y 만 --%>
        <li>
            <c:choose>
                <c:when test="${canPost}">
                    <a href="${pageContext.request.contextPath}/company/jobPostForm.do"
                       class="${menu == 'jobpost' ? 'active' : ''}">
                        <i class="bi bi-file-earmark-text-fill"></i>
                        공고 등록
                    </a>
                </c:when>
                <c:otherwise>
                    <a class="menu-disabled" title="승인된 기업만 이용 가능합니다">
                        <i class="bi bi-file-earmark-text-fill"></i>
                        공고 등록
                        <i class="bi bi-lock-fill lock-icon"></i>
                    </a>
                </c:otherwise>
            </c:choose>
        </li>

        <%-- 공고 관리: 승인/Y 또는 반려/Y --%>
        <li>
            <c:choose>
                <c:when test="${canGeneral}">
                    <a href="${pageContext.request.contextPath}/company/jobManageList.do"
                       class="${menu == 'postmanage' ? 'active' : ''}">
                        <i class="bi bi-clipboard-check-fill"></i>
                        공고 관리
                    </a>
                </c:when>
                <c:otherwise>
                    <a class="menu-disabled" title="승인 후 이용 가능합니다">
                        <i class="bi bi-clipboard-check-fill"></i>
                        공고 관리
                        <i class="bi bi-lock-fill lock-icon"></i>
                    </a>
                </c:otherwise>
            </c:choose>
        </li>

        <%-- 지원자 관리: 승인/Y 또는 반려/Y --%>
        <li>
            <c:choose>
                <c:when test="${canGeneral}">
                    <a href="${pageContext.request.contextPath}/apply/applyList.do"
                       class="${menu == 'applymanage' ? 'active' : ''}">
                        <i class="bi bi-people-fill"></i>
                        지원자 관리
                    </a>
                </c:when>
                <c:otherwise>
                    <a class="menu-disabled" title="승인 후 이용 가능합니다">
                        <i class="bi bi-people-fill"></i>
                        지원자 관리
                        <i class="bi bi-lock-fill lock-icon"></i>
                    </a>
                </c:otherwise>
            </c:choose>
        </li>

        <%-- 구직자 검색: 승인/Y 또는 반려/Y --%>
        <li>
            <c:choose>
                <c:when test="${canGeneral}">
                    <a href="${pageContext.request.contextPath}/company/userSearch.do"
                       class="${menu == 'search' ? 'active' : ''}">
                        <i class="bi bi-search"></i>
                        구직자 검색
                    </a>
                </c:when>
                <c:otherwise>
                    <a class="menu-disabled" title="승인 후 이용 가능합니다">
                        <i class="bi bi-search"></i>
                        구직자 검색
                        <i class="bi bi-lock-fill lock-icon"></i>
                    </a>
                </c:otherwise>
            </c:choose>
        </li>

        <%-- 문의하기: 승인/Y 또는 반려/Y --%>
        <li>
            <c:choose>
                <c:when test="${canGeneral}">
                    <a href="${pageContext.request.contextPath}/company/companyInquiryList.do"
                       class="${menu == 'chat' ? 'active' : ''}">
                        <i class="bi bi-chat-dots"></i>
                        문의하기
                    </a>
                </c:when>
                <c:otherwise>
                    <a class="menu-disabled" title="승인 후 이용 가능합니다">
                        <i class="bi bi-chat-dots"></i>
                        문의하기
                        <i class="bi bi-lock-fill lock-icon"></i>
                    </a>
                </c:otherwise>
            </c:choose>
        </li>

        <%-- 로그아웃: 항상 --%>
        <li>
            <a href="${pageContext.request.contextPath}/member/logout.do"
               class="logout ${menu == 'logout' ? 'active' : ''}">
                <i class="bi bi-box-arrow-right"></i>
                로그아웃
            </a>
        </li>

    </ul>
</div>
</html>
