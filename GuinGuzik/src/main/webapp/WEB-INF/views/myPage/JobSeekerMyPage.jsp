<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>잡아따 - 마이페이지</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/MB.css?v=2.0" type="text/css">
<style>
/* 통계 카드 */
.stat-row {
  display: grid; grid-template-columns: repeat(3, 1fr);
  gap: 14px; margin-bottom: 20px;
}
.stat-card {
  background: #fff; border-radius: 12px; padding: 24px 16px;
  text-align: center; box-shadow: 0 1px 6px rgba(0,0,0,0.06);
  cursor: pointer; transition: transform 0.15s, box-shadow 0.15s;
}
.stat-card:hover { transform: translateY(-2px); box-shadow: 0 4px 14px rgba(0,0,0,0.1); }
.stat-icon  { font-size: 26px; margin-bottom: 8px; }
.stat-num   { font-size: 30px; font-weight: 700; color: #2c5fff; line-height: 1; margin-bottom: 4px; }
.stat-label { font-size: 12px; color: #888; }

/* 패널 */
.panel { background: #fff; border-radius: 12px; box-shadow: 0 1px 6px rgba(0,0,0,0.06); overflow: hidden; }
.panel-head { padding: 15px 20px; border-bottom: 1px solid #f0f0f0; font-size: 14px; font-weight: 600; color: #333; }
.panel table { width: 100%; border-collapse: collapse; }
.panel table th { padding: 10px 16px; text-align: left; font-size: 12px; color: #aaa; font-weight: 500; background: #fafafa; border-bottom: 1px solid #f0f0f0; }
.panel table td { padding: 12px 16px; font-size: 13px; color: #444; border-bottom: 1px solid #f7f7f7; }
.panel table tr:last-child td { border-bottom: none; }
.panel table tr:hover td { background: #fafcff; }
.empty-msg { text-align: center; color: #bbb; padding: 30px 0 !important; }
.s-badge { font-size: 11px; font-weight: 600; padding: 3px 10px; border-radius: 99px; display: inline-block; }
.s-review  { background: #eef2ff; color: #2c5fff; }
.s-process { background: #fffbeb; color: #d97706; }
.s-pass    { background: #f0fdf4; color: #16a34a; }
.s-fail    { background: #fef2f2; color: #dc2626; }
.panel-foot { text-align: right; padding: 10px 20px; border-top: 1px solid #f0f0f0; }
.panel-foot a { font-size: 13px; color: #2c5fff; }
.panel-foot a:hover { text-decoration: underline; }
</style>
</head>
<body>

  <jsp:include page="/WEB-INF/views/common/header.jsp"/>

  <div class="wrap">

    <!-- 사이드바 (resumeList와 동일한 방식) -->
    <aside class="jb-sidebar">
      <div class="jb-profile">
        <div class="jb-avatar"><i class="bi bi-person-fill"></i></div>
        <div class="jb-name">${sessionScope.user_name != null ? sessionScope.user_name : sessionScope.user_id}</div>
        <div class="jb-role">구직자</div>
      </div>
      <ul class="jb-menu">
        <li class="active"><a href="${pageContext.request.contextPath}/myPage/JobSeekerMyPage.do"><i class="bi bi-house-fill"></i> 사용자 홈</a></li>
        <li><a href="${pageContext.request.contextPath}/resume/resumeList.do"><i class="bi bi-file-earmark-text"></i> 이력서 관리</a></li>
        <li><a href="${pageContext.request.contextPath}/jobseeker/applicationList.do"><i class="bi bi-clipboard-check"></i> 입사지원 현황</a></li>
        <li><a href="#"><i class="bi bi-star"></i> 관심 공고</a></li>
        <li><a href="${pageContext.request.contextPath}/jobseeker/updateUserForm.do"><i class="bi bi-pencil-square"></i> 회원정보수정</a></li>
        <li><a href="#"><i class="bi bi-bell"></i> 알림함</a></li>
        <li><a href="#"><i class="bi bi-chat-dots"></i> 문의하기</a></li>
        <li class="logout-item"><a href="${pageContext.request.contextPath}/member/logout.do"><i class="bi bi-box-arrow-right"></i> 로그아웃</a></li>
      </ul>
    </aside>

    <main class="jb-main">
      <div class="jb-title">마이페이지</div>

      <div class="stat-row">
        <div class="stat-card" onclick="location.href='${pageContext.request.contextPath}/resume/resumeList.do'">
          <div class="stat-icon">📄</div>
          <div class="stat-num">${resumeCount != null ? resumeCount : 0}</div>
          <div class="stat-label">등록된 이력서</div>
        </div>
        <div class="stat-card" onclick="location.href='${pageContext.request.contextPath}/jobseeker/applicationList.do'">
          <div class="stat-icon">📋</div>
          <div class="stat-num">${applyCount != null ? applyCount : 0}</div>
          <div class="stat-label">지원 현황</div>
        </div>
        <div class="stat-card" onclick="location.href='#'">
          <div class="stat-icon">⭐</div>
          <div class="stat-num">${wishCount != null ? wishCount : 0}</div>
          <div class="stat-label">관심 공고</div>
        </div>
      </div>

      <div class="panel">
        <div class="panel-head">최근 지원 현황</div>
        <table>
          <thead>
            <tr><th>공고명</th><th>기업</th><th>지원일</th><th>상태</th></tr>
          </thead>
          <tbody>
            <c:choose>
              <c:when test="${not empty recentApplies}">
                <c:forEach var="apply" items="${recentApplies}">
                  <tr>
                    <td><a href="#" style="color:#2c5fff;">${apply.job_title}</a></td>
                    <td>${apply.company_name}</td>
                    <td><fmt:formatDate value="${apply.apply_date}" pattern="yyyy.MM.dd"/></td>
                    <td>
                      <c:choose>
                        <c:when test="${apply.apply_status == 'APPLIED'}"><span class="s-badge s-review">지원완료</span></c:when>
                        <c:when test="${apply.apply_status == 'REVIEWING'}"><span class="s-badge s-process">검토중</span></c:when>
                        <c:when test="${apply.apply_status == 'PASSED'}"><span class="s-badge s-pass">합격</span></c:when>
                        <c:otherwise><span class="s-badge s-fail">${apply.apply_status}</span></c:otherwise>
                      </c:choose>
                    </td>
                  </tr>
                </c:forEach>
              </c:when>
              <c:otherwise>
                <tr><td colspan="4" class="empty-msg">아직 지원한 공고가 없습니다.</td></tr>
              </c:otherwise>
            </c:choose>
          </tbody>
        </table>
        <div class="panel-foot"><a href="${pageContext.request.contextPath}/jobseeker/applicationList.do">전체 보기 →</a></div>
      </div>
    </main>

  </div>

  <footer class="jb-footer">
    <div>
      <div class="f-logo">잡아따</div>
      <div class="f-sub">구직자와 기업을 연결하는 채용 플랫폼</div>
    </div>
    <div class="f-links">
      <a href="#">이용약관</a>
      <a href="#">개인정보처리방침</a>
      <a href="#">고객센터</a>
    </div>
    <div>© 2026 잡아따(JobAdda). All Rights Reserved.</div>
  </footer>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
