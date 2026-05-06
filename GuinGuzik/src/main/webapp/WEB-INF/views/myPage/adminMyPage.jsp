<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>잡아따 - 관리자</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/MB.css" type="text/css">
</head>
<body>

	<!-- ── 헤더 ── -->
	<header class="header">
		<div class="header-logo">잡아따</div>
		<nav class="header-nav">
			<a href="#">채용공고</a> <a href="#">1:1 문의</a> <a href="#">공지사항</a>
		</nav>
		<div class="header-right">
			<span>관리자님</span>
			<button class="btn-admin" onclick="location.href='#'">관리자</button>
			<button class="btn-logout" onclick="location.href='logout.do'">로그아웃</button>
		</div>
	</header>

	<!-- ── 본문 ── -->
	<div class="layout">

		<!-- 사이드바 -->
		<aside class="sidebar">
			<div class="sidebar-profile">
				<div class="sidebar-avatar">
					<svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
          <path
							d="M12 12c2.7 0 4.8-2.1 4.8-4.8S14.7 2.4 12 2.4 7.2 4.5 7.2 7.2 9.3 12 12 12zm0 2.4c-3.2 0-9.6 1.6-9.6 4.8v2.4h19.2v-2.4c0-3.2-6.4-4.8-9.6-4.8z" />
        </svg>
				</div>
				<div class="sidebar-name">관리자</div>
				<div class="sidebar-role">ADMIN</div>
			</div>
			<ul class="sidebar-menu">
				<li class="active"><a href="#"><span class="icon">📊</span>
						대시보드</a></li>
				<li><a href="#"><span class="icon">👥</span> 회원 관리</a></li>
				<li><a href="#"><span class="icon">🏢</span> 기업 관리</a></li>
				<li><a href="#"><span class="icon">📋</span> 공고 관리</a></li>
				<li><a href="#"><span class="icon">📢</span> 공지사항 관리</a></li>
				<li><a href="#"><span class="icon">💬</span> 문의 관리</a></li>
				<li><a href="#"><span class="icon">🏷️</span> 카테고리 관리</a></li>
				<li class="danger"><a href="logout.do"><span class="icon">🚪</span>
						로그아웃</a></li>
			</ul>
		</aside>

		<!-- 메인 -->
		<main class="main-content">
			<div class="page-title">관리자 대시보드</div>

			<!-- 통계 카드 -->
			<div class="stats-grid">
				<div class="stat-card">
					<div class="stat-number">${totalCompany != null ? totalCompany : 24}</div>
					<div class="stat-label">
						<span class="icon">🏢</span> 기업 회원 수
					</div>
				</div>
				<div class="stat-card">
					<div class="stat-number">${totalJobseeker != null ? totalJobseeker : 156}</div>
					<div class="stat-label">
						<span class="icon">👤</span> 구직자 수
					</div>
				</div>
				<div class="stat-card">
					<div class="stat-number">${todayJobPost != null ? todayJobPost : 7}</div>
					<div class="stat-label">
						<span class="icon">📋</span> 오늘 등록된 공고
					</div>
				</div>
				<div class="stat-card">
					<div class="stat-number">${totalJobPost != null ? totalJobPost : 89}</div>
					<div class="stat-label">
						<span class="icon">📋</span> 총 공고 수
					</div>
				</div>
			</div>

			<!-- 하단 2열 -->
			<div class="bottom-grid">

				<!-- 최근 가입 회원 -->
				<div class="panel">
					<div class="panel-header">
						<span class="icon">👥</span> 최근 가입 회원
					</div>
					<table>
						<thead>
							<tr>
								<th>이름</th>
								<th>유형</th>
								<th>가입일</th>
							</tr>
						</thead>
						<tbody>
							<c:choose>
								<c:when test="${not empty recentMembers}">
									<c:forEach var="m" items="${recentMembers}">
										<tr>
											<td>${m.name}</td>
											<td>${m.type}</td>
											<td>${m.reg_date}</td>
										</tr>
									</c:forEach>
								</c:when>
								<c:otherwise>
									<!-- 더미 데이터 (EL 변수 없을 때 표시) -->
									<tr>
										<td>김구직</td>
										<td>구직자</td>
										<td>04.22</td>
									</tr>
									<tr>
										<td>(주)홍은회사</td>
										<td>기업</td>
										<td>04.21</td>
									</tr>
									<tr>
										<td>홍길동</td>
										<td>구직자</td>
										<td>04.20</td>
									</tr>
								</c:otherwise>
							</c:choose>
						</tbody>
					</table>
				</div>

				<!-- 승인 대기 -->
				<div class="panel">
					<div class="panel-header">
						<span class="icon">⏳</span> 승인 대기
					</div>
					<div class="approval-list">
						<div class="approval-item">
							<span class="approval-item-name">가입 승인 신청</span>
							<div class="approval-item-right">
								<span class="badge">${pendingJoin != null ? pendingJoin : 9}건</span>
								<button class="btn-view" onclick="location.href='#'">보기</button>
							</div>
						</div>
						<div class="approval-item">
							<span class="approval-item-name">공고 승인 대기</span>
							<div class="approval-item-right">
								<span class="badge">${pendingPost != null ? pendingPost : 5}건</span>
								<button class="btn-view" onclick="location.href='#'">보기</button>
							</div>
						</div>
						<div class="approval-item">
							<span class="approval-item-name">답변 대기 문의</span>
							<div class="approval-item-right">
								<span class="badge">${pendingQna != null ? pendingQna : 2}건</span>
								<button class="btn-view" onclick="location.href='#'">보기</button>
							</div>
						</div>
					</div>
				</div>

			</div>
			<!-- /bottom-grid -->
		</main>
	</div>

	<!-- ── 푸터 ── -->
	<footer class="footer">
		<div>
			<span class="footer-logo">잡아따</span> <span style="margin-left: 8px;">구직자와
				기업을 연결하는 채용 플랫폼</span>
		</div>
		<div class="footer-links">
			<a href="#">이용약관</a> <a href="#">개인정보처리방침</a> <a href="#">고객센터</a>
		</div>
		<div>© 2026 잡아따(JobAdda). All Rights Reserved.</div>
	</footer>

</body>
</html>
