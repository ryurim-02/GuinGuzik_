<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>잡아따 - 구직자 검색</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/MY.css">
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
</head>
<body>
<jsp:include page="/WEB-INF/views/common/header.jsp" />

<div class="page-wrap">
    <c:set var="menu" value="userSearch" scope="request"/>
    <jsp:include page="companySidebar.jsp" />

    <div class="content-area">

        <!-- 헤더 -->
        <div class="myjob-header">
            <div class="myjob-title">
                <i class="bi bi-search"></i>
                구직자 검색
            </div>
            <span class="applicant-count-badge">
                <i class="bi bi-people"></i>
                총 ${totalCount}명
            </span>
        </div>

        <!-- 소분류 데이터 hidden select -->
        <select id="jobListData" style="display:none">
            <c:forEach var="job" items="${jobList}">
                <option value="${job.job_num}" data-sort="${job.job_sort}">${job.job_details_name}</option>
            </c:forEach>
        </select>
        <select id="regionListData" style="display:none">
            <c:forEach var="region" items="${regionList}">
                <option value="${region.region_num}" data-sort="${region.region_sort}">${region.region_details_name}</option>
            </c:forEach>
        </select>

        <!-- 검색 필터 -->
        <div class="usersearch-filter-wrap">
            <form action="${pageContext.request.contextPath}/company/userSearch.do" method="get" id="searchForm">
                <div class="usersearch-filter-row">
                    <select id="jobMain" class="usersearch-select" onchange="updateJobSub()">
                        <option value="0">전체 직무</option>
                        <c:forEach var="job" items="${jobMainList}">
                            <option value="${job.job_sort}">${job.job_name}</option>
                        </c:forEach>
                    </select>
                    <select id="jobSub" name="job_num" class="usersearch-select">
                        <option value="0">전체 소분류</option>
                    </select>
                    <select id="regionMain" class="usersearch-select" onchange="updateRegionSub()">
                        <option value="0">전체 지역</option>
                        <c:forEach var="region" items="${regionMainList}">
                            <option value="${region.region_sort}">${region.region_name}</option>
                        </c:forEach>
                    </select>
                    <select id="regionSub" name="region_num" class="usersearch-select">
                        <option value="0">전체 소분류</option>
                    </select>
                    <div class="usersearch-keyword-wrap">
                        <input type="text" name="keyword" class="usersearch-input"
                               placeholder="이름 검색" value="${keyword}">
                        <button type="submit" class="usersearch-btn">
                            <i class="bi bi-search"></i> 검색
                        </button>
                    </div>
                </div>
            </form>
        </div>

        <!-- 테이블 -->
        <div class="myjob-table-wrap">
            <table class="myjob-table">
                <thead>
                    <tr>
                        <th>이름</th>
                        <th>직무</th>
                        <th>지역</th>
                        <th>북마크</th>
                        <th>채팅</th>
                        <th>상세</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${empty list}">
                            <tr>
                                <td colspan="6" class="empty-cell">
                                    <i class="bi bi-people"></i>
                                    검색 결과가 없습니다.
                                </td>
                            </tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="u" items="${list}">
                            <tr>
                                <td><span class="applicant-name">${u.user_name}</span></td>
                                <td>${u.job_details_name}</td>
                                <td>${u.region_details_name}</td>
                                <td>
                                    <button class="btn-icon btn-bookmark ${u.is_bookmarked == 'Y' ? 'bookmarked' : ''}"
                                            data-user-num="${u.user_num}"
                                            data-bookmarked="${u.is_bookmarked == 'Y' ? 'true' : 'false'}">
                                        <img src="${pageContext.request.contextPath}/images/${u.is_bookmarked == 'Y' ? 'bookmarked.png' : 'unbookmark.png'}"
                                             alt="북마크" class="bookmark-img" width="20" height="20">
                                    </button>
                                </td>
                                <td>
                                    <button class="btn-icon"
									        title="채팅"
									        onclick="openJobSelectModal(${u.user_num})">
									    <i class="bi bi-chat-dots"></i>
									</button>
                                </td>
                                <td>
                                    <button class="btn-edit" onclick="openResumeModal(${u.user_num})">
                                        <i class="bi bi-person"></i> 상세보기
                                    </button>
                                </td>
                            </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>

        <!-- 페이지네이션 -->
        <c:if test="${not empty page}">
            <div class="myjob-pagination">${page}</div>
        </c:if>

    </div><%-- /content-area --%>
</div>

<!-- 이력서 모달 -->
<div class="resume-modal-bg" id="resumeModalBg">
    <div class="resume-modal">
        <div class="resume-modal-header">
            <span class="resume-modal-title">
                <i class="bi bi-file-earmark-person"></i>
                이력서 열람
            </span>
            <button class="resume-modal-close" id="modalCloseBtn">
                <i class="bi bi-x-lg"></i>
            </button>
        </div>
        <div class="resume-modal-body" id="resumeModalBody">
        </div>
    </div>
</div>

