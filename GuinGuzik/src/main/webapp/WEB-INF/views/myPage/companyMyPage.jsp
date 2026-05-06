<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>잡아따 - 기업 마이페이지</title>
<!--  <style>
  * { box-sizing: border-box; margin: 0; padding: 0; }
  body { font-family: 'Malgun Gothic', '맑은 고딕', sans-serif; background: #f4f6f9; color: #333; font-size: 14px; }
  a { text-decoration: none; color: inherit; }

  /* ── 헤더 ── */
  .header {
    background: #fff;
    border-bottom: 1px solid #e0e0e0;
    height: 52px;
    display: flex;
    align-items: center;
    padding: 0 32px;
    position: fixed;
    top: 0; left: 0; right: 0;
    z-index: 100;
  }
  .header-logo {
    font-size: 20px;
    font-weight: 700;
    color: #2c5fff;
    margin-right: 48px;
    letter-spacing: -0.5px;
  }
  .header-nav { display: flex; gap: 32px; flex: 1; }
  .header-nav a { font-size: 14px; color: #444; font-weight: 500; }
  .header-nav a:hover { color: #2c5fff; }
  .header-right { display: flex; align-items: center; gap: 10px; }
  .header-right .company-name { font-size: 14px; color: #555; }
  .btn-company {
    background: #2c5fff;
    color: #fff;
    border: none;
    border-radius: 4px;
    padding: 6px 14px;
    font-size: 13px;
    cursor: pointer;
    font-family: inherit;
  }
  .btn-bell {
    position: relative;
    background: none;
    border: none;
    cursor: pointer;
    font-size: 18px;
    padding: 2px 4px;
    color: #888;
  }
  .btn-bell .badge {
    position: absolute;
    top: -2px; right: -4px;
    background: #e03c3c;
    color: #fff;
    font-size: 10px;
    font-weight: 700;
    border-radius: 99px;
    padding: 1px 5px;
    line-height: 1.4;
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
  .btn-logout:hover { background: #f0f0f0; }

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
    font-size: 26px;
  }
  .sidebar-name { font-size: 14px; font-weight: 700; color: #222; }
  .sidebar-role { font-size: 12px; color: #999; margin-top: 2px; }

  .sidebar-menu { list-style: none; }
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
  .sidebar-menu li a:hover,
  .sidebar-menu li.active a {
    background: #f0f4ff;
    color: #2c5fff;
    border-left-color: #2c5fff;
  }
  .sidebar-menu li.danger a { color: #e03c3c; }
  .sidebar-menu li.danger a:hover { background: #fff5f5; border-left-color: #e03c3c; }

  /* ── 메인 ── */
  .main-content { flex: 1; padding: 28px; }
  .page-title {
    font-size: 18px;
    font-weight: 700;
    color: #222;
    margin-bottom: 20px;
  }

  /* ── 통계 카드 ── */
  .stats-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 14px;
    margin-bottom: 24px;
  }
  .stat-card {
    background: #fff;
    border: 1px solid #e8e8e8;
    border-radius: 8px;
    padding: 22px 20px 18px;
    text-align: center;
  }
  .stat-icon { font-size: 28px; margin-bottom: 6px; }
  .stat-number {
    font-size: 28px;
    font-weight: 700;
    color: #2c5fff;
    line-height: 1;
    margin-bottom: 6px;
  }
  .stat-label { font-size: 12px; color: #888; }

  /* ── 기업 정보 패널 ── */
  .panel {
    background: #fff;
    border: 1px solid #e8e8e8;
    border-radius: 8px;
    overflow: hidden;
  }
  .panel-header {
    padding: 14px 20px;
    border-bottom: 1px solid #f0f0f0;
    font-size: 14px;
    font-weight: 600;
    color: #333;
    display: flex;
    align-items: center;
    gap: 6px;
  }
  .panel-body { padding: 24px 20px; }

  .form-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 16px 20px;
  }
  .form-group { display: flex; flex-direction: column; gap: 6px; }
  .form-group label { font-size: 12px; color: #888; font-weight: 500; }
  .form-group input {
    border: 1px solid #ddd;
    border-radius: 5px;
    padding: 8px 12px;
    font-size: 13px;
    color: #444;
    font-family: inherit;
    background: #fafafa;
    outline: none;
    width: 100%;
  }
  .form-group input:focus { border-color: #2c5fff; background: #fff; }
  .form-group.full { grid-column: 1 / -1; }

  .form-actions { display: flex; justify-content: flex-end; margin-top: 20px; }
  .btn-submit {
    background: #2c5fff;
    color: #fff;
    border: none;
    border-radius: 5px;
    padding: 8px 22px;
    font-size: 13px;
    font-weight: 600;
    cursor: pointer;
    font-family: inherit;
    transition: background 0.15s;
  }
  .btn-submit:hover { background: #1a4ae8; }

  /* ── 푸터 ── */
  .footer {
    background: #2a2f3a;
    color: #aaa;
    padding: 14px 32px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    font-size: 12px;
    height: 48px;
  }
  .footer-left .footer-logo { font-weight: 700; color: #fff; font-size: 13px; }
  .footer-left .footer-sub { font-size: 11px; color: #888; margin-top: 1px; }
  .footer-links { display: flex; gap: 16px; }
  .footer-links a { color: #aaa; }
  .footer-links a:hover { color: #fff; }
</style>-->
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/MB.css" type="text/css">
</head>
<body>

<!-- ── 헤더 ── -->
<header class="header">
  <div class="header-logo">잡아따</div>
  <nav class="header-nav">
    <a href="#">채용공고</a>
    <a href="#">1:1 문의</a>
    <a href="#">공지사항</a>
  </nav>
  <div class="header-right">
    <span class="company-name">${company.company_name != null ? company.company_name : '(주)홍은회사'}님</span>
    <button class="btn-company">기업관리</button>
    <button class="btn-bell">
      🔔
      <c:if test="${unreadCount > 0}">
        <span class="badge">${unreadCount}</span>
      </c:if>
      <c:if test="${empty unreadCount}">
        <span class="badge">3</span>
      </c:if>
    </button>
    <button class="btn-logout" onclick="location.href='logout.do'">로그아웃</button>
  </div>
</header>

<!-- ── 본문 ── -->
<div class="layout">

  <!-- 사이드바 -->
  <aside class="sidebar">
    <div class="sidebar-profile">
      <div class="sidebar-avatar">🏢</div>
      <div class="sidebar-name">${company.company_name != null ? company.company_name : '(주)홍은회사'}</div>
      <div class="sidebar-role">기업회원</div>
    </div>
    <ul class="sidebar-menu">
      <li>
        <a href="#"><span>🏠</span> 기업 홈</a>
      </li>
      <li>
        <a href="#"><span>📋</span> 공고 등록</a>
      </li>
      <li>
        <a href="#"><span>📁</span> 공고 관리</a>
      </li>
      <li>
        <a href="#"><span>👥</span> 지원자 관리</a>
      </li>
      <li>
        <a href="#"><span>🔍</span> 구직자 검색</a>
      </li>
      <li>
        <a href="#"><span>🔔</span> 알림함</a>
      </li>
      <li>
        <a href="#"><span>💬</span> 문의하기</a>
      </li>
      <li class="danger">
        <a href="logout.do"><span>🚪</span> 로그아웃</a>
      </li>
    </ul>
  </aside>

  <!-- 메인 -->
  <main class="main-content">
    <div class="page-title">기업 마이페이지</div>

    <!-- 통계 카드 -->
    <div class="stats-grid">
      <div class="stat-card">
        <div class="stat-icon">📋</div>
        <div class="stat-number">${totalPosts != null ? totalPosts : 4}</div>
        <div class="stat-label">등록 공고</div>
      </div>
      <div class="stat-card">
        <div class="stat-icon">👥</div>
        <div class="stat-number">${totalApplicants != null ? totalApplicants : 12}</div>
        <div class="stat-label">총 지원자</div>
      </div>
      <div class="stat-card">
        <div class="stat-icon">🔔</div>
        <div class="stat-number">${unreadAlarm != null ? unreadAlarm : 5}</div>
        <div class="stat-label">미확인 알림</div>
      </div>
    </div>

    <!-- 기업 정보 -->
    <div class="panel">
      <div class="panel-header">
        🏢 기업 정보
      </div>
      <div class="panel-body">
        <form action="updateCompanyInfo.do" method="post">
          <div class="form-grid">
            <div class="form-group">
              <label>회사명</label>
              <input type="text" name="company_name"
                value="${company.company_name != null ? company.company_name : '(주)홍은회사'}"
                readonly>
            </div>
            <div class="form-group">
              <label>대표자명</label>
              <input type="text" name="ceo_name"
                value="${company.ceo_name != null ? company.ceo_name : '김대표'}">
            </div>
            <div class="form-group full">
              <label>회사 주소</label>
              <input type="text" name="address"
                value="${company.address != null ? company.address : '(03291) 서빙고로 17 109동 2838호'}">
            </div>
            <div class="form-group">
              <label>담당자명</label>
              <input type="text" name="manager_name"
                value="${company.manager_name != null ? company.manager_name : '김삼당'}">
            </div>
          </div>
          <div class="form-actions">
            <button type="submit" class="btn-submit">수정하기</button>
          </div>
        </form>
      </div>
    </div>

  </main>
</div>

<!-- ── 푸터 ── -->
<footer class="footer">
  <div class="footer-left">
    <div class="footer-logo">잡아따</div>
    <div class="footer-sub">구직자와 기업을 연결하는 채용 플랫폼</div>
  </div>
  <div class="footer-links">
    <a href="#">이용약관</a>
    <a href="#">개인정보처리방침</a>
    <a href="#">고객센터</a>
  </div>
  <div>© 2026 잡아따(JobAdda). All Rights Reserved.</div>
</footer>

</body>
</html>
