<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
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
.apply-card { background:#fff; border-radius:20px; box-shadow:0 4px 12px rgba(0,0,0,0.05); overflow:hidden; }
.apply-card table { width:100%; border-collapse:collapse; }
.apply-card thead th { padding:14px 20px; text-align:left; font-size:13px; font-weight:700; color:#94a3b8; background:#f8fafc; border-bottom:2px solid #f1f5f9; }
.apply-card tbody td { padding:16px 20px; font-size:14px; color:#475569; border-bottom:1px solid #f8fafc; vertical-align:middle; }
.apply-card tbody tr:last-child td { border-bottom:none; }
.apply-card tbody tr:hover td { background:#f8fafc; }
.s-badge { font-size:12px; font-weight:700; padding:4px 12px; border-radius:99px; display:inline-block; margin-left:4px; }
.post-title-link { color:#1e293b; font-weight:600; cursor:pointer; }
.post-title-link:hover { color:#2c5fff; }
.empty-state { text-align:center; padding:60px 20px; color:#94a3b8; }
.empty-state i { font-size:48px; display:block; margin-bottom:16px; color:#e2e8f0; }
</style>
</head>
<body>

	<jsp:include page="/WEB-INF/views/common/header.jsp" />

	<div class="wrap">
		<aside class="jb-sidebar">
			<div class="jb-profile">
				<div class="jb-avatar"><i class="bi bi-person-fill"></i></div>
				<div class="jb-name">${sessionScope.user_name != null ? sessionScope.user_name : sessionScope.user_id}</div>
				<div class="jb-role">구직자</div>
			</div>
			<ul class="jb-menu">
				<li><a href="${pageContext.request.contextPath}/myPage/JobSeekerMyPage.do"><i class="bi bi-house-fill"></i> 사용자 홈</a></li>
				<li><a href="${pageContext.request.contextPath}/resume/resumeList.do"><i class="bi bi-file-earmark-text"></i> 이력서 관리</a></li>
				<li><a href="${pageContext.request.contextPath}/jobseeker/applicationList.do"><i class="bi bi-clipboard-check"></i> 입사지원 현황</a></li>
				<li class="active"><a href="${pageContext.request.contextPath}/jobseeker/bookmarkList.do"><i class="bi bi-star"></i> 관심 공고</a></li>
				<li><a href="${pageContext.request.contextPath}/jobseeker/updateUserForm.do"><i class="bi bi-pencil-square"></i> 회원정보수정</a></li>
				<li><a href="${pageContext.request.contextPath}/inquiry/inquiryList.do"><i class="bi bi-chat-dots"></i> 문의하기</a></li>
				<li class="logout-item"><a href="${pageContext.request.contextPath}/member/logout.do"><i class="bi bi-box-arrow-right"></i> 로그아웃</a></li>
			</ul>
		</aside>

		<main class="jb-main">
			<div class="main-header">
				<div class="main-title">
					<i class="bi bi-star-fill" style="color:#2c5fff;"></i> 관심 공고
				</div>
			</div>

			<div class="apply-card">
				<c:choose>
					<c:when test="${not empty bookmarkList}">
						<table>
							<thead>
								<tr>
									<th>공고명</th>
									<th>기업</th>
									<th>북마크 날짜</th>
									<th>관리</th>
								</tr>
							</thead>
							<tbody>
								<c:forEach var="bm" items="${bookmarkList}">
									<tr>
										<td>
											<div style="display:flex; align-items:center; justify-content:space-between; gap:8px;">
												<span class="post-title-link"
													onclick="location.href='${pageContext.request.contextPath}/job/jobDetail.do?post_num=${bm.post_num}'">
													${bm.post_title}
												</span>
												<div style="white-space:nowrap;">
													<c:choose>
														<c:when test="${bm.days_left < 0 || bm.post_status == 'CLOSE'}">
															<span class="s-badge" style="background:#f1f5f9;color:#94a3b8;">마감</span>
														</c:when>
														<c:when test="${bm.days_left <= 3}">
															<span class="s-badge" style="background:#dcfce7;color:#16a34a;">게시중</span>
															<span class="s-badge" style="background:#fff0f0;color:#e53e3e;border:1px solid #fca5a5;">마감임박</span>
														</c:when>
														<c:otherwise>
															<span class="s-badge" style="background:#dcfce7;color:#16a34a;">게시중</span>
														</c:otherwise>
													</c:choose>
												</div>
											</div>
										</td>
										<td>${bm.company_name}</td>
										<td><fmt:formatDate value="${bm.bm_date}" pattern="yyyy.MM.dd" /></td>
										<td>
											<button class="btn-card-del"
												onclick="if(confirm('삭제하시겠습니까?')) location.href='${pageContext.request.contextPath}/jobseeker/bookmarkDelete.do?post_num=${bm.post_num}'">
												삭제
											</button>
										</td>
									</tr>
								</c:forEach>
							</tbody>
						</table>
					</c:when>
					<c:otherwise>
						<div class="empty-state">
							<i class="bi bi-star"></i> 관심 공고가 없습니다.
						</div>
					</c:otherwise> 
				</c:choose>
			</div>
		</main>
	</div>

	<jsp:include page="/WEB-INF/views/common/footer.jsp" />

	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>