<!-- 공고 선택 모달 -->
<div class="resume-modal-bg" id="jobSelectModalBg">
    <div class="resume-modal" style="max-width:520px;">
        <div class="resume-modal-header">
            <span class="resume-modal-title">
                <i class="bi bi-briefcase"></i>
                채팅할 공고 선택
            </span>
            <button class="resume-modal-close" onclick="closeJobSelectModal()">
                <i class="bi bi-x-lg"></i>
            </button>
        </div>
        <div class="resume-modal-body" id="jobSelectModalBody">
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />

<script>
const selectedJobNum    = ${job_num};
const selectedRegionNum = ${region_num};
const ctx = '${pageContext.request.contextPath}';

/* ── 소분류 연동 ── */
function updateJobSub() {
    const sort = parseInt($('#jobMain').val());
    const sub  = $('#jobSub');
    sub.html('<option value="0">전체 소분류</option>');
    if (sort === 0) return;
    $('#jobListData option').each(function() {
        if (parseInt($(this).data('sort')) === sort) {
            const selected = parseInt($(this).val()) === selectedJobNum ? 'selected' : '';
            sub.append('<option value="' + $(this).val() + '" ' + selected + '>' + $(this).text() + '</option>');
        }
    });
}

function updateRegionSub() {
    const sort = parseInt($('#regionMain').val());
    const sub  = $('#regionSub');
    sub.html('<option value="0">전체 소분류</option>');
    if (sort === 0) return;
    $('#regionListData option').each(function() {
        if (parseInt($(this).data('sort')) === sort) {
            const selected = parseInt($(this).val()) === selectedRegionNum ? 'selected' : '';
            sub.append('<option value="' + $(this).val() + '" ' + selected + '>' + $(this).text() + '</option>');
        }
    });
}

/* ── 북마크 토글 ── */
$(document).on('click', '.btn-bookmark', function() {
    const $btn    = $(this);
    const userNum = $btn.data('user-num');
    const $img    = $btn.find('.bookmark-img');

    $.ajax({
        url     : ctx + '/bookmark/companyBookmarkToggle.do',
        type    : 'POST',
        data    : { user_num: userNum },
        dataType: 'json',
        success: function(data) {
            if (data.result === 'OK') {
                if (data.bookmarked) {
                    $img.attr('src', ctx + '/images/bookmarked.png');
                    $btn.data('bookmarked', 'true').addClass('bookmarked');
                } else {
                    $img.attr('src', ctx + '/images/unbookmark.png');
                    $btn.data('bookmarked', 'false').removeClass('bookmarked');
                }
            }
        },
        error: function() {
            alert('북마크 처리 중 오류가 발생했습니다.');
        }
    });
});

/* ── 이력서 모달 ── */
function openResumeModal(userNum) {
    $('#resumeModalBody').html(
        '<div class="resume-modal-loading"><i class="bi bi-arrow-repeat"></i> 불러오는 중...</div>'
    );
    $('#resumeModalBg').css('display', 'flex');
    $('body').css('overflow', 'hidden');

    $.ajax({
        url     : ctx + '/company/userDetail.do',
        type    : 'GET',
        data    : { user_num: userNum },
        dataType: 'json',
        success : function(data) {
            if (data.result === 'NO_RESUME') {
                $('#resumeModalBody').html(
                    '<div class="resume-modal-empty"><i class="bi bi-inbox"></i><p>공개된 이력서가 없습니다.</p></div>'
                );
                return;
            }
            if (data.result !== 'OK') {
                $('#resumeModalBody').html(
                    '<div class="resume-modal-empty"><i class="bi bi-exclamation-circle"></i><p>오류가 발생했습니다.</p></div>'
                );
                return;
            }

            // 경력 목록 HTML
            let careerHtml = '';
            if (data.careerList && data.careerList.length > 0) {
                $.each(data.careerList, function(i, c) {
                    careerHtml +=
                        '<div class="career-item">' +
                            '<div class="career-header">' +
                                '<span class="career-company">' + (c.company_name || '') + '</span>' +
                                '<span class="career-period">' + (c.start_date || '') + ' ~ ' + (c.end_date || '현재') + '</span>' +
                            '</div>' +
                            (c.job_desc ? '<div class="career-desc">' + c.job_desc + '</div>' : '') +
                        '</div>';
                });
            } else {
                careerHtml = '<div class="resume-empty">등록된 경력이 없습니다.</div>';
            }

            $('#resumeModalBody').html(
                '<div class="resume-modal-section">' +
                    '<div class="resume-modal-section-title"><i class="bi bi-person-circle"></i> 기본 정보</div>' +
                    '<div class="resume-modal-grid">' +
                        '<div class="resume-modal-field">' +
                            '<span class="resume-field-label">이력서 제목</span>' +
                            '<span class="resume-field-value resume-main-title">' + (data.resume_title || '-') + '</span>' +
                        '</div>' +
                        '<div class="resume-modal-field">' +
                            '<span class="resume-field-label">학력</span>' +
                            '<span class="resume-field-value">' + (data.resume_education || '-') + '</span>' +
                        '</div>' +
                        '<div class="resume-modal-field">' +
                            '<span class="resume-field-label">보유 기술</span>' +
                            '<span class="resume-field-value">' + (data.resume_skill || '-') + '</span>' +
                        '</div>' +
                    '</div>' +
                '</div>' +
                '<div class="resume-modal-section">' +
                    '<div class="resume-modal-section-title"><i class="bi bi-chat-left-text"></i> 자기소개</div>' +
                    '<div class="resume-introduce">' + (data.resume_introduce || '자기소개가 없습니다.') + '</div>' +
                '</div>' +
                '<div class="resume-modal-section">' +
                    '<div class="resume-modal-section-title"><i class="bi bi-briefcase"></i> 경력 사항</div>' +
                    '<div class="career-list">' + careerHtml + '</div>' +
                '</div>'
            );
        },
        error: function() {
            $('#resumeModalBody').html(
                '<div class="resume-modal-empty"><i class="bi bi-exclamation-circle"></i><p>오류가 발생했습니다.</p></div>'
            );
        }
    });
}

