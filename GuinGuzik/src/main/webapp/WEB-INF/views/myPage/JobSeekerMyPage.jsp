<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>잡아따 - 마이페이지</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/MB.css" type="text/css">
<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<!-- Bootstrap Icons -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<style>
a { text-decoration: none; color: inherit; }

/* ── 사이드바 ── */
.sidebar {
  width: 180px;
  flex-shrink: 0;
  background: #fff;
  border-radius: 12px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.06);
  padding: 24px 0;
  height: fit-content;
}
.sidebar-profile {
  text-align: center;
  padding: 0 16px 20px;
  border-bottom: 1px solid #f0f0f0;
  margin-bottom: 8px;
}
.sidebar-avatar {
  width: 64px; height: 64px;
  border-radius: 50%;
  background: #e8edff;
  display: flex; align-items: center; justify-content: center;
  margin: 0 auto 10px;
  overflow: hidden;
}
.sidebar-avatar img { width: 100%; height: 100%; object-fit: cover; }
.sidebar-avatar .default-icon { font-size: 32px; color: #2c5fff; }
.sidebar-name { font-size: 15px; font-weight: 700; color: #222; }
.sidebar-role { font-size: 12px; color: #999; margin-top: 2px; }

.sidebar-menu { list-style: none; padding: 0; margin: 0; }
.sidebar-menu li a {
  display: flex; align-items: center; gap: 10px;
  padding: 11px 20px;
  font-size: 13px; color: #555;
  border-left: 3px solid transparent;
  transition: all 0.15s;
}
.sidebar-menu li a:hover,
.sidebar-menu li.active a {
  background: #f0f4ff; color: #2c5fff;
  border-left-color: #2c5fff;
}
.sidebar-menu li.danger a { color: #e03c3c; }
.sidebar-menu li.danger a:hover { background: #fff5f5; border-left-color: #e03c3c; }

/* ── 메인 ── */
.main-content { flex: 1; padding-left: 28px; }
.page-title { font-size: 20px; font-weight: 700; color: #222; margin-bottom: 20px; }

/* ── 통계 카드 ── */
.stats-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 16px;
  margin-bottom: 24px;
}
.stat-card {
  background: #fff;
  border-radius: 12px;
  padding: 24px 20px;
  text-align: center;
  box-shadow: 0 2px 8px rgba(0,0,0,0.05);
  transition: transform 0.15s;
  cursor: pointer;
}
.stat-card:hover { transform: translateY(-2px); }
.stat-icon { font-size: 28px; margin-bottom: 8px; }
.stat-number { font-size: 30px; font-weight: 700; color: #2c5fff; line-height: 1; margin-bottom: 6px; }
.stat-label { font-size: 13px; color: #888; }

/* ── 패널 ── */
.panel {
  background: #fff;
  border-radius: 12px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.05);
  overflow: hidden;
  margin-bottom: 20px;
}
.panel-header {
  padding: 16px 20px;
  border-bottom: 1px solid #f0f0f0;
  font-size: 15px; font-weight: 600; color: #333;
}
.panel table { width: 100%; border-collapse: collapse; }
.panel table th {
  padding: 11px 16px;
  text-align: left; font-size: 12px; color: #999;
  font-weight: 500; background: #fafafa;
  border-bottom: 1px solid #f0f0f0;
}
.panel table td {
  padding: 12px 16px;
  font-size: 13px; color: #444;
  border-bottom: 1px solid #f7f7f7;
}
.panel table tr:last-child td { border-bottom: none; }
.panel table tr:hover td { background: #fafcff; }

/* 상태 뱃지 */
.status { font-size: 12px; font-weight: 600; padding: 3px 10px; border-radius: 99px; display: inline-block; }
.status-review  { color: #2c5fff; background: #eef2ff; }
.status-process { color: #d97706; background: #fffbeb; }
.status-pass    { color: #16a34a; background: #f0fdf4; }
.status-fail    { color: #dc2626; background: #fef2f2; }

/* 전체 보기 */
.panel-footer {
  text-align: right; padding: 11px 20px;
  border-top: 1px solid #f0f0f0;
}
.panel-footer a { font-size: 13px; color: #2c5fff; }
.panel-footer a:hover { text-decoration: underline; }

/* 빈 데이터 */
.empty-row td { text-align: center; color: #bbb; padding: 28px !important; }
</style>
</head>
<body>
  <jsp:include page="/WEB-INF/views/common/header.jsp"/>

  <div class="page-wrap">

    <!-- ── 사이드바 ── -->
    <aside class="sidebar">
      <div class="sidebar-profile">
        <div class="sidebar-avatar">
          <i class="bi bi-person-fill default-icon"></i>
        </div>
        <div class="sidebar-name">
          <c:choose>
            <c:when test="${not empty member.user_name}">${member.user_name}</c:when>
            <c:otherwise>${sessionScope.user_id}</c:otherwise>
          </c:choose>
        </div>
        <div class="sidebar-role">구직자</div>
      </div>
      <ul class="sidebar-menu">
        <li class="active">
          <a href="${pageContext.request.contextPath}/myPage/JobSeekerMyPage.do">
            <i class="bi bi-house-fill"></i> 사용자 홈
          </a>
        </li>
        <li>
          <a href="#">
            <i class="bi bi-file-earmark-text"></i> 이력서 관리
          </a>
        </li>
        <li>
          <a href="#">
            <i class="bi bi-clipboard-check"></i> 입사지원 현황
          </a>
        </li>
        <li>
          <a href="#">
            <i class="bi bi-star"></i> 관심 공고
          </a>
        </li>
        <li>
          <a href="#">
            <i class="bi bi-pencil-square"></i> 최종정보 관리
          </a>
        </li>
        <li>
          <a href="#">
            <i class="bi bi-bell"></i> 알림함
          </a>
        </li>
        <li>
          <a href="#">
            <i class="bi bi-chat-dots"></i> 문의하기
          </a>
        </li>
        <li class="danger">
          <a href="${pageContext.request.contextPath}/member/logout.do">
            <i class="bi bi-box-arrow-right"></i> 로그아웃
          </a>
        </li>
      </ul>
    </aside>

    <!-- ── 메인 ── -->
    <main class="main-content">
      <div class="page-title">마이페이지</div>

      <!-- 통계 카드 -->
      <div class="stats-grid">
        <div class="stat-card" onclick="location.href='#'">
          <div class="stat-icon">📄</div>
          <div class="stat-number">${resumeCount != null ? resumeCount : 0}</div>
          <div class="stat-label">등록된 이력서</div>
        </div>
        <div class="stat-card" onclick="location.href='#'">
          <div class="stat-icon">📋</div>
          <div class="stat-number">${applyCount != null ? applyCount : 0}</div>
          <div class="stat-label">지원 현황</div>
        </div>
        <div class="stat-card" onclick="location.href='#'">
          <div class="stat-icon">⭐</div>
          <div class="stat-number">${wishCount != null ? wishCount : 0}</div>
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
                    <td><a href="#" style="color:#2c5fff;">${apply.job_title}</a></td>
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
                <tr class="empty-row">
                  <td colspan="4">아직 지원한 공고가 없습니다.</td>
                </tr>
              </c:otherwise>
            </c:choose>
          </tbody>
        </table>
        <div class="panel-footer">
          <a href="#">전체 보기 →</a>
        </div>
      </div>

    </main>
  </div>

  <jsp:include page="/WEB-INF/views/common/footer.jsp"/>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
