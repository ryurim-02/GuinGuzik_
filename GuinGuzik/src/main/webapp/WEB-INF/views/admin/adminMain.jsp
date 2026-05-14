<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:set var="activeMenu" value="dashboard" />

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>관리자 대시보드</title>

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
</head>
<body>

	<div class="page-wrapper">

		<jsp:include page="/WEB-INF/views/common/header.jsp" />

		<main class="admin-main-page">
			<div class="admin-layout">

				<jsp:include page="/WEB-INF/views/admin/adminSidebar.jsp" />

				<section class="admin-content">
					<h2>
						<i class="bi bi-bar-chart-fill"></i> 관리자 대시보드
					</h2>

					<div class="dashboard-cards">
						<div class="dashboard-card">
							<p>기업 회원 수</p>
							<strong>24</strong>
						</div>

						<div class="dashboard-card">
							<p>구직자 수</p>
							<strong>156</strong>
						</div>

						<div class="dashboard-card">
							<p>오늘 등록된 공고</p>
							<strong>7</strong>
						</div>

						<div class="dashboard-card">
							<p>총 공고 수</p>
							<strong>89</strong>
						</div>
					</div>

					<div class="dashboard-row">
						<div class="dashboard-box">
							<h3>최근 가입 회원</h3>
							<table>
								<tr>
									<th>이름</th>
									<th>유형</th>
									<th>가입일</th>
								</tr>
								<tr>
									<td>김구직</td>
									<td>구직자</td>
									<td>04.22</td>
								</tr>
								<tr>
									<td>(주)좋은회사</td>
									<td>기업</td>
									<td>04.21</td>
								</tr>
							</table>
						</div>

						<div class="dashboard-box">
							<h3>승인 대기</h3>
							<table>
								<tr>
									<th>항목</th>
									<th>대기 수</th>
									<th>관리</th>
								</tr>
								<tr>
									<td>기업 가입 신청</td>
									<td>3건</td>
									<td><a href="#">보기</a></td>
								</tr>
								<tr>
									<td>공고 승인 대기</td>
									<td>5건</td>
									<td><a href="#">보기</a></td>
								</tr>
								<tr>
									<td>답변 대기 문의</td>
									<td>2건</td>
									<td><a href="#">보기</a></td>
								</tr>
							</table>
						</div>
					</div>

				</section>

			</div>
		</main>

		<jsp:include page="/WEB-INF/views/common/footer.jsp" />

	</div>

</body>
</html>