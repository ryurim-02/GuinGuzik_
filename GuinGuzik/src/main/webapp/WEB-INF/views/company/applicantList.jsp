<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>잡아따 - 기업 마이페이지</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/MY.css">
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
</head>
<body>
	<jsp:include page="/WEB-INF/views/common/header.jsp" />

	<div class="page-wrap">
		<c:set var="menu" value="applicant" scope="request" />
		<jsp:include page="companySidebar.jsp" />

		<!-- 메인 콘텐츠 -->
		<div class="content-area">

			<!-- 헤더 -->
			<div class="myjob-header">
				<div class="myjob-title">
					<i class="bi bi-people"></i> 지원자 관리
				</div>
				<span class="applicant-count-badge"> <i
					class="bi bi-person-check"></i> 총 ${totalCount}명
				</span>
			</div>

			<!-- 테이블 -->
			<div class="myjob-table-wrap">
				<table class="myjob-table">
					<thead>
						<tr>
							<th>이름</th>
							<th>공고명</th>
							<th>지원일</th>
							<th>상태</th>
							<th>이력서</th>
							<th>북마크</th>
							<th>채팅</th>
							<th>상태변경</th>
						</tr>
					</thead>
					<tbody>
						<c:choose>
							<c:when test="${empty list}">
								<tr>
									<td colspan="8" class="empty-cell"><i class="bi bi-inbox"></i>
										현재 지원자가 없습니다.</td>
								</tr>
							</c:when>
							<c:otherwise>
								<c:forEach var="ap" items="${list}">
									<tr>
										<td><span class="applicant-name">${ap.user_name}</span></td>
										<td><span class="applicant-post-title"
											title="${ap.post_title}">${ap.post_title}</span></td>
										<td><fmt:formatDate value="${ap.apply_date}"
												pattern="yyyy-MM-dd" /></td>
										<td><c:choose>
												<c:when test="${ap.apply_status == 'APPLIED'}">
													<span class="apply-badge apply-badge-applied">지원완료</span>
												</c:when>
												<c:when test="${ap.apply_status == 'REVIEWING'}">
													<span class="apply-badge apply-badge-reviewing">검토중</span>
												</c:when>
												<c:when test="${ap.apply_status == 'PASSED'}">
													<span class="apply-badge apply-badge-passed">합격</span>
												</c:when>
												<c:when test="${ap.apply_status == 'FAILED'}">
													<span class="apply-badge apply-badge-failed">불합격</span>
												</c:when>
											</c:choose></td>
										<td><a
											href="${pageContext.request.contextPath}/company/resumeView.do?resume_num=${ap.resume_num}&apply_num=${ap.apply_num}"
											class="btn-resume"> <i class="bi bi-file-earmark-text"></i>${ap.resume_title}
										</a></td>
										<td>
											<button class="btn-icon btn-bookmark"
												data-user-num="${ap.user_num}"
												data-bookmarked="${ap.is_bookmarked == 'Y' ? 'true' : 'false'}">
												<img src="${pageContext.request.contextPath}/images/${ap.is_bookmarked == 'Y' ? 'bookmarked.png' : 'unbookmark.png'}"
													alt="북마크" class="bookmark-img" width="20" height="20">
											</button>
										</td>
										<td>
											<button class="btn-icon"
											        title="채팅"
											        onclick="startChat(${ap.user_num}, ${ap.post_num})">
											    <i class="bi bi-chat-dots"></i>
											</button>
										</td>
										<td><select class="apply-status-select"
											onchange="changeStatus(${ap.apply_num}, this.value)">
												<option value="APPLIED" disabled>지원완료</option>
												<option value="REVIEWING"
													${ap.apply_status == 'REVIEWING' ? 'selected' : ''}
													${ap.apply_status == 'APPLIED' ? '' : 'disabled'}>검토중</option>
												<option value="PASSED"
													${ap.apply_status == 'PASSED'  ? 'selected' : ''}
													${ap.apply_status != 'REVIEWING' && ap.apply_status != 'PASSED' ? 'disabled' : ''}>합격</option>
												<option value="FAILED"
													${ap.apply_status == 'FAILED'  ? 'selected' : ''}
													${ap.apply_status != 'REVIEWING' && ap.apply_status != 'FAILED' ? 'disabled' : ''}>불합격</option>
										</select></td>
									</tr>
								</c:forEach>
							</c:otherwise>
						</c:choose>
					</tbody>
				</table>
			</div>

			<%-- 페이지네이션 --%>
			<c:if test="${not empty page}">
				<div class="myjob-pagination">${page}</div>
			</c:if>

		</div>
		<%-- /content-area --%>
	</div>

	<jsp:include page="/WEB-INF/views/common/footer.jsp" />

	<!-- 상태 변경 hidden form -->
	<form id="statusForm"
		action="${pageContext.request.contextPath}/company/applyStatusChange.do"
		method="post">
		<input type="hidden" name="apply_num" id="statusApplyNum"> <input
			type="hidden" name="apply_status" id="statusApplyStatus">
	</form>

	<script>
