<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>회원정보 수정 - 잡아따</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/MB.css?v=2.0" type="text/css">
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script src="//t1.daumcdn.net/mapjsapi/bundle/postcode/prod/postcode.v2.js"></script>
<style>
.update-card {
  background: #fff; border-radius: 24px;
  padding: 40px; box-shadow: 0 10px 40px rgba(0,0,0,0.05);
  margin-bottom: 20px;
}
.update-section { margin-bottom: 36px; padding-bottom: 28px; border-bottom: 1px solid #f1f5f9; }
.update-section:last-of-type { border-bottom: none; margin-bottom: 0; }
.update-section-title {
  font-size: 17px; font-weight: 700; color: #1e293b;
  margin-bottom: 22px; display: flex; align-items: center; gap: 8px;
}
.update-section-title i { color: #2c5fff; }

.fg-row { display: grid; grid-template-columns: 1fr 1fr; gap: 20px 28px; }
.fg-row.one { grid-template-columns: 1fr; gap: 16px; }
.fg-row.full { grid-column: 1 / -1; }
.fg { display: flex; flex-direction: column; gap: 8px; }
.fg label { font-size: 14px; font-weight: 700; color: #475569; }
.fg label .req { color: #ef4444; margin-left: 3px; }

.fi {
  display: block !important; width: 100% !important;
  height: 54px !important; padding: 0 18px !important;
  font-size: 15px !important; font-family: inherit !important;
  color: #1e293b !important; background: #f8fafc !important;
  border: 1.5px solid #e2e8f0 !important;
  border-radius: 14px !important; outline: none !important;
  box-shadow: none !important; transition: 0.2s !important;
}
.fi:focus { border-color: #2c5fff !important; background: #fff !important; box-shadow: 0 0 0 4px rgba(44,95,255,0.1) !important; }
.fi.err   { border-color: #ef4444 !important; }
.err-msg  { font-size: 12px; color: #ef4444; display: none; margin-top: 4px; }

/* 카테고리 세로 배치 */
.category-stack { display: flex; flex-direction: column; gap: 10px; }
.category-stack .fi { height: 54px !important; }

.addr-row { display: flex; gap: 10px; }
.addr-row .fi { flex: 1; }
.btn-zip {
  flex-shrink: 0; height: 54px; padding: 0 18px;
  font-size: 14px; font-weight: 600; font-family: inherit;
  background: #f1f5f9; color: #1e293b;
  border: none; border-radius: 14px; cursor: pointer; white-space: nowrap;
}
.btn-zip:hover { background: #e2e8f0; }

/* 비밀번호 강도 */
.pw-strength { height: 4px; border-radius: 2px; margin-top: 6px; background: #e2e8f0; overflow: hidden; }
.pw-strength-bar { height: 100%; width: 0; border-radius: 2px; transition: 0.3s; }
.pw-hint { font-size: 12px; color: #94a3b8; margin-top: 4px; }

.update-actions { display: flex; gap: 15px; margin-top: 8px; }
.btn-update-cancel {
  flex: 1; height: 58px; background: #f1f5f9; color: #475569;
  border: none; border-radius: 16px; font-size: 16px; font-weight: 600;
  cursor: pointer; font-family: inherit;
}
.btn-update-save {
  flex: 2; height: 58px; background: #2c5fff; color: #fff;
  border: none; border-radius: 16px; font-size: 16px; font-weight: 700;
  cursor: pointer; font-family: inherit; transition: 0.2s;
}
.btn-update-save:hover { background: #1a4cd8; transform: translateY(-2px); }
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
        <li><a href="${pageContext.request.contextPath}/jobseeker/applicationList.do"><i class="bi bi-clipboard-check"></i> 입사지원 현황</a></li>
        <li><a href="${pageContext.request.contextPath}/jobseeker/bookmarkList.do"><i class="bi bi-star"></i> 관심 공고</a></li>
        <li class="active"><a href="${pageContext.request.contextPath}/jobseeker/updateUserForm.do"><i class="bi bi-pencil-square"></i> 회원정보수정</a></li>
        <li><a href="${pageContext.request.contextPath}/inquiry/inquiryList.do"><i class="bi bi-chat-dots"></i> 문의하기</a></li>
        <li class="logout-item"><a href="${pageContext.request.contextPath}/member/logout.do"><i class="bi bi-box-arrow-right"></i> 로그아웃</a></li>
      </ul>
    </aside>

    <!-- 메인 -->
    <main class="jb-main">
      <div class="main-header">
        <div class="main-title">
          <i class="bi bi-person-gear" style="color:#2c5fff;"></i> 회원정보 수정
        </div>
      </div>

      <c:if test="${not empty error_msg}">
        <div style="background:#fff5f5;border:1px solid #fca5a5;color:#ef4444;
                    border-radius:14px;padding:14px 20px;margin-bottom:20px;font-size:14px;">
          ${error_msg}
        </div>
      </c:if>

      <form id="updateForm" action="${pageContext.request.contextPath}/jobseeker/updateUser.do" method="post">

        <div class="update-card">

          <!-- ── 기본 정보 ── -->
          <div class="update-section">
            <div class="update-section-title"><i class="bi bi-person-fill"></i> 기본 정보</div>
            <div class="fg-row">
              <div class="fg">
                <label>이름</label>
                <input type="text" name="user_name" class="fi" value="${member.user_name}" placeholder="이름">
              </div>
              <div class="fg">
                <label>생년월일</label>
                <%-- YYYYMMDD → yyyy-MM-dd 변환 --%>
                <%
                  String rawBirth = (request.getAttribute("member") != null)
                    ? ((kr.member.dao.MemberVO)request.getAttribute("member")).getUser_birth_dt() : null;
                  String fmtBirth = "";
                  if (rawBirth != null && rawBirth.length() == 8) {
                    fmtBirth = rawBirth.substring(0,4)+"-"+rawBirth.substring(4,6)+"-"+rawBirth.substring(6,8);
                  }
                %>
                <input type="date" name="user_birth_dt" id="user_birth_dt" class="fi"
                  value="<%= fmtBirth %>">
              </div>
              <div class="fg">
                <label>성별</label>
                <select name="user_gender_cd" class="fi">
                  <option value="M" ${member.user_gender_cd.toString() == 'M' ? 'selected' : ''}>남성</option>
                  <option value="F" ${member.user_gender_cd.toString() == 'F' ? 'selected' : ''}>여성</option>
                </select>
              </div>
              <div class="fg">
                <label>전화번호 <span class="req">*</span></label>
                <input type="tel" name="user_phone" id="user_phone" class="fi"
                  value="${member.user_phone}" placeholder="010-0000-0000" maxlength="13">
                <span id="msg_phone" class="err-msg"></span>
              </div>
              <div class="fg fg-row full" style="grid-column:1/-1;">
                <label>이메일 <span class="req">*</span></label>
                <input type="email" name="user_email" id="user_email" class="fi"
                  value="${member.user_email}" placeholder="example@email.com" maxlength="30">
                <span id="msg_email" class="err-msg"></span>
              </div>
            </div>
          </div>

          <!-- ── 비밀번호 변경 ── -->
          <div class="update-section">
            <div class="update-section-title"><i class="bi bi-lock-fill"></i> 비밀번호 변경 <small style="font-size:13px;font-weight:400;color:#94a3b8;">(변경 시에만 입력)</small></div>
            <div class="fg-row">
              <div class="fg">
                <label>새 비밀번호</label>
                <input type="password" name="new_passwd" id="new_passwd" class="fi" placeholder="새 비밀번호 입력">
                <div class="pw-strength"><div class="pw-strength-bar" id="pw-bar"></div></div>
                <div class="pw-hint" id="pw-hint"></div>
              </div>
              <div class="fg">
                <label>새 비밀번호 확인</label>
                <input type="password" name="new_passwd_confirm" id="new_passwd_confirm" class="fi" placeholder="비밀번호 재입력">
                <span id="msg_pw" class="err-msg"></span>
              </div>
            </div>
          </div>

          <!-- ── 직무 카테고리 ── -->
          <div class="update-section">
            <div class="update-section-title"><i class="bi bi-briefcase-fill"></i> 직무 카테고리</div>
            <div class="fg-row">
              <div class="fg">
                <label>직무</label>
                <div class="category-stack">
                  <%-- 대분류: job_sort=0(기타) 제외하고 렌더링, 맨 아래 기타 고정 --%>
                  <select id="mainJobCategory" name="job_sort" class="fi">
                    <option value="">대분류 선택</option>
                    <c:forEach var="jobMain" items="${jobMainList}">
                      <c:if test="${jobMain.job_sort != 0}">
                        <option value="${jobMain.job_sort}">${jobMain.job_name}</option>
                      </c:if>
                    </c:forEach>
                    <option value="0">기타</option>
                  </select>
                  <%-- 소분류: 대분류 기타 선택 시 hide --%>
                  <select id="subJobCategory" name="job_num" class="fi">
                    <option value="">소분류 선택</option>
                    <c:forEach var="job" items="${jobList}">
                      <c:if test="${job.job_sort != 0}">
                        <option value="${job.job_num}" data-sort="${job.job_sort}"
                          style="display:none;"
                          ${member.job_num == job.job_num ? 'selected' : ''}>${job.job_details_name}</option>
                      </c:if>
                    </c:forEach>
                  </select>
                </div>

                <%-- 기타 선택 시 등장 영역 --%>
                <div id="jobEtcBox" style="display:none; margin-top:8px;">
                  <div class="category-stack">
                    <%-- 대분류 select2: job_sort=0 제외 --%>
                    <select id="jobEtcMainSelect" class="fi">
                      <option value="">대분류 선택</option>
                      <c:forEach var="jobMain" items="${jobMainList}">
                        <c:if test="${jobMain.job_sort != 0}">
                          <option value="${jobMain.job_sort}">${jobMain.job_name}</option>
                        </c:if>
                      </c:forEach>
                      <option value="ETC_MAIN">기타 (직접입력)</option>
                    </select>
                    <%-- 소분류 텍스트 input (대분류 선택 후 등장) --%>
                    <input type="text" id="jobEtcDetailsInput" name="job_add_details_name"
                           class="fi" placeholder="소분류 직접 입력" style="display:none;" disabled>
                  </div>
                  <%-- 대분류도 기타 선택 시 등장 --%>
                  <div id="jobEtcMainBox" style="display:none; margin-top:8px;">
                    <input type="text" id="jobEtcMainInput" name="job_add_name"
                           class="fi" placeholder="대분류 직접 입력" disabled>
                  </div>
                  <input type="hidden" id="jobAddNameHidden" name="job_add_name" disabled>
                  <input type="hidden" id="jobEtcNumHidden" name="job_num" value="101" disabled>
                  <input type="hidden" id="isJobEtcHidden" name="is_job_etc" value="Y" disabled>
                </div>

                <span id="msg_job" class="err-msg"></span>
              </div>

              <!-- ── 지역 카테고리 ── -->
              <div class="fg">
                <label>지역</label>
                <div class="category-stack">
                  <select id="mainRegionCategory" name="region_sort" class="fi">
                    <option value="">대분류 선택</option>
                    <c:forEach var="regionMain" items="${regionMainList}">
                      <option value="${regionMain.region_sort}">${regionMain.region_name}</option>
                    </c:forEach>
                  </select>
                  <select id="subRegionCategory" name="region_num" class="fi">
                    <option value="">소분류 선택</option>
                    <c:forEach var="region" items="${regionList}">
                      <option value="${region.region_num}" data-sort="${region.region_sort}"
                        style="display:none;"
                        ${member.region_num == region.region_num ? 'selected' : ''}>${region.region_details_name}</option>
                    </c:forEach>
                  </select>
                </div>
                <span id="msg_region" class="err-msg"></span>
              </div>
            </div>
          </div>

          <!-- ── 주소 ── -->
          <div class="update-section">
            <div class="update-section-title"><i class="bi bi-geo-alt-fill"></i> 주소</div>
            <div class="fg-row one">
              <div class="fg">
                <label>우편번호</label>
                <div class="addr-row">
                  <input type="text" name="user_zipcode" id="user_zipcode" class="fi"
                    value="${member.user_zipcode}" readonly placeholder="우편번호" maxlength="10">
                  <button type="button" class="btn-zip" onclick="execDaumPostcode()">우편번호 검색</button>
                </div>
              </div>
              <div class="fg">
                <label>기본주소</label>
                <input type="text" name="user_addr1" id="user_addr1" class="fi"
                  value="${member.user_addr1}" readonly placeholder="기본주소" maxlength="100">
              </div>
              <div class="fg">
                <label>나머지 주소</label>
                <input type="text" name="user_addr2" id="user_addr2" class="fi"
                  value="${member.user_addr2}" placeholder="나머지 주소 입력" maxlength="50">
              </div>
            </div>
          </div>

        </div><%-- /update-card --%>

        <div class="update-actions">
          <button type="button" class="btn-update-cancel" onclick="history.back()">취소</button>
          <button type="submit" class="btn-update-save">저장하기</button>
        </div>

      </form>
    </main>
  </div>

  <jsp:include page="/WEB-INF/views/common/footer.jsp"/>

<script>
/* ── 오늘 날짜 max 설정 (생년월일) ── */
var today = new Date().toISOString().split('T')[0];
document.getElementById('user_birth_dt').setAttribute('max', today);

/* ── 전화번호 자동 하이픈 ── */
$('#user_phone').on('input', function() {
  var v = $(this).val().replace(/[^0-9]/g,'');
  if (v.length <= 3)      $(this).val(v);
  else if (v.length <= 7) $(this).val(v.slice(0,3)+'-'+v.slice(3));
  else                    $(this).val(v.slice(0,3)+'-'+v.slice(3,7)+'-'+v.slice(7,11));
});

/* ── 비밀번호 강도 ── */
$('#new_passwd').on('input', function() {
  var v = $(this).val();
  var bar  = document.getElementById('pw-bar');
  var hint = document.getElementById('pw-hint');
  if (!v) { bar.style.width='0'; bar.style.background='#e2e8f0'; hint.textContent=''; return; }
  var score = 0;
  if (v.length >= 8) score++;
  if (/[A-Z]/.test(v)) score++;
  if (/[0-9]/.test(v)) score++;
  if (/[^A-Za-z0-9]/.test(v)) score++;
  var colors = ['#ef4444','#f97316','#eab308','#22c55e'];
  var labels = ['매우 약함','약함','보통','강함'];
  var w = [25,50,75,100];
  bar.style.width = w[score-1]+'%';
  bar.style.background = colors[score-1];
  hint.textContent = '비밀번호 강도: ' + labels[score-1];
  hint.style.color = colors[score-1];
});

/* ── 비밀번호 확인 실시간 ── */
$('#new_passwd_confirm').on('input', function() {
  var pw  = $('#new_passwd').val();
  var cfm = $(this).val();
  var msg = document.getElementById('msg_pw');
  if (!cfm) { msg.style.display='none'; return; }
  if (pw === cfm) {
    msg.style.display='none';
    $(this).removeClass('err');
  } else {
    msg.textContent='비밀번호가 일치하지 않습니다.';
    msg.style.display='block';
    $(this).addClass('err');
  }
});

/* ── 기타 영역 표시/숨김 ── */
var showJobEtcBox = function() {
  $('#jobEtcBox').show();
  $('#jobEtcNumHidden').prop('disabled', false);
  $('#isJobEtcHidden').prop('disabled', false);
  $('#subJobCategory').prop('disabled', true);
};
var hideJobEtcBox = function() {
  $('#jobEtcBox').hide();
  $('#jobEtcNumHidden').prop('disabled', true);
  $('#isJobEtcHidden').prop('disabled', true);
  $('#subJobCategory').prop('disabled', false);
  $('#jobEtcMainSelect').val('');
  $('#jobEtcMainInput').val('').prop('disabled', true);
  $('#jobEtcMainBox').hide();
  $('#jobAddNameHidden').val('').prop('disabled', true);
  $('#jobEtcDetailsInput').val('').hide().prop('disabled', true);
};
hideJobEtcBox(); // 초기화

/* ── 직무 카테고리 필터 + 기존 선택값 복원 ── */
$(function() {
  var selJobNum = parseInt('${member.job_num}') || 0;

  if (selJobNum === 101) {
    // 기존값이 기타(101)이면 기타 모드로 복원
    $('#mainJobCategory').val('0');
    $('#subJobCategory').hide().val('');
    showJobEtcBox();
  } else if (selJobNum > 0) {
    // 일반 직무 복원
    var selSort = $('#subJobCategory option[value="'+selJobNum+'"]').data('sort');
    if (selSort) {
      $('#mainJobCategory').val(selSort);
      $('#subJobCategory option').each(function() {
        $(this).toggle($(this).val()==='' || $(this).data('sort')==selSort);
      });
      $('#subJobCategory').val(selJobNum);
    }
  }

  // 기존 region_num으로 대분류 복원
  var selRegionNum = '${member.region_num}';
  if (selRegionNum && selRegionNum !== '0') {
    var selSort = $('#subRegionCategory option[value="'+selRegionNum+'"]').data('sort');
    if (selSort) {
      $('#mainRegionCategory').val(selSort);
      $('#subRegionCategory option').each(function() {
        $(this).toggle($(this).val()==='' || $(this).data('sort')==selSort);
      });
      $('#subRegionCategory').val(selRegionNum);
    }
  }
});

/* ── 직무 대분류 변경 ── */
$('#mainJobCategory').change(function() {
  var sel = $(this).val();
  $(this).removeClass('err');
  $('#msg_job').hide();
  if (sel === '0') {
    $('#subJobCategory').hide().val('');
    showJobEtcBox();
  } else {
    $('#subJobCategory').show();
    $('#subJobCategory').val('').removeClass('err').find('option').each(function() {
      $(this).toggle($(this).val()==='' || $(this).data('sort')==sel);
    });
    hideJobEtcBox();
  }
});

/* ── 기타 영역 대분류 select 변경 ── */
$('#jobEtcMainSelect').change(function() {
  var val = $(this).val();
  $('#jobEtcDetailsInput').val('');
  if (val === '') {
    $('#jobEtcDetailsInput').hide().prop('disabled', true);
    $('#jobEtcMainBox').hide();
    $('#jobEtcMainInput').val('').prop('disabled', true);
    $('#jobAddNameHidden').val('').prop('disabled', true);
  } else if (val === 'ETC_MAIN') {
    $('#jobEtcMainBox').show();
    $('#jobEtcMainInput').prop('disabled', false);
    $('#jobAddNameHidden').prop('disabled', true);
    $('#jobEtcDetailsInput').show().prop('disabled', false);
  } else {
    $('#jobEtcMainBox').hide();
    $('#jobEtcMainInput').val('').prop('disabled', true);
    $('#jobAddNameHidden').val($('#jobEtcMainSelect option:selected').text()).prop('disabled', false);
    $('#jobEtcDetailsInput').show().prop('disabled', false);
  }
});

$('#subJobCategory').change(function() {
  if ($(this).val()) { $(this).removeClass('err'); $('#msg_job').hide(); }
});

$('#mainRegionCategory').change(function() {
  var sel = $(this).val();
  $(this).removeClass('err');
  $('#subRegionCategory').val('').removeClass('err').find('option').each(function() {
    $(this).toggle($(this).val()==='' || $(this).data('sort')==sel);
  });
  $('#msg_region').hide();
});

$('#subRegionCategory').change(function() {
  if ($(this).val()) { $(this).removeClass('err'); $('#msg_region').hide(); }
});

/* ── 폼 제출 유효성 검사 ── */
document.getElementById('updateForm').addEventListener('submit', function(e) {
  var ok = true;

  // 이메일
  var email = document.getElementById('user_email');
  var msgE  = document.getElementById('msg_email');
  if (!email.value.trim()) {
    email.classList.add('err'); msgE.textContent='이메일을 입력하세요.'; msgE.style.display='block'; ok=false;
  } else { email.classList.remove('err'); msgE.style.display='none'; }

  // 전화번호
  var phone = document.getElementById('user_phone');
  var msgP  = document.getElementById('msg_phone');
  if (!phone.value.trim()) {
    phone.classList.add('err'); msgP.textContent='전화번호를 입력하세요.'; msgP.style.display='block'; ok=false;
  } else { phone.classList.remove('err'); msgP.style.display='none'; }

  // 생년월일 필수 + 미래 날짜 금지
  var birth    = document.getElementById('user_birth_dt');
  var birthVal = birth.value;
  if (!birthVal) {
    birth.classList.add('err');
    ok = false;
  } else if (birthVal > today) {
    birth.classList.add('err');
    ok = false;
  } else {
    birth.classList.remove('err');
  }

  // 비밀번호 확인 일치
  var pw  = document.getElementById('new_passwd').value;
  var pw2 = document.getElementById('new_passwd_confirm').value;
  var msgPw = document.getElementById('msg_pw');
  if (pw && pw !== pw2) {
    document.getElementById('new_passwd_confirm').classList.add('err');
    msgPw.textContent='비밀번호가 일치하지 않습니다.'; msgPw.style.display='block'; ok=false;
  }

  // 직무 카테고리
  var mainJob    = document.getElementById('mainJobCategory');
  var msgJob     = document.getElementById('msg_job');
  var isEtcMode  = document.getElementById('jobEtcBox').style.display !== 'none';
  mainJob.classList.remove('err'); msgJob.style.display='none';
  if (!mainJob.value) {
    mainJob.classList.add('err');
    msgJob.textContent='직무 대분류를 선택하세요.'; msgJob.style.display='block'; ok=false;
  } else if (isEtcMode) {
    var etcMain = document.getElementById('jobEtcMainSelect').value;
    if (!etcMain) {
      document.getElementById('jobEtcMainSelect').classList.add('err');
      msgJob.textContent='직무 대분류를 선택하세요.'; msgJob.style.display='block'; ok=false;
    } else if (etcMain === 'ETC_MAIN' && !document.getElementById('jobEtcMainInput').value.trim()) {
      document.getElementById('jobEtcMainInput').classList.add('err');
      msgJob.textContent='직무 대분류 이름을 입력하세요.'; msgJob.style.display='block'; ok=false;
    } else if (!document.getElementById('jobEtcDetailsInput').value.trim()) {
      document.getElementById('jobEtcDetailsInput').classList.add('err');
      msgJob.textContent='직무 소분류를 입력하세요.'; msgJob.style.display='block'; ok=false;
    }
  } else if (!document.getElementById('subJobCategory').value) {
    document.getElementById('subJobCategory').classList.add('err');
    msgJob.textContent='직무 소분류를 선택하세요.'; msgJob.style.display='block'; ok=false;
  }

  // 지역 카테고리
  var mainRegion = document.getElementById('mainRegionCategory');
  var subRegion  = document.getElementById('subRegionCategory');
  var msgRegion  = document.getElementById('msg_region');
  mainRegion.classList.remove('err'); subRegion.classList.remove('err'); msgRegion.style.display='none';
  if (!mainRegion.value) {
    mainRegion.classList.add('err');
    msgRegion.textContent='지역 대분류를 선택하세요.'; msgRegion.style.display='block'; ok=false;
  } else if (!subRegion.value) {
    subRegion.classList.add('err');
    msgRegion.textContent='지역 소분류를 선택하세요.'; msgRegion.style.display='block'; ok=false;
  }

  if (!ok) e.preventDefault();
});

/* ── 우편번호 API ── */
function execDaumPostcode() {
  new daum.Postcode({ oncomplete: function(data) {
    var addr = data.userSelectedType==='R' ? data.roadAddress : data.jibunAddress;
    var extra='';
    if(data.userSelectedType==='R'){
      if(data.bname!==''&&/[동|로|가]$/g.test(data.bname)) extra+=data.bname;
      if(data.buildingName!==''&&data.apartment==='Y') extra+=(extra!==''?', ':'')+data.buildingName;
      if(extra!=='') extra=' ('+extra+')';
    }
    document.getElementById('user_zipcode').value=data.zonecode;
    document.getElementById('user_addr1').value=addr+extra;
    document.getElementById('user_addr2').focus();
  }}).open();
}
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
