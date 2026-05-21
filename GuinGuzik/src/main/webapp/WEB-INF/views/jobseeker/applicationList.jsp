<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>잡아따 - 입사지원 현황</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/MB.css?v=2.0" type="text/css">
<style>
/* 지원 현황 테이블 */
.apply-card {
  background: #fff; border-radius: 20px;
  box-shadow: 0 4px 12px rgba(0,0,0,0.05); overflow: hidden;
}
.apply-card table { width: 100%; border-collapse: collapse; }
.apply-card thead th {
  padding: 14px 20px; text-align: left;
  font-size: 13px; font-weight: 700; color: #94a3b8;
  background: #f8fafc; border-bottom: 2px solid #f1f5f9;
}
.apply-card tbody td {
  padding: 16px 20px; font-size: 14px; color: #475569;
  border-bottom: 1px solid #f8fafc; vertical-align: middle;
}
.apply-card tbody tr:last-child td { border-bottom: none; }
.apply-card tbody tr:hover td { background: #f8fafc; }

/* 상태 뱃지 */
.s-badge { font-size: 12px; font-weight: 700; padding: 4px 12px; border-radius: 99px; display: inline-block; }
.s-applied  { background: #eef2ff; color: #2c5fff; }
.s-review   { background: #fffbeb; color: #d97706; }
.s-pass     { background: #f0fdf4; color: #16a34a; }
.s-fail     { background: #fef2f2; color: #dc2626; }

.post-title-link { color: #1e293b; font-weight: 600; cursor: pointer; }
.post-title-link:hover { color: #2c5fff; }

.empty-state {
  text-align: center; padding: 60px 20px; color: #94a3b8;
}
.empty-state i { font-size: 48px; display: block; margin-bottom: 16px; color: #e2e8f0; }
</style>
</head>
<body>

  <jsp:include page="/WEB-INF/views/common/header.jsp"/>

  <div class="wrap">

    <!-- 사이드바 -->
    <aside class="jb-sidebar">
      <div class="jb-profile">
        <div class="jb-avatar"><i class="bi bi-person-fill"></i></div>
        <div class="jb-name">${sessionScope.user_name != null ? sessionScope.user_name : sessionScope.user_id}</div>
        <div class="jb-role">구직자</div>
      </div>
      <ul class="jb-menu">
        <li><a href="${pageContext.request.contextPath}/myPage/JobSeekerMyPage.do"><i class="bi bi-house-fill"></i> 사용자 홈</a></li>
        <li><a href="${pageContext.request.contextPath}/resume/resumeList.do"><i class="bi bi-file-earmark-text"></i> 이력서 관리</a></li>
        <li class="active"><a href="${pageContext.request.contextPath}/jobseeker/applicationList.do"><i class="bi bi-clipboard-check"></i> 입사지원 현황</a></li>
        <li><a href="#"><i class="bi bi-star"></i> 관심 공고</a></li>
        <li><a href="${pageContext.request.contextPath}/jobseeker/updateUserForm.do"><i class="bi bi-pencil-square"></i> 회원정보수정</a></li>
        <li><a href="#"><i class="bi bi-bell"></i> 알림함</a></li>
        <li><a href="#"><i class="bi bi-chat-dots"></i> 문의하기</a></li>
        <li class="logout-item"><a href="${pageContext.request.contextPath}/member/logout.do"><i class="bi bi-box-arrow-right"></i> 로그아웃</a></li>
      </ul>
    </aside>

    <!-- 메인 -->
    <main class="jb-main">
      <div class="main-header">
        <div class="main-title">
          <i class="bi bi-clipboard-check-fill" style="color:#2c5fff;"></i>
          입사지원 현황
        </div>
      </div>

      <div class="apply-card">
        <c:choose>
          <c:when test="${not empty applyList}">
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
                <c:forEach var="apply" items="${applyList}">
                  <tr>
                    <td>
                      <span class="post-title-link"
                        onclick="location.href='${pageContext.request.contextPath}/job/jobDetail.do?post_num=${apply.post_num}'">
                        ${apply.post_title}
                      </span>
                    </td>
                    <td>${apply.company_name}</td>
                    <td>
                      <fmt:formatDate value="${apply.apply_date}" pattern="yyyy.MM.dd"/>
                    </td>
                    <td>
                      <c:choose>
                        <c:when test="${apply.apply_status == 'APPLIED'}">
                          <span class="s-badge s-applied">지원완료</span>
                        </c:when>
                        <c:when test="${apply.apply_status == 'REVIEWING'}">
                          <span class="s-badge s-review">검토중</span>
                        </c:when>
                        <c:when test="${apply.apply_status == 'PASSED'}">
                          <span class="s-badge s-pass">합격</span>
                        </c:when>
                        <c:when test="${apply.apply_status == 'FAILED'}">
                          <span class="s-badge s-fail">불합격</span>
                        </c:when>
                        <c:otherwise>
                          <span class="s-badge s-applied">${apply.apply_status}</span>
                        </c:otherwise>
                      </c:choose>
                    </td>
                  </tr>
                </c:forEach>
              </tbody>
            </table>
          </c:when>
          <c:otherwise>
            <div class="empty-state">
              <i class="bi bi-clipboard-x"></i>
              아직 지원한 공고가 없습니다.
            </div>
          </c:otherwise>
        </c:choose>
      </div>
    </main>

  </div>

  <footer class="jb-footer">
    <div class="f-logo">잡아따</div>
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