function changeStatus(apply_num, status) {
	if (!confirm("상태를 변경하시겠습니까?")) return;
	document.getElementById("statusApplyNum").value = apply_num;
	document.getElementById("statusApplyStatus").value = status;
	document.getElementById("statusForm").submit();
}

$(function() {
    /* ── 북마크 토글 ── */
    $(document).on('click', '.btn-bookmark', function() {
        const $btn    = $(this);
        const userNum = $btn.data('user-num');
        const ctx     = '${pageContext.request.contextPath}';

        $.ajax({
            url     : ctx + '/bookmark/companyBookmarkToggle.do',
            type    : 'POST',
            data    : { user_num: userNum },
            dataType: 'json',
            success: function(data) {
                if (data.result === 'OK') {
                    // 같은 user_num을 가진 모든 북마크 버튼 동기화
                    $('.btn-bookmark[data-user-num="' + userNum + '"]').each(function() {
                        const $b = $(this);
                        const $i = $b.find('.bookmark-img');
                        if (data.bookmarked) {
                            $i.attr('src', ctx + '/images/bookmarked.png');
                            $b.data('bookmarked', 'true').addClass('bookmarked');
                        } else {
                            $i.attr('src', ctx + '/images/unbookmark.png');
                            $b.data('bookmarked', 'false').removeClass('bookmarked');
                        }
                    });
                }
            },
            error: function() {
                alert('북마크 처리 중 오류가 발생했습니다.');
            }
        });
    });
});

function startChat(userNum, postNum) {
    fetch('${pageContext.request.contextPath}/chat/startChat.do', {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: 'user_num=' + userNum + '&post_num=' + postNum
    })
    .then(res => res.json())
    .then(data => {
        if (data.result === 'success') {
            openChatRoomAfterStart(data.room_num);
        } else {
            alert('채팅방 생성에 실패했습니다.');
        }
    })
    .catch(error => {
        console.error(error);
        alert('채팅방 생성 중 오류가 발생했습니다.');
    });
}

function openChatRoomAfterStart(roomNum) {
    const modal = document.getElementById('notificationModal');

    if (!modal) {
        alert('채팅 모달을 찾을 수 없습니다.');
        return;
    }

    modal.classList.add('active');

    const tabs = modal.querySelectorAll('.notification-tab');
    const noticeContent = modal.querySelector('#noticeContent');
    const chatContent = modal.querySelector('#chatContent');
    const chatListWrap = modal.querySelector('#chatListWrap');
    const chatDetailWrap = modal.querySelector('#chatDetailWrap');

    tabs.forEach(tab => {
        tab.classList.remove('active');
        if (tab.dataset.tab === 'chat') {
            tab.classList.add('active');
        }
    });

    noticeContent.classList.remove('active');
    chatContent.classList.add('active');

    chatListWrap.style.display = 'none';
    chatDetailWrap.style.display = 'block';
    chatDetailWrap.dataset.roomId = roomNum;

    modal.querySelector('#chatDetailName').innerText = '채팅';
    modal.querySelector('#chatDetailPost').innerText = '공고 관련 대화';

    loadChatMessages(modal, roomNum);
    connectChatSocket(modal, roomNum);
}
</script>
</body>
</html>
