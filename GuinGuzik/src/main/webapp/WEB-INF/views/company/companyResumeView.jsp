<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>잡아따 - 이력서 열람</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/MY.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/common/header.jsp" />

<div class="page-wrap">
    <c:set var="menu" value="applicant" scope="request"/>
    <jsp:include page="companySidebar.jsp" />

    <div class="content-area">

        <!-- 헤더 -->
        <div class="myjob-header">
            <div class="myjob-title">
                <i class="bi bi-file-earmark-person"></i>
                이력서 열람
            </div>
            <a href="${pageContext.request.contextPath}/apply/applyList.do" class="btn-edit">
                <i class="bi bi-arrow-left"></i> 목록으로
            </a>
        </div>

        <!-- 이력서 카드 -->
        <div class="resume-view-wrap">

            <!-- 기본 정보 -->
            <div class="resume-section">
                <div class="resume-section-title">
                    <i class="bi bi-person-circle"></i> 기본 정보
                </div>
                <div class="resume-field-grid">
                    <div class="resume-field">
                        <span class="resume-field-label">이력서 제목</span>
                        <span class="resume-field-value resume-main-title">${resume.resume_title}</span>
                    </div>
                    <div class="resume-field">
                        <span class="resume-field-label">학력</span>
                        <span class="resume-field-value">${resume.resume_education}</span>
                    </div>
                    <div class="resume-field">
                        <span class="resume-field-label">보유 기술</span>
                        <span class="resume-field-value">
                            <c:choose>
                                <c:when test="${not empty resume.resume_skill}">
                                    ${resume.resume_skill}
                                </c:when>
                                <c:otherwise><span class="resume-empty">미입력</span></c:otherwise>
                            </c:choose>
                        </span>
                    </div>
                    <div class="resume-field">
                        <span class="resume-field-label">작성일</span>
                        <span class="resume-field-value">
                            <fmt:formatDate value="${resume.resume_created_at}" pattern="yyyy-MM-dd"/>
                        </span>
                    </div>
                </div>
            </div>

            <!-- 자기소개 -->
            <div class="resume-section">
                <div class="resume-section-title">
                    <i class="bi bi-chat-left-text"></i> 자기소개
                </div>
                <div class="resume-introduce">
                    <c:choose>
                        <c:when test="${not empty resume.resume_introduce}">
                            ${resume.resume_introduce}
                        </c:when>
                        <c:otherwise><span class="resume-empty">자기소개가 없습니다.</span></c:otherwise>
                    </c:choose>
                </div>
            </div>

            <!-- 경력 사항 -->
            <div class="resume-section">
                <div class="resume-section-title">
                    <i class="bi bi-briefcase"></i> 경력 사항
                </div>
                <c:choose>
                    <c:when test="${empty resume.careerList}">
                        <div class="resume-empty-block">
                            <i class="bi bi-inbox"></i>
                            등록된 경력이 없습니다.
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="career-list">
                            <c:forEach var="career" items="${resume.careerList}">
                            <div class="career-item">
                                <div class="career-header">
                                    <span class="career-company">${career.company_name}</span>
                                    <span class="career-period">
                                        <fmt:formatDate value="${career.start_date}" pattern="yyyy.MM"/>
                                        ~
                                        <c:choose>
                                            <c:when test="${not empty career.end_date}">
                                                <fmt:formatDate value="${career.end_date}" pattern="yyyy.MM"/>
                                            </c:when>
                                            <c:otherwise>현재</c:otherwise>
                                        </c:choose>
                                    </span>
                                </div>
                                <c:if test="${not empty career.job_desc}">
                                    <div class="career-desc">${career.job_desc}</div>
                                </c:if>
                            </div>
                            </c:forEach>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>

        </div><%-- /resume-view-wrap --%>

    </div><%-- /content-area --%>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />
</body>
</html>
