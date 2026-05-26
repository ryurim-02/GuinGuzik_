<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:set var="activeMenu" value="dashboard" scope="request" />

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

						<a class="dashboard-card dashboard-card-link"
							href="${pageContext.request.contextPath}/admin/adminCompanyManage.do?approval_status=승인&company_status=활성">
							<p>기업 회원 수</p>
							<strong>${activeCompanyCount}</strong>
						</a>

						<a class="dashboard-card dashboard-card-link"
							href="${pageContext.request.contextPath}/admin/memberManage.do?user_status=활성">
							<p>구직자 수</p>
							<strong>${activeMemberCount}</strong>
						</a>

						<a class="dashboard-card dashboard-card-link"
							href="${pageContext.request.contextPath}/admin/adminJobManage.do?post_status=전체">
							<p>오늘 등록된 공고</p>
							<strong>${todayJobPostCount}</strong>
						</a>

						<a class="dashboard-card dashboard-card-link"
							href="${pageContext.request.contextPath}/admin/adminJobManage.do?post_status=전체">
							<p>총 공고 수</p>
							<strong>${totalJobPostCount}</strong>
						</a>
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
							<h3>관리 필요 항목</h3>
							<table>
								<tr>
									<th>항목</th>
									<th>건수</th>
									<th>관리</th>
								</tr>
								<tr>
									<td>승인 대기 기업</td>
									<td>${pendingCompanyCount}건</td>
									<td>
										<a href="${pageContext.request.contextPath}/admin/adminCompanyManage.do?approval_status=대기">
											보기
										</a>
									</td>
								</tr>
								<tr>
									<td>삭제 처리 공고</td>
									<td>${deletedJobPostCount}건</td>
									<td>
										<a href="${pageContext.request.contextPath}/admin/adminJobManage.do?post_status=삭제">
											보기
										</a>
									</td>
								</tr>
								<tr>
									<td>신고 접수 공고</td>
									<td>${pendingJobReportCount}건</td>
									<td>
										<a href="${pageContext.request.contextPath}/admin/adminJobManage.do?post_status=신고됨">
											보기
										</a>
									</td>
								</tr>
								<tr>
									<td>미답변 문의</td>
									<td>0건</td>
									<td>
										<a href="#">보기</a>
									</td>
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