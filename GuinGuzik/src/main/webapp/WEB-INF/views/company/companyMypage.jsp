<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>잡아따 - 기업 마이페이지</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/MY.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/common/header.jsp" />

<div class="page-wrap">
    <c:set var="menu" value="home" scope="request"/>
    <jsp:include page="companySidebar.jsp" />

    <div class="content-area">

        <div class="myjob-header">
            <div class="myjob-title">
                <i class="bi bi-house-door"></i>
                기업 마이페이지
            </div>
        </div>

        <!-- 통계 카드 -->
        <div class="status-wrap">

            <div class="status-card">
                <div class="status-icon">📋</div>
                <div class="status-number">${postCount}</div>
                <div class="status-title">등록 공고</div>
            </div>

            <div class="status-card">
                <div class="status-icon">👥</div>
                <div class="status-number">${applicantCount}</div>
                <div class="status-title">총 지원자</div>
            </div>

            <div class="status-card">
                <div class="status-icon">🔔</div>
                <div class="status-number ${alarmCount > 0 ? 'text-danger' : ''}">${alarmCount}</div>
                <div class="status-title">미확인 알림</div>
            </div>

        </div>

        <!-- 기업 정보 -->
        <div class="info-card">

            <div class="info-title">
                <i class="bi bi-gear-fill"></i> 기업 정보
            </div>

            <div class="row">

                <div class="col-md-6 mb-4">
                    <label class="form-label">회사명</label>
                    <div class="info-value">${company.company_name}</div>
                </div>

                <div class="col-md-6 mb-4">
                    <label class="form-label">대표자명</label>
                    <div class="info-value">${company.ceo_name}</div>
                </div>

                <div class="col-md-6 mb-4">
                    <label class="form-label">회사 주소</label>
                    <div class="info-value">
                        <c:if test="${not empty company.company_zipcode}">
                            (${company.company_zipcode})
                        </c:if>
                        ${company.company_addr1}
                        <c:if test="${not empty company.company_addr2}">
                            ${company.company_addr2}
                        </c:if>
                    </div>
                </div>

                <div class="col-md-6 mb-4">
                    <label class="form-label">담당자명</label>
                    <div class="info-value">${company.rep_name}</div>
                </div>

            </div>

            <div class="btn-area">
                <button type="button" class="btn-save"
                        onclick="location.href='${pageContext.request.contextPath}/company/companyModifyForm.do'">
                    <i class="bi bi-pencil"></i> 수정하기
                </button>
            </div>

        </div>

    </div><%-- /content-area --%>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />
</body>
</html>
