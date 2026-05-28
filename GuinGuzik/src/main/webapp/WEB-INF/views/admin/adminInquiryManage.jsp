<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt"%>

<c:set var="activeMenu" value="inquiry" scope="request" />

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>관리자 문의 관리</title>

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/header.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/footer.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/adminsidebar.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/adminMain.css">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">

<style>
.admin-inquiry-table {
	width: 100%;
	border-collapse: collapse;
	background: #fff;
	border-radius: 14px;
	overflow: hidden;
	box-shadow: 0 6px 18px rgba(0, 0, 0, 0.06);
}

.admin-inquiry-table th {
	background: #f8fafc;
	color: #111827;
	font-size: 14px;
	font-weight: 700;
	padding: 16px 10px;
	border-bottom: 1px solid #dbe3ef;
	text-align: center;
}

.admin-inquiry-table td {
	text-align: center;
	padding: 16px 10px;
	border-bottom: 1px solid #edf0f5;
	color: #222;
	font-size: 14px;
	background: #fff;
}

.admin-inquiry-table tbody tr:hover td {
	background: #f9fbff;
}

.admin-inquiry-table .title {
	text-align: center;
	font-weight: 600;
}

.status-pending {
	color: #f59e0b;
	font-weight: 700;
}

.status-complete {
	color: #22c55e;
	font-weight: 700;
}

.admin-pagination {
	margin-top: 24px;
	display: flex;
	justify-content: center;
	gap: 8px;
}

.admin-pagination a, .admin-pagination span {
	min-width: 34px;
	height: 34px;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	border-radius: 8px;
	text-decoration: none;
	font-weight: 700;
	font-size: 14px;
	box-sizing: border-box;
}

.admin-pagination a {
	background: #fff;
	color: #111827;
	border: 1px solid #d1d5db;
}

.admin-pagination .active {
	background: #2563eb;
	color: #fff;
	border: 1px solid #2563eb;
}

.admin-pagination .disabled {
	background: #f1f5f9;
	color: #9ca3af;
	border: 1px solid #e5e7eb;
}

.status-sort-link {
	color: #111827;
	text-decoration: none;
	font-weight: 700;
}

.status-sort-link:hover {
	color: #2563eb;
}
.admin-inquiry-table {
	width: 100%;
	table-layout: fixed;
	border-collapse: collapse;
	background: #fff;
	border-radius: 14px;
	overflow: hidden;
	box-shadow: 0 6px 18px rgba(0, 0, 0, 0.06);
}

.admin-inquiry-table th:nth-child(1),
.admin-inquiry-table td:nth-child(1) {
	width: 10%;
}

.admin-inquiry-table th:nth-child(2),
.admin-inquiry-table td:nth-child(2) {
	width: 34%;
}

.admin-inquiry-table th:nth-child(3),
.admin-inquiry-table td:nth-child(3) {
	width: 20%;
}

.admin-inquiry-table th:nth-child(4),
.admin-inquiry-table td:nth-child(4) {
	width: 18%;
}

.admin-inquiry-table th:nth-child(5),
.admin-inquiry-table td:nth-child(5) {
	width: 18%;
}
.admin-inquiry-table .title {
	text-align: center;
	font-weight: 600;
	white-space: nowrap;
	overflow: hidden;
	text-overflow: ellipsis;
}
.status-pending,
.status-complete {
	display: inline-block;
	min-width: 70px;
	text-align: center;
}
</style>
</head>

