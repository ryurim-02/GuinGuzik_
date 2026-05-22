<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>잡아따 - 기업 마이페이지</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/MY.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/common/header.jsp" />

<div class="page-wrap">
	<c:set var="menu" value="joblist" scope="request"/>
	<jsp:include page="companySidebar.jsp" />

	<!-- 메인 콘텐츠 -->
	<div class="content-area">

		<!-- 헤더 -->
		<div class="myjob-header">
			<div class="myjob-title">
				<i class="bi bi-clipboard2-check"></i>
				내 공고 관리
			</div>
			<a href="${pageContext.request.contextPath}/company/jobPostForm.do"
			   class="btn-new-post">
				<i class="bi bi-plus-lg"></i> 새 공고 등록
			</a>
		</div>

		<!-- 테이블 -->
		<div class="myjob-table-wrap">
			<table class="myjob-table">
				<thead>
					<tr>
						<th>제목</th>
						<th>직무</th>
						<th>마감일</th>
						<th>상태</th>
						<th>지원자</th>
						<th>관리</th>
					</tr>
				</thead>
				<tbody>
					<c:choose>
						<c:when test="${empty list}">
							<tr>
								<td colspan="6" class="empty-cell">
									<i class="bi bi-inbox"></i>
									등록된 공고가 없습니다.
								</td>
							</tr>
						</c:when>
						<c:otherwise>
							<c:forEach var="job" items="${list}">

							<c:set var="isDeleted"
								   value="${job.is_delete == 'Y' or job.post_status == 'DELETED'}"/>

							<tr class="${isDeleted ? 'row-deleted' : ''}">

								<%-- 제목 --%>
								<td>
									<a href="${pageContext.request.contextPath}/job/jobDetail.do?post_num=${job.post_num}"
									   class="post-title-link"
									   title="${job.post_title}">
										${job.post_title}
									</a>
								</td>

								<%-- 직무 --%>
								<td>${job.job_name}</td>

								<%-- 마감일 --%>
								<td>
									<c:choose>
										<c:when test="${job.end_date != null}">${job.end_date}</c:when>
										<c:otherwise>-</c:otherwise>
									</c:choose>
								</td>

								<%-- 상태 --%>
								<td>
									<c:choose>
										<c:when test="${isDeleted}">
											<span class="myjob-badge badge-rejected">삭제됨</span>
										</c:when>
										<c:when test="${job.post_status == 'APPROVED'}">
											<span class="myjob-badge badge-approved">게시중</span>
										</c:when>
										<c:when test="${job.post_status == 'CLOSE'}">
											<span class="myjob-badge badge-close">마감</span>
										</c:when>
										<c:when test="${job.post_status == 'PENDING'}">
											<span class="myjob-badge badge-pending">대기중</span>
										</c:when>
										<c:when test="${job.post_status == 'REJECTED'}">
											<span class="myjob-badge badge-rejected">반려</span>
										</c:when>
										<c:otherwise>
											<span class="myjob-badge badge-rejected">반려</span>
										</c:otherwise>
									</c:choose>
								</td>

								<%-- 지원자 수 --%>
								<td class="apply-count-num">${job.apply_count}명</td>

								<%-- 관리 버튼 (드롭다운) --%>
								<td>
									<c:choose>
										<c:when test="${isDeleted}">
											<span style="font-size:12px;color:#9ca3af;">삭제된 공고</span>
										</c:when>
										<c:otherwise>
											<div class="action-dropdown">
												<button class="action-dropdown-btn"
														onclick="toggleDropdown(this)">
													관리 <i class="bi bi-chevron-down"></i>
												</button>
												<div class="action-dropdown-menu">

													<%-- 수정 --%>
													<a href="${pageContext.request.contextPath}/company/companyJobEdit.do?post_num=${job.post_num}">
														<i class="bi bi-pencil"></i> 수정
													</a>

													<div class="menu-divider"></div>

													<%-- 게시하기 (CLOSE·PENDING·REJECTED 상태일 때만) --%>
													<c:if test="${job.post_status != 'APPROVED'}">
													<button class="menu-open"
															onclick="submitStatus(${job.post_num}, 'open')">
														<i class="bi bi-megaphone"></i> 게시하기
													</button>
													</c:if>

													<%-- 마감하기 (APPROVED 상태일 때만) --%>
													<c:if test="${job.post_status == 'APPROVED'}">
													<button class="menu-close"
															onclick="submitStatus(${job.post_num}, 'close')">
														<i class="bi bi-x-circle"></i> 마감하기
													</button>
													</c:if>

													<div class="menu-divider"></div>

													<%-- 삭제 --%>
													<button class="menu-delete"
															onclick="openDelModal(${job.post_num}, '${job.post_title}')">
														<i class="bi bi-trash"></i> 삭제
													</button>

												</div>
											</div>
										</c:otherwise>
									</c:choose>
								</td>

							</tr>
							</c:forEach>
						</c:otherwise>
					</c:choose>
				</tbody>
			</table>
		</div>

		<%-- 페이지네이션 --%>
		<c:if test="${totalPage > 1}">
		<div class="myjob-pagination">
			<c:if test="${page > 1}">
				<a href="?page=${page - 1}"><i class="bi bi-chevron-left"></i></a>
			</c:if>
			<c:forEach begin="1" end="${totalPage}" var="p">
				<c:choose>
					<c:when test="${p == page}"><span>${p}</span></c:when>
					<c:otherwise><a href="?page=${p}">${p}</a></c:otherwise>
				</c:choose>
			</c:forEach>
			<c:if test="${page < totalPage}">
				<a href="?page=${page + 1}"><i class="bi bi-chevron-right"></i></a>
			</c:if>
		</div>
		</c:if>

	</div><%-- /content-area --%>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />

