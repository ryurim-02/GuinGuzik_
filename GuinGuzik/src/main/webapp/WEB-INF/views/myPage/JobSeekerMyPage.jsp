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
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Bootstrap Icon -->
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath }/css/MB.css">
</head>
<body>
    <jsp:include page="/WEB-INF/views/common/header.jsp" />

    <div class="page-wrap">
        <jsp:include page="/WEB-INF/views/jobseeker/jobseekersidebar.jsp" />

        <main class="main-content">
            <h2 class="page-title">마이페이지</h2>

            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-number">2</div>
                    <div class="stat-label">등록된 이력서</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number">5</div>
                    <div class="stat-label">지원 현황</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number">3</div>
                    <div class="stat-label">관심 공고</div>
                </div>
            </div>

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
                        <tr>
                            <td>홀서빙 알바 모집</td>
                            <td>맛있는식당</td>
                            <td>2026.04.22</td>
                            <td><span class="status status-review">지원완료</span></td>
                        </tr>
                        </tbody>
                </table>
            </div>
        </main>
    </div>

    <jsp:include page="/WEB-INF/views/common/footer.jsp" />
</body>
</html>
