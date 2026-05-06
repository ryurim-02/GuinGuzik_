<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>잡아따 - 관리자</title>
<style>
* {
	box-sizing: border-box;
	margin: 0;
	padding: 0;
}

body {
	font-family: 'Malgun Gothic', '맑은 고딕', sans-serif;
	background: #f4f6f9;
	color: #333;
	font-size: 14px;
}

a {
	text-decoration: none;
	color: inherit;
}

/* ── 헤더 ── */
.header {
	background: #fff;
	border-bottom: 1px solid #e0e0e0;
	height: 52px;
	display: flex;
	align-items: center;
	padding: 0 32px;
	position: fixed;
	top: 0;
	left: 0;
	right: 0;
	z-index: 100;
}

.header-logo {
	font-size: 20px;
	font-weight: 700;
	color: #2c5fff;
	margin-right: 48px;
	letter-spacing: -0.5px;
}

.header-nav {
	display: flex;
	gap: 32px;
	flex: 1;
}

.header-nav a {
	font-size: 14px;
	color: #444;
	font-weight: 500;
	padding: 4px 0;
}

.header-nav a:hover {
	color: #2c5fff;
}

.header-right {
	display: flex;
	align-items: center;
	gap: 12px;
}

.header-right span {
	font-size: 14px;
	color: #555;
}

.btn-admin {
	background: #2c5fff;
	color: #fff;
	border: none;
	border-radius: 4px;
	padding: 6px 14px;
	font-size: 13px;
	cursor: pointer;
	font-family: inherit;
}

.btn-logout {
	background: #fff;
	color: #555;
	border: 1px solid #ccc;
	border-radius: 4px;
	padding: 6px 14px;
	font-size: 13px;
	cursor: pointer;
	font-family: inherit;
}

.btn-logout:hover {
	background: #f0f0f0;
}

/* ── 레이아웃 ── */
.layout {
	display: flex;
	margin-top: 52px;
	min-height: calc(100vh - 52px - 48px);
}

/* ── 사이드바 ── */
.sidebar {
	width: 160px;
	background: #fff;
	border-right: 1px solid #e8e8e8;
	padding: 24px 0;
	flex-shrink: 0;
}

.sidebar-profile {
	text-align: center;
	padding: 0 16px 20px;
	border-bottom: 1px solid #f0f0f0;
	margin-bottom: 8px;
}

.sidebar-avatar {
	width: 56px;
	height: 56px;
	border-radius: 50%;
	background: #e8edff;
	display: flex;
	align-items: center;
	justify-content: center;
	margin: 0 auto 10px;
}

.sidebar-avatar svg {
	width: 28px;
	height: 28px;
	fill: #2c5fff;
}

.sidebar-name {
	font-size: 15px;
	font-weight: 700;
	color: #222;
}

.sidebar-role {
	font-size: 12px;
	color: #999;
	margin-top: 2px;
}

.sidebar-menu {
	list-style: none;
}

.sidebar-menu li a {
	display: flex;
	align-items: center;
	gap: 8px;
	padding: 10px 20px;
	font-size: 13px;
	color: #555;
	border-left: 3px solid transparent;
	transition: all 0.15s;
}

.sidebar-menu li a:hover, .sidebar-menu li.active a {
	background: #f0f4ff;
	color: #2c5fff;
	border-left-color: #2c5fff;
}

.sidebar-menu li a .icon {
	font-size: 15px;
	width: 18px;
	text-align: center;
}

.sidebar-menu li.danger a {
	color: #e03c3c;
}

.sidebar-menu li.danger a:hover {
	background: #fff5f5;
	border-left-color: #e03c3c;
}

/* ── 메인 콘텐츠 ── */
.main-content {
	flex: 1;
	padding: 28px 28px;
	overflow-y: auto;
}

.page-title {
	font-size: 18px;
	font-weight: 700;
	color: #222;
	margin-bottom: 20px;
}

/* ── 통계 카드 ── */
.stats-grid {
	display: grid;
	grid-template-columns: repeat(4, 1fr);
	gap: 14px;
	margin-bottom: 24px;
}

.stat-card {
	background: #fff;
	border: 1px solid #e8e8e8;
	border-radius: 8px;
	padding: 20px 20px 16px;
	text-align: center;
}

.stat-number {
	font-size: 28px;
	font-weight: 700;
	color: #2c5fff;
	line-height: 1;
	margin-bottom: 8px;
}

.stat-label {
	font-size: 12px;
	color: #888;
	display: flex;
	align-items: center;
	justify-content: center;
	gap: 4px;
}

.stat-label .icon {
	font-size: 13px;
}

/* ── 하단 2열 ── */
.bottom-grid {
	display: grid;
	grid-template-columns: 1fr 1fr;
	gap: 16px;
}

.panel {
	background: #fff;
	border: 1px solid #e8e8e8;
	border-radius: 8px;
	overflow: hidden;
}

.panel-header {
	padding: 14px 18px;
	border-bottom: 1px solid #f0f0f0;
	font-size: 14px;
	font-weight: 600;
	color: #333;
	display: flex;
	align-items: center;
	gap: 6px;
}

.panel-header .icon {
	font-size: 15px;
}

/* ── 최근 가입 테이블 ── */
.panel table {
	width: 100%;
	border-collapse: collapse;
}

.panel table th {
	padding: 9px 16px;
	text-align: left;
	font-size: 12px;
	color: #999;
	font-weight: 500;
	background: #fafafa;
	border-bottom: 1px solid #f0f0f0;
}

.panel table td {
	padding: 10px 16px;
	font-size: 13px;
	color: #444;
	border-bottom: 1px solid #f7f7f7;
}

.panel table tr:last-child td {
	border-bottom: none;
}

.panel table tr:hover td {
	background: #fafcff;
}

/* ── 승인 대기 ── */
.approval-list {
	padding: 4px 0;
}

.approval-item {
	display: flex;
	align-items: center;
	justify-content: space-between;
	padding: 12px 18px;
	border-bottom: 1px solid #f5f5f5;
}

.approval-item:last-child {
	border-bottom: none;
}

.approval-item-name {
	font-size: 13px;
	color: #444;
}

.approval-item-right {
	display: flex;
	align-items: center;
	gap: 12px;
}

.badge {
	font-size: 12px;
	font-weight: 600;
	color: #e03c3c;
}

.btn-view {
	font-size: 12px;
	color: #2c5fff;
	background: none;
	border: none;
	cursor: pointer;
	font-family: inherit;
	padding: 0;
}

.btn-view:hover {
	text-decoration: underline;
}

/* ── 푸터 ── */
.footer {
	background: #fff;
	border-top: 1px solid #e8e8e8;
	padding: 12px 32px;
	display: flex;
	align-items: center;
	justify-content: space-between;
	font-size: 12px;
	color: #aaa;
	height: 48px;
}

.footer-logo {
	font-weight: 700;
	color: #2c5fff;
	font-size: 13px;
}

.footer-links {
	display: flex;
	gap: 16px;
}

.footer-links a {
	color: #aaa;
}

.footer-links a:hover {
	color: #555;
}
</style>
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