<!-- 상태 변경 hidden form -->
<form id="statusForm"
	  action="${pageContext.request.contextPath}/company/jobStatusChange.do"
	  method="post">
	<input type="hidden" name="post_num" id="statusPostNum">
	<input type="hidden" name="action"   id="statusAction">
</form>

<!-- 삭제 확인 모달 -->
<div class="del-modal-bg" id="delModal">
	<div class="del-modal">
		<div class="del-modal-icon"><i class="bi bi-exclamation-triangle-fill"></i></div>
		<div class="del-modal-title">공고를 삭제하시겠습니까?</div>
		<div class="del-modal-desc" id="delModalDesc">삭제된 공고는 복구되지 않습니다.</div>
		<div class="del-modal-btns">
			<button class="del-modal-cancel" onclick="closeDelModal()">취소</button>
			<form id="delForm"
				  action="${pageContext.request.contextPath}/company/jobDelete.do"
				  method="post"
				  style="display:inline;">
				<input type="hidden" name="post_num" id="delPostNum">
				<button type="submit" class="del-modal-confirm">삭제</button>
			</form>
		</div>
	</div>
</div>

<script>
/* ── 드롭다운 토글 ── */
function toggleDropdown(btn) {
	var menu = btn.nextElementSibling;
	// 다른 열린 드롭다운 전부 닫기
	document.querySelectorAll('.action-dropdown-menu.show').forEach(function(m) {
		if (m !== menu) m.classList.remove('show');
	});
	menu.classList.toggle('show');
}

// 드롭다운 외부 클릭 시 닫기
document.addEventListener('click', function(e) {
	if (!e.target.closest('.action-dropdown')) {
		document.querySelectorAll('.action-dropdown-menu.show').forEach(function(m) {
			m.classList.remove('show');
		});
	}
});

/* ── 상태 변경 (게시/마감) ── */
function submitStatus(post_num, action) {
	var label = action === 'open' ? '게시' : '마감';
	if (!confirm(label + ' 처리하시겠습니까?')) return;
	document.getElementById('statusPostNum').value = post_num;
	document.getElementById('statusAction').value  = action;
	document.getElementById('statusForm').submit();
}

/* ── 삭제 모달 ── */
function openDelModal(post_num, title) {
	document.getElementById('delPostNum').value    = post_num;
	document.getElementById('delModalDesc').textContent =
		'"' + title + '" 공고를 삭제하시겠습니까?';
	document.getElementById('delModal').style.display = 'flex';
}

function closeDelModal() {
	document.getElementById('delModal').style.display = 'none';
}

document.getElementById('delModal').addEventListener('click', function(e) {
	if (e.target === this) closeDelModal();
});
</script>

</body>
</html>
