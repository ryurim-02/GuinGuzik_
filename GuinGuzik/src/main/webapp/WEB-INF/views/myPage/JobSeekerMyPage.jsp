<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>잡아따 - 마이페이지</title>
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
  .header-logo { font-size: 20px; font-weight: 700; color: #2c5fff; margin-right: 48px; letter-spacing: -0.5px; }
  .header-nav { display: flex; gap: 32px; flex: 1; }
  .header-nav a { font-size: 14px; color: #444; font-weight: 500; }
  .header-nav a:hover { color: #2c5fff; }
  .header-right { display: flex; align-items: center; gap: 10px; }
  .header-right .user-name { font-size: 14px; color: #555; }
  .btn-mypage {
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
  .page-title { font-size: 18px; font-weight: 700; color: #222; margin-bottom: 20px; }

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
  .stat-number { font-size: 28px; font-weight: 700; color: #2c5fff; line-height: 1; margin-bottom: 6px; }
  .stat-label { font-size: 12px; color: #888; }

  /* ── 최근 지원 현황 패널 ── */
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
  }
  .panel table { width: 100%; border-collapse: collapse; }
  .panel table th {
    padding: 10px 16px;
    text-align: left;
    font-size: 12px;
    color: #999;
    font-weight: 500;
    background: #fafafa;
    border-bottom: 1px solid #f0f0f0;
  }
  .panel table td {
    padding: 11px 16px;
    font-size: 13px;
    color: #444;
    border-bottom: 1px solid #f7f7f7;
  }
  .panel table tr:last-child td { border-bottom: none; }
  .panel table tr:hover td { background: #fafcff; }

  /* 상태 뱃지 */
  .status { font-size: 12px; font-weight: 600; padding: 2px 8px; border-radius: 99px; display: inline-block; }
  .status-review  { color: #2c5fff; background: #eef2ff; }
  .status-process { color: #d97706; background: #fffbeb; }
  .status-pass    { color: #16a34a; background: #f0fdf4; }
  .status-fail    { color: #dc2626; background: #fef2f2; }

  /* 더보기 링크 */
  .panel-footer {
    text-align: right;
    padding: 10px 20px;
    border-top: 1px solid #f0f0f0;
  }
  .panel-footer a { font-size: 13px; color: #2c5fff; }
  .panel-footer a:hover { text-decoration: underline; }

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
  .footer-left .footer-sub  { font-size: 11px; color: #888; margin-top: 1px; }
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
    <span class="user-name">${member.name != null ? member.name : '김구직'}님</span>
    <button class="btn-mypage">마이페이지</button>
    <button class="btn-bell">
      🔔
      <span class="badge">${unreadCount != null ? unreadCount : 3}</span>
    </button>
    <button class="btn-logout" onclick="location.href='logout.do'">로그아웃</button>
  </div>
</header>

<!-- ── 본문 ── -->
<div class="layout">

  <!-- 사이드바 -->
  <aside class="sidebar">
    <div class="sidebar-profile">
      <div class="sidebar-avatar">👤</div>
      <div class="sidebar-name">${member.name != null ? member.name : '김구직'}</div>
      <div class="sidebar-role">구직자</div>
    </div>
    <ul class="sidebar-menu">
      <li class="active">
        <a href="#"><span>🏠</span> 사용자 홈</a>
      </li>
      <li>
        <a href="#"><span>📄</span> 이력서 관리</a>
      </li>
      <li>
        <a href="#"><span>📋</span> 입사지원 현황</a>
      </li>
      <li>
        <a href="#"><span>⭐</span> 관심 공고</a>
      </li>
      <li>
        <a href="#"><span>✏️</span> 최종정보 관리</a>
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
    <div class="page-title">마이페이지</div>

    <!-- 통계 카드 -->
    <div class="stats-grid">
      <div class="stat-card">
        <div class="stat-icon">📄</div>
        <div class="stat-number">${resumeCount != null ? resumeCount : 2}</div>
        <div class="stat-label">등록된 이력서</div>
      </div>
      <div class="stat-card">
        <div class="stat-icon">📋</div>
        <div class="stat-number">${applyCount != null ? applyCount : 5}</div>
        <div class="stat-label">지원 현황</div>
      </div>
      <div class="stat-card">
        <div class="stat-icon">⭐</div>
        <div class="stat-number">${wishCount != null ? wishCount : 3}</div>
        <div class="stat-label">관심 공고</div>
      </div>
    </div>

    <!-- 최근 지원 현황 -->
    <div class="panel">
      <div class="panel-header">최근 지원 현황</div>
      <table>
        <thead>
          <tr>
            <th>공고명</th>
            <th>기업</th>
            <th>지원일</th>
            <th>상태</th>
          </tr>
        </thead>
        <tbody>
          <c:choose>
            <c:when test="${not empty recentApplies}">
              <c:forEach var="apply" items="${recentApplies}">
                <tr>
                  <td>${apply.job_title}</td>
                  <td>${apply.company_name}</td>
                  <td>${apply.apply_date}</td>
                  <td>
                    <c:choose>
                      <c:when test="${apply.status == '지원완료'}">
                        <span class="status status-review">${apply.status}</span>
                      </c:when>
                      <c:when test="${apply.status == '검토중'}">
                        <span class="status status-process">${apply.status}</span>
                      </c:when>
                      <c:when test="${apply.status == '합격'}">
                        <span class="status status-pass">${apply.status}</span>
                      </c:when>
                      <c:otherwise>
                        <span class="status status-fail">${apply.status}</span>
                      </c:otherwise>
                    </c:choose>
                  </td>
                </tr>
              </c:forEach>
            </c:when>
            <c:otherwise>
              <!-- 더미 데이터 -->
              <tr>
                <td>홀서빙 알바 모집</td>
                <td>맛있는식당</td>
                <td>2026.04.22</td>
                <td><span class="status status-review">지원완료</span></td>
              </tr>
              <tr>
                <td>주방 보조 구인</td>
                <td>행복한밥상</td>
                <td>2026.04.21</td>
                <td><span class="status status-process">검토중</span></td>
              </tr>
              <tr>
                <td>카페 매니저 모집</td>
                <td>카페모닝</td>
                <td>2026.04.20</td>
                <td><span class="status status-pass">합격</span></td>
              </tr>
            </c:otherwise>
          </c:choose>
        </tbody>
      </table>
      <div class="panel-footer">
        <a href="applyList.do">전체 보기 →</a>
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
