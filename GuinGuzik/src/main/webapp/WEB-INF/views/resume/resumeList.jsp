<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>잡아따 - 이력서 관리</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/MB.css?v=2.0" type="text/css">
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
        <li class="active"><a href="${pageContext.request.contextPath}/resume/resumeList.do"><i class="bi bi-file-earmark-text"></i> 이력서 관리</a></li>
        <li><a href="#"><i class="bi bi-clipboard-check"></i> 입사지원 현황</a></li>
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
          <i class="bi bi-file-earmark-person" style="color:#2c5fff;"></i>
          이력서 관리
        </div>
        <button class="btn-write"
          onclick="location.href='${pageContext.request.contextPath}/resume/resumeForm.do'">
          <i class="bi bi-plus-lg"></i> 새 이력서 작성
        </button>
      </div>

      <c:choose>
        <c:when test="${not empty resumeList}">
          <div class="resume-grid">
            <c:forEach var="resume" items="${resumeList}">
              <div class="resume-item-card">
                <div class="card-top">
                  <c:choose>
                    <c:when test="${resume.is_opened == 'Y'}">
                      <span class="badge-public"><i class="bi bi-eye-fill"></i> 공개 중</span>
                    </c:when>
                    <c:otherwise>
                      <span class="badge-private"><i class="bi bi-eye-slash"></i> 비공개</span>
                    </c:otherwise>
                  </c:choose>
                </div>
                <div class="resume-card-title"
                  onclick="location.href='${pageContext.request.contextPath}/resume/resumeForm.do?resume_num=${resume.resume_num}'">
                  ${resume.resume_title}
                </div>
                <div class="resume-card-date">
                  <i class="bi bi-clock-history"></i> 수정일:
                  <fmt:formatDate value="${resume.resume_created_at}" pattern="yyyy.MM.dd"/>
                </div>
                <div class="card-footer">
                  <button class="btn-card-edit"
                    onclick="location.href='${pageContext.request.contextPath}/resume/resumeForm.do?resume_num=${resume.resume_num}'">
                    수정
                  </button>
                  <button class="btn-card-del" onclick="deleteResume(${resume.resume_num})">
                    삭제
                  </button>
                </div>
              </div>
            </c:forEach>
          </div>
        </c:when>
        <c:otherwise>
          <div style="background:#fff; border-radius:20px; padding:60px 20px; text-align:center;
                      box-shadow:0 4px 15px rgba(0,0,0,0.03);">
            <div style="font-size:48px; margin-bottom:16px;">📄</div>
            <p style="color:#94a3b8; font-size:15px; margin-bottom:24px;">
              등록된 이력서가 없습니다.<br>새 이력서를 작성해보세요!
            </p>
            <button class="btn-write"
              onclick="location.href='${pageContext.request.contextPath}/resume/resumeForm.do'">
              <i class="bi bi-plus-lg"></i> 이력서 작성하기
            </button>
          </div>
        </c:otherwise>
      </c:choose>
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

  <script>
  function deleteResume(resume_num) {
    if (!confirm('이력서를 삭제하면 복구할 수 없습니다.\n삭제하시겠습니까?')) return;
    location.href = '${pageContext.request.contextPath}/resume/resumeDelete.do?resume_num=' + resume_num;
  }
  </script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