<body>
	<div class="page-wrapper">

		<jsp:include page="/WEB-INF/views/common/header.jsp" />

		<main class="admin-main-page">
			<div class="admin-layout">

				<jsp:include page="/WEB-INF/views/admin/adminSidebar.jsp" />

				<section class="admin-content">
					<h2>
						<i class="bi bi-chat-dots-fill"></i> 문의 관리
					</h2>

					<table class="admin-inquiry-table">
						<thead>
							<tr>
								<th>번호</th>
								<th>제목</th>
								<th>작성자</th>
								<th>작성일</th>
								<c:url var="statusSortUrl" value="/admin/adminInquiryManage.do">
									<c:param name="pageNum" value="1" />
									<c:param name="statusSort" value="${nextStatusSort}" />
								</c:url>

								<th><a href="${statusSortUrl}" class="status-sort-link">
										상태 <c:choose>
											<c:when test="${statusSort == 'pending'}">▲</c:when>
											<c:when test="${statusSort == 'complete'}">▼</c:when>
										</c:choose>
								</a></th>
							</tr>
						</thead>

						<tbody>
							<c:if test="${empty list}">
								<tr>
									<td colspan="5">등록된 문의가 없습니다.</td>
								</tr>
							</c:if>

							<c:forEach var="inquiry" items="${list}">
								<tr style="cursor: pointer"
									onclick="goInquiryAnswer(${inquiry.inq_no})">
									<td>${inquiry.inq_no}</td>

									<td class="title">${inquiry.inq_title}</td>

									<td>${inquiry.user_name}<br> <span
										style="font-size: 12px; color: #94a3b8;">회원번호
											${inquiry.user_num}</span>
									</td>

									<td><fmt:formatDate value="${inquiry.inq_created_at}"
											pattern="yyyy.MM.dd" /></td>

									<td><c:choose>
											<c:when test="${inquiry.inq_status == 'PENDING'}">
												<span class="status-pending">답변대기</span>
											</c:when>

											<c:when test="${inquiry.inq_status == 'COMPLETE'}">
												<span class="status-complete">답변완료</span>
											</c:when>

											<c:otherwise>
												${inquiry.inq_status}
											</c:otherwise>
										</c:choose></td>
								</tr>
							</c:forEach>
						</tbody>
					</table>

					<div class="admin-pagination">
						<c:choose>
							<c:when test="${pageNum > 1}">
								<c:url var="prevUrl" value="/admin/adminInquiryManage.do">
									<c:param name="pageNum" value="${pageNum - 1}" />
									<c:if test="${not empty statusSort}">
										<c:param name="statusSort" value="${statusSort}" />
									</c:if>
								</c:url>

								<a href="${prevUrl}">&lt;</a>
							</c:when>
							<c:otherwise>
								<span class="disabled">&lt;</span>
							</c:otherwise>
						</c:choose>

						<c:forEach var="i" begin="1" end="${pageCount}">
							<c:choose>
								<c:when test="${i == pageNum}">
									<span class="active">${i}</span>
								</c:when>
								<c:otherwise>
									<c:url var="pageUrl" value="/admin/adminInquiryManage.do">
										<c:param name="pageNum" value="${i}" />
										<c:if test="${not empty statusSort}">
											<c:param name="statusSort" value="${statusSort}" />
										</c:if>
									</c:url>

									<a href="${pageUrl}">${i}</a>
								</c:otherwise>
							</c:choose>
						</c:forEach>

						<c:choose>
							<c:when test="${pageNum < pageCount}">
								<c:url var="nextUrl" value="/admin/adminInquiryManage.do">
									<c:param name="pageNum" value="${pageNum + 1}" />
									<c:if test="${not empty statusSort}">
										<c:param name="statusSort" value="${statusSort}" />
									</c:if>
								</c:url>

								<a href="${nextUrl}">&gt;</a>
							</c:when>
							<c:otherwise>
								<span class="disabled">&gt;</span>
							</c:otherwise>
						</c:choose>
					</div>

				</section>

			</div>
		</main>

		<jsp:include page="/WEB-INF/views/common/footer.jsp" />

	</div>
	<script>
function goInquiryAnswer(inq_no) {
	const scrollY = window.scrollY;

	location.href =
		'${pageContext.request.contextPath}/admin/adminInquiryAnswerForm.do?inq_no='
		+ inq_no
		+ '&pageNum=${pageNum}'
		+ '&statusSort=${statusSort}'
		+ '&scrollY=' + scrollY;
}

window.onload = function() {
	const params = new URLSearchParams(location.search);
	const scrollY = params.get('scrollY');

	if (scrollY != null && scrollY !== '') {
		window.scrollTo(0, parseInt(scrollY));
	}
};
</script>
</body>
</html>