<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<%
request.setAttribute("activeMenu", "company");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>기업 관리</title>

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/style.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/header.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/footer.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/adminsidebar.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/adminCompany.css">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

</head>

<body>
	<div class="page-wrapper">

		<jsp:include page="/WEB-INF/views/common/header.jsp" />

		<main class="admin-main-page">
			<div class="admin-layout">

				<jsp:include page="/WEB-INF/views/admin/adminSidebar.jsp" />

				<div class="company-main">

					<h2>
						<i class="bi bi-building-fill"></i>기업 관리
					</h2>

					<div class="company-tab">
						<a href="adminCompanyManage.do?approval_status=대기"
							class="${approval_status == '대기' ? 'active' : ''}">가입 신청</a> <a
							href="adminCompanyManage.do?approval_status=승인"
							class="${approval_status == '승인' ? 'active' : ''}">승인된 기업</a> <a
							href="adminCompanyManage.do?approval_status=반려"
							class="${approval_status == '반려' ? 'active' : ''}">반려된 기업</a>
					</div>

					<form action="adminCompanyManage.do" method="get"
						class="company-search-form">
						<input type="hidden" name="approval_status"
							value="${approval_status}"> <select name="keyfield">
							<option value="company_name">회사명</option>
							<option value="rep_name">담당자명</option>
							<option value="biz_reg_no">사업자등록번호</option>
							<option value="ceo_name">대표자명</option>
						</select> <input type="search" name="keyword" value="${param.keyword}"
							placeholder="검색어 입력">

						<button type="submit">검색</button>
					</form>

					<div class="company-table-box">
						<table class="company-table">
							<tr>
								<th>회사명</th>
								<th>담당자</th>
								<th>대표자</th>
								<th>사업자번호</th>
								<th>가입일</th>
								<th>상태</th>
								<th>관리</th>
							</tr>

							<c:if test="${count == 0}">
								<tr>
									<td colspan="7">표시할 기업이 없습니다.</td>
								</tr>
							</c:if>

							<c:forEach var="company" items="${list}">
								<tr>
									<td>${company.company_name}</td>
									<td>${company.rep_name}</td>
									<td>${company.ceo_name}</td>
									<td>${company.biz_reg_no}</td>
									<td>${company.company_created_at}</td>

									<td><c:if test="${company.approval_status == '대기'}">
											<span class="status pending">대기</span>
										</c:if> <c:if test="${company.approval_status == '승인'}">
											<span class="status approved">승인</span>
										</c:if> <c:if test="${company.approval_status == '반려'}">
											<span class="status rejected">반려</span>
										</c:if></td>

									<td><c:if test="${approval_status == '대기'}">
											<input type="button" value="승인" class="approve-btn"
												onclick="location.href='adminCompanyApproval.do?company_num=${company.user_num}&approval_status=승인'">

											<input type="button" value="반려" class="reject-btn"
												onclick="location.href='adminCompanyApproval.do?company_num=${company.user_num}&approval_status=반려'">
										</c:if> <c:if test="${approval_status != '대기'}">
											<input type="button" value="상세" class="detail-btn">
										</c:if></td>
								</tr>
							</c:forEach>
						</table>
					</div>

					<div class="page-btn-box">

						<c:choose>
							<c:when test="${pageNum > 1}">
								<a class="page-btn"
									href="${pageContext.request.contextPath}/admin/adminCompanyManage.do?pageNum=${pageNum - 1}&approval_status=${approval_status}&keyfield=${keyfield}&keyword=${keyword}">
									&lt; </a>
							</c:when>
							<c:otherwise>
								<a class="page-btn" href="#" onclick="return false;">&lt;</a>
							</c:otherwise>
						</c:choose>

						<c:forEach var="i" begin="1" end="${totalPage}">
							<a class="page-btn ${i == pageNum ? 'current' : ''}"
								href="${pageContext.request.contextPath}/admin/adminCompanyManage.do?pageNum=${i}&approval_status=${approval_status}&keyfield=${keyfield}&keyword=${keyword}">
								${i} </a>
						</c:forEach>

						<c:choose>
							<c:when test="${pageNum < totalPage}">
								<a class="page-btn"
									href="${pageContext.request.contextPath}/admin/adminCompanyManage.do?pageNum=${pageNum + 1}&approval_status=${approval_status}&keyfield=${keyfield}&keyword=${keyword}">
									&gt; </a>
							</c:when>
							<c:otherwise>
								<a class="page-btn" href="#" onclick="return false;">&gt;</a>
							</c:otherwise>
						</c:choose>

					</div>

				</div>
			</div>
		</main>

		<jsp:include page="/WEB-INF/views/common/footer.jsp" />

	</div>
</body>
</html>