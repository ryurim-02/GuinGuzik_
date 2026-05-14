<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>메인</title>

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet"
href="${pageContext.request.contextPath }/css/style.css"
type="text/css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath }/css/MY.css"
	type="text/css">

</head>

<body>

<div class="page-main">

	<jsp:include page="/WEB-INF/views/common/header.jsp"/>

	<div class="main-container">

		<!-- 검색 영역 -->
		<div class="main-search-box">

			<div class="main-search-title">
				당신에게 딱 맞는 일자리를 찾아보세요
			</div>

			<div class="main-search-sub">
				수많은 채용 공고 중 나에게 맞는 공고를 검색해보세요
			</div>

			<form class="main-search-form"
				  action="${pageContext.request.contextPath}/company/jobList.do"
				  method="get">

				<select name="keyfield"
						class="main-search-select">

					<option value="1">
						제목
					</option>

					<option value="2">
						회사
					</option>

					<option value="3">
						직무
					</option>

					<option value="4">
						지역
					</option>
				</select>

				<input type="text"
					   name="keyword"
					   class="main-search-input"
					   placeholder="검색어를 입력하세요 (회사명, 지역, 직무 등)">

				<input type="submit"
					   class="main-search-btn"
					   value="검색">
			</form>

		</div>

		<!-- 채용 공고 -->
		<div class="main-section-title">

			<span>
				<i class="bi bi-megaphone-fill"></i>
				최신 채용공고
			</span>

			<button type="button"
					class="main-more-btn"
					onclick="location.href='${pageContext.request.contextPath}/company/jobList.do'">

				전체 공고 보기
			</button>

		</div>

		<div class="main-job-list">

    <c:if test="${count == 0}">
        <div class="main-empty-result">
            검색 결과가 없습니다.
        </div>
    </c:if>

    <c:if test="${count > 0}">

        <c:forEach var="job" items="${list}">

            <a href="${pageContext.request.contextPath }/job/jobDetail.do?post_num=${job.post_num}"
            class="main-job-link">
            <div class="main-job-card">

                <div class="main-job-status 
                    ${job.post_status == 'APPROVED'
                        ? 'main-status-open'
                        : 'main-status-close'}">

                    ${job.post_status == 'APPROVED'
                        ? '게시중'
                        : '마감'}
                </div>

                <div class="main-job-title">
                    ${job.post_title}
                </div>

                <div class="main-job-salary">
                    연봉 ${job.post_salary}원
                </div>

                <div class="main-job-info">

                    <i class="bi bi-building"></i>
                    ${job.company_name}

                    &nbsp;&nbsp;

                    <i class="bi bi-geo-alt-fill"></i>
                    ${job.region_name}
                    ${job.region_details_name}

                    &nbsp;&nbsp;

                    <i class="bi bi-briefcase-fill"></i>

                    <c:choose>

                        <c:when test="${job.contract == 'PERMANENT'}">
                            정규직
                        </c:when>

                        <c:when test="${job.contract == 'CONTRACT'}">
                            계약직
                        </c:when>

                        <c:otherwise>
                            아르바이트
                        </c:otherwise>

                    </c:choose>

                </div>

                <div class="main-job-date">
                    ${job.start_date} ~ ${job.end_date}
                </div>

            </div>
            </a>

        </c:forEach>

    </c:if>

</div>
	<c:if test="${count > 0}">
    <div class="main-page-box">
        ${page}
    </div>
	</c:if>
	</div>

	<jsp:include page="/WEB-INF/views/common/footer.jsp"/>

</div>

</body>
</html>