function closeResumeModal() {
    $('#resumeModalBg').css('display', 'none');
    $('body').css('overflow', '');
}

/* ── 이벤트 바인딩 ── */
$(function() {
    // 닫기 버튼
    $('#modalCloseBtn').on('click', closeResumeModal);

    // 배경 클릭 시 닫기
    $('#resumeModalBg').on('click', function(e) {
        if ($(e.target).is('#resumeModalBg')) closeResumeModal();
    });

    // 페이지 로드 시 선택값 복원
    if (selectedJobNum > 0) {
        const $srcOpt = $('#jobListData option[value="' + selectedJobNum + '"]');
        if ($srcOpt.length) {
            $('#jobMain').val($srcOpt.data('sort'));
            updateJobSub();
        }
    }
    if (selectedRegionNum > 0) {
        const $srcOpt = $('#regionListData option[value="' + selectedRegionNum + '"]');
        if ($srcOpt.length) {
            $('#regionMain').val($srcOpt.data('sort'));
            updateRegionSub();
        }
    }
});

let selectedChatUserNum = null;

function openJobSelectModal(userNum) {
    selectedChatUserNum = userNum;

    $('#jobSelectModalBody').html(
        '<div class="resume-modal-loading"><i class="bi bi-arrow-repeat"></i> 공고 목록 불러오는 중...</div>'
    );

    $('#jobSelectModalBg').css('display', 'flex');

    $.ajax({
        url: ctx + '/company/myJobJson.do',
        type: 'GET',
        dataType: 'json',
        success: function(data) {
            if (data.result === 'logout') {
                $('#jobSelectModalBody').html(
                    '<div class="resume-modal-empty"><p>로그인 후 이용 가능합니다.</p></div>'
                );
                return;
            }

            if (data.result !== 'success') {
                $('#jobSelectModalBody').html(
                    '<div class="resume-modal-empty"><p>공고 목록을 불러오지 못했습니다.</p></div>'
                );
                return;
            }

            if (!data.posts || data.posts.length === 0) {
                $('#jobSelectModalBody').html(
                    '<div class="resume-modal-empty"><p>등록된 공고가 없습니다.</p></div>'
                );
                return;
            }

            let html = '';

            $.each(data.posts, function(index, post) {
                html +=
                    '<div class="career-item" style="cursor:pointer;" onclick="selectJobForChat(' +
                    post.post_num +
                    ')">' +
                        '<div class="career-header">' +
                            '<span class="career-company">' + escapeHtml(post.post_title) + '</span>' +
                            '<span class="career-period">' + escapeHtml(post.end_date || '') + '</span>' +
                        '</div>' +
                        '<div class="career-desc">' +
                            escapeHtml(post.contract || '') +
                        '</div>' +
                    '</div>';
            });

            $('#jobSelectModalBody').html(html);
        },
        error: function() {
            $('#jobSelectModalBody').html(
                '<div class="resume-modal-empty"><p>공고 목록 조회 중 오류가 발생했습니다.</p></div>'
            );
        }
    });
}

function closeJobSelectModal() {
    $('#jobSelectModalBg').css('display', 'none');
    selectedChatUserNum = null;
}

function selectJobForChat(postNum) {
    if (!selectedChatUserNum) {
        alert('구직자 정보가 없습니다.');
        return;
    }

    const userNum = selectedChatUserNum;

    closeJobSelectModal();

    startChat(userNum, postNum);
}

function startChat(userNum, postNum) {
    fetch(ctx + '/chat/startChat.do', {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: 'user_num=' + encodeURIComponent(userNum) +
              '&post_num=' + encodeURIComponent(postNum)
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

function escapeHtml(value) {
    if (value == null) return '';

    return String(value)
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;')
        .replaceAll("'", '&#039;');
}
</script>
</body>
</html>
