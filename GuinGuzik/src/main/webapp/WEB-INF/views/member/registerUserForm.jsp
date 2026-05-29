<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>회원 가입 - 잡아따</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/MB.css?v=1.9" type="text/css">
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script src="//t1.daumcdn.net/mapjsapi/bundle/postcode/prod/postcode.v2.js"></script>
<style>
  .category-flex { display: flex; gap: 10px; margin-bottom: 4px; }
  select {
    width: 100%; height: 54px;
    border: 1.5px solid #e2e8f0; border-radius: 14px;
    padding: 0 15px; font-size: 15px; background-color: #fff;
    transition: border-color 0.15s;
  }
  .star { color: #ef4444; margin-left: 2px; }
  .field-error { border-color: #ef4444 !important; }
  .err-msg { font-size: 12px; color: #ef4444; margin-top: 4px; display: none; }
</style>
</head>
<body>

  <jsp:include page="/WEB-INF/views/common/header.jsp"/>

  <div class="register-container">
    <div class="register-card">
      <h2 class="register-title">회원가입</h2>

      <form id="registerForm" action="${pageContext.request.contextPath}/member/registerUser.do" method="post">
        <input type="hidden" name="user_type" value="1">

        <!-- 아이디 -->
        <div class="form-group">
          <label for="user_id">아이디 <span class="star">★</span></label>
          <div class="input-flex">
            <input type="text" id="user_id" name="user_id" placeholder="영문+숫자 4~12자" maxlength="12">
            <button type="button" class="btn-side" id="id_check">중복체크</button>
          </div>
          <div id="message_id" style="font-size:12px; margin-top:5px;"></div>
        </div>

        <!-- 비밀번호 -->
        <div class="form-group">
          <label for="user_passwd">비밀번호 <span class="star">★</span></label>
          <input type="password" id="user_passwd" name="user_passwd"
            placeholder="8~20자, 대문자·숫자·특수문자 포함 권장">
        </div>

        <!-- 비밀번호 확인 -->
        <div class="form-group">
          <label for="user_passwd_confirm">비밀번호 확인 <span class="star">★</span></label>
          <input type="password" id="user_passwd_confirm" placeholder="비밀번호를 다시 입력하세요">
          <div id="message_pw" style="font-size:12px; margin-top:5px;"></div>
        </div>

        <hr style="border:0; border-top:1px solid #f1f5f9; margin:30px 0;">

        <!-- 이름 -->
        <div class="form-group">
          <label for="user_name">이름 <span class="star">★</span></label>
          <input type="text" id="user_name" name="user_name" placeholder="이름을 입력하세요">
          <div id="msg_name" class="err-msg"></div>
        </div>

        <!-- 이메일 (USER_EMAIL VARCHAR2(30)) -->
        <div class="form-group">
          <label for="user_email">이메일 <span class="star">★</span></label>
          <input type="email" id="user_email" name="user_email"
            placeholder="example@jobadda.com" maxlength="30">
          <div id="msg_email" class="err-msg"></div>
        </div>

        <!-- 생년월일 (USER_BIRTH_DT VARCHAR2(8)) -->
        <div class="form-group">
          <label for="user_birth_dt">생년월일 <span class="star">★</span></label>
          <input type="text" id="user_birth_dt" name="user_birth_dt"
            placeholder="YYYYMMDD (예: 19990101)" maxlength="8">
          <div id="msg_birth" class="err-msg"></div>
        </div>

        <!-- 전화번호 (USER_PHONE VARCHAR2(13)) -->
        <div class="form-group">
          <label for="user_phone">전화번호 <span class="star">★</span></label>
          <input type="text" id="user_phone" name="user_phone"
            placeholder="010-0000-0000" maxlength="13">
          <div id="msg_phone" class="err-msg"></div>
        </div>

        <!-- 주소 (USER_ZIPCODE/ADDR1/ADDR2) -->
        <div class="form-group">
          <label>주소 <span class="star">★</span></label>
          <div class="input-flex" style="margin-bottom:8px;">
            <input type="text" id="user_zipcode" name="user_zipcode"
              readonly placeholder="우편번호" maxlength="10">
            <button type="button" class="btn-side" onclick="execDaumPostcode()">우편번호 찾기</button>
          </div>
          <%-- ★ id를 user_addr1 / user_addr2 로 맞춤 --%>
          <input type="text" id="user_addr1" name="user_addr1"
            readonly placeholder="기본주소" style="margin-bottom:8px;" maxlength="100">
          <input type="text" id="user_addr2" name="user_addr2"
            placeholder="나머지 주소를 입력하세요" maxlength="50">
          <div id="msg_addr" class="err-msg"></div>
        </div>

        <hr style="border:0; border-top:1px solid #f1f5f9; margin:30px 0;">

        <!-- 직무 카테고리 (JOB_NUM) -->
        <div class="form-group">
          <label>직무 카테고리 <span class="star">★</span></label>

          <div class="category-flex">
            <select id="mainJobCategory" name="job_sort">
              <option value="">대분류 선택</option>
              <c:forEach var="jobMain" items="${jobMainList}">
                <c:if test="${jobMain.job_sort != 0}">
                  <option value="${jobMain.job_sort}">${jobMain.job_name}</option>
                </c:if>
              </c:forEach>
              <option value="0">기타</option>
            </select>
            <select id="subJobCategory" name="job_num">
              <option value="">소분류 선택</option>
              <c:forEach var="job" items="${jobList}">
                <option value="${job.job_num}" data-sort="${job.job_sort}"
                  style="display:none;">${job.job_details_name}</option>
              </c:forEach>
            </select>
          </div>

          <%-- 대분류 기타 선택 시 등장 --%>
          <div id="jobEtcBox" style="display:none; margin-top:8px;">
            <div class="category-flex">
              <select id="jobEtcMainSelect">
                <option value="">대분류 선택</option>
                <c:forEach var="jobMain" items="${jobMainList}">
                  <c:if test="${jobMain.job_sort != 0}">
                    <option value="${jobMain.job_sort}">${jobMain.job_name}</option>
                  </c:if>
                </c:forEach>
                <option value="ETC_MAIN">기타 (직접입력)</option>
              </select>
              <input type="text" id="jobEtcDetailsInput" name="job_add_details_name"
                     placeholder="소분류 직접 입력" style="display:none;" disabled>
            </div>
            <%-- step2 대분류에서 기타 선택 시 등장 --%>
            <div id="jobEtcMainBox" style="display:none; margin-top:8px;">
              <input type="text" id="jobEtcMainInput" name="job_add_name"
                     placeholder="대분류 직접 입력" disabled>
            </div>
            <input type="hidden" id="jobAddNameHidden" name="job_add_name" disabled>
            <input type="hidden" id="jobEtcNumHidden" name="job_num" value="101" disabled>
            <input type="hidden" name="is_job_etc" value="Y" disabled id="isJobEtcHidden">
          </div>

          <div id="msg_job" class="err-msg"></div>
        </div>

        <!-- 지역 카테고리 (REGION_NUM) -->
        <div class="form-group">
          <label>지역 카테고리 <span class="star">★</span></label>
          <div class="category-flex">
            <select id="mainRegionCategory" name="region_sort">
              <option value="">대분류 선택</option>
              <c:forEach var="regionMain" items="${regionMainList}">
                <option value="${regionMain.region_sort}">${regionMain.region_name}</option>
              </c:forEach>
            </select>
            <select id="subRegionCategory" name="region_num">
              <option value="">소분류 선택</option>
              <c:forEach var="region" items="${regionList}">
                <option value="${region.region_num}" data-sort="${region.region_sort}"
                  style="display:none;">${region.region_details_name}</option>
              </c:forEach>
            </select>
          </div>
          <div id="msg_region" class="err-msg"></div>
        </div>

        <button type="submit" class="btn-register">가입하기</button>
      </form>
    </div>
  </div>

  <jsp:include page="/WEB-INF/views/common/footer.jsp"/>

  <script>
  $(function() {
    var checkId = 0;

    /* ── 아이디 중복 체크 ── */
    $('#id_check').click(function() {
      var userId = $('#user_id').val().trim();
      if (!userId) { alert('아이디를 입력하세요'); return; }

      $.ajax({
        url: '${pageContext.request.contextPath}/member/checkId.do',
        type: 'post',
        data: { id: userId },
        dataType: 'text',
        success: function(data) {
          var param;
          try { param = JSON.parse(data); } catch(e) { alert('응답 오류'); return; }
          if (param.result === 'notFound') {
            checkId = 1;
            $('#message_id').css('color','#2563eb').text('사용 가능한 아이디입니다.');
            $('#user_id').removeClass('field-error');
          } else {
            checkId = 0;
            $('#message_id').css('color','#ef4444').text('이미 사용 중인 아이디입니다.');
            $('#user_id').addClass('field-error');
          }
        },
        error: function() { alert('네트워크 오류가 발생했습니다.'); }
      });
    });

    $('#user_id').on('input', function() {
      checkId = 0;
      $('#message_id').text('');
      $(this).removeClass('field-error');
    });

    /* ── 비밀번호 일치 실시간 체크 ── */
    $('#user_passwd, #user_passwd_confirm').on('input', function() {
      var pw  = $('#user_passwd').val();
      var cfm = $('#user_passwd_confirm').val();
      if (!cfm) { $('#message_pw').text(''); return; }
      if (pw === cfm) {
        $('#message_pw').css('color','#2563eb').text('비밀번호가 일치합니다.');
        $('#user_passwd_confirm').removeClass('field-error');
      } else {
        $('#message_pw').css('color','#ef4444').text('비밀번호가 일치하지 않습니다.');
        $('#user_passwd_confirm').addClass('field-error');
      }
    });

    /* ── 전화번호 자동 하이픈 ── */
    $('#user_phone').on('input', function() {
      var val = $(this).val().replace(/[^0-9]/g,'');
      if (val.length <= 3)      $(this).val(val);
      else if (val.length <= 7) $(this).val(val.slice(0,3)+'-'+val.slice(3));
      else                      $(this).val(val.slice(0,3)+'-'+val.slice(3,7)+'-'+val.slice(7,11));
    });

    /* ── 기타 영역 표시 ── */
    var showJobEtcBox = function() {
      $('#jobEtcBox').show();
      $('#jobEtcNumHidden').prop('disabled', false);
      $('#isJobEtcHidden').prop('disabled', false);
      $('#subJobCategory').prop('disabled', true);
    };

    /* ── 기타 영역 숨기기 및 초기화 ── */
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

    // 초기화
    hideJobEtcBox();

    /* ── 직무 대분류 변경 ── */
    $('#mainJobCategory').change(function() {
      var sel = $(this).val();
      $(this).removeClass('field-error');
      $('#subJobCategory').removeClass('field-error');
      $('#msg_job').hide();

      if (sel === '0') {
        $('#subJobCategory').hide().val('');
        showJobEtcBox();
      } else {
        $('#subJobCategory').show();
        $('#subJobCategory').val('').find('option').each(function() {
          $(this).toggle($(this).val() === '' || $(this).data('sort') == sel);
        });
        hideJobEtcBox();
      }
    });

    /* ── 기타 영역의 대분류 select 변경 ── */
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

    /* ── 지역 카테고리 필터링 ── */
    $('#mainRegionCategory').change(function() {
      var sel = $(this).val();
      $(this).removeClass('field-error');
      $('#subRegionCategory').removeClass('field-error');
      $('#msg_region').hide();
      $('#subRegionCategory').val('').find('option').each(function() {
        $(this).toggle($(this).val() === '' || $(this).data('sort') == sel);
      });
    });
    $('#subRegionCategory').change(function() {
      if ($(this).val()) {
        $(this).removeClass('field-error');
        $('#msg_region').hide();
      }
    });

    /* ── 폼 제출 유효성 검사 ── */
    $('#registerForm').submit(function(e) {
      var isValid = true;

      // 아이디 중복 체크
      if (checkId === 0) {
        $('#message_id').css('color','#ef4444').text('아이디 중복 확인을 해주세요.');
        $('#user_id').addClass('field-error');
        isValid = false;
      }

      // 비밀번호
      if (!$('#user_passwd').val()) {
        $('#user_passwd').addClass('field-error');
        isValid = false;
      }
      if ($('#user_passwd').val() !== $('#user_passwd_confirm').val()) {
        $('#message_pw').css('color','#ef4444').text('비밀번호가 일치하지 않습니다.');
        $('#user_passwd_confirm').addClass('field-error');
        isValid = false;
      }

      // 이름
      if (!$('#user_name').val().trim()) {
        $('#user_name').addClass('field-error');
        $('#msg_name').text('이름을 입력하세요.').show();
        isValid = false;
      } else {
        $('#user_name').removeClass('field-error');
        $('#msg_name').hide();
      }

      // 이메일
      if (!$('#user_email').val().trim()) {
        $('#user_email').addClass('field-error');
        $('#msg_email').text('이메일을 입력하세요.').show();
        isValid = false;
      } else {
        $('#user_email').removeClass('field-error');
        $('#msg_email').hide();
      }

      // 생년월일 (8자리)
      var birth = $('#user_birth_dt').val().trim();
      if (birth.length !== 8 || !/^\d{8}$/.test(birth)) {
        $('#user_birth_dt').addClass('field-error');
        $('#msg_birth').text('생년월일 8자리를 입력하세요. (예: 19990101)').show();
        isValid = false;
      } else {
        $('#user_birth_dt').removeClass('field-error');
        $('#msg_birth').hide();
      }

      // 전화번호
      if (!$('#user_phone').val().trim()) {
        $('#user_phone').addClass('field-error');
        $('#msg_phone').text('전화번호를 입력하세요.').show();
        isValid = false;
      } else {
        $('#user_phone').removeClass('field-error');
        $('#msg_phone').hide();
      }

      // 주소 (우편번호 + 기본주소 필수)
      if (!$('#user_zipcode').val() || !$('#user_addr1').val()) {
        $('#msg_addr').text('우편번호 찾기를 통해 주소를 입력하세요.').show();
        isValid = false;
      } else {
        $('#msg_addr').hide();
      }

      // 직무 카테고리 유효성 검사
      var mainJob   = $('#mainJobCategory').val();
      var isEtcMode = $('#jobEtcBox').is(':visible');

      if (!mainJob) {
        $('#mainJobCategory').addClass('field-error');
        $('#msg_job').text('직무 대분류를 선택하세요.').show();
        isValid = false;
      } else if (isEtcMode) {
        var etcMain = $('#jobEtcMainSelect').val();
        if (!etcMain) {
          $('#jobEtcMainSelect').addClass('field-error');
          $('#msg_job').text('직무 대분류를 선택하세요.').show();
          isValid = false;
        } else if (etcMain === 'ETC_MAIN' && !$('#jobEtcMainInput').val().trim()) {
          $('#jobEtcMainInput').addClass('field-error');
          $('#msg_job').text('직무 대분류 이름을 입력하세요.').show();
          isValid = false;
        } else if (!$('#jobEtcDetailsInput').val().trim()) {
          $('#jobEtcDetailsInput').addClass('field-error');
          $('#msg_job').text('직무 소분류를 입력하세요.').show();
          isValid = false;
        } else {
          $('#jobEtcMainSelect, #jobEtcMainInput, #jobEtcDetailsInput').removeClass('field-error');
          $('#msg_job').hide();
        }
      } else if (!$('#subJobCategory').val()) {
        $('#subJobCategory').addClass('field-error');
        $('#msg_job').text('직무 소분류를 선택하세요.').show();
        isValid = false;
      } else {
        $('#mainJobCategory, #subJobCategory').removeClass('field-error');
        $('#msg_job').hide();
      }

      // 지역 카테고리 대분류
      if (!$('#mainRegionCategory').val()) {
        $('#mainRegionCategory').addClass('field-error');
        $('#msg_region').text('지역 대분류를 선택하세요.').show();
        isValid = false;
      } else if (!$('#subRegionCategory').val()) {
        // 소분류
        $('#subRegionCategory').addClass('field-error');
        $('#msg_region').text('지역 소분류를 선택하세요.').show();
        isValid = false;
      } else {
        $('#mainRegionCategory, #subRegionCategory').removeClass('field-error');
        $('#msg_region').hide();
      }

      if (!isValid) e.preventDefault();
    });
  });

  /* ── 우편번호 API ── */
  function execDaumPostcode() {
    new daum.Postcode({
      oncomplete: function(data) {
        var addr = data.userSelectedType === 'R' ? data.roadAddress : data.jibunAddress;
        var extra = '';
        if (data.userSelectedType === 'R') {
          if (data.bname !== '' && /[동|로|가]$/g.test(data.bname)) extra += data.bname;
          if (data.buildingName !== '' && data.apartment === 'Y')
            extra += (extra !== '' ? ', ' : '') + data.buildingName;
          if (extra !== '') extra = ' (' + extra + ')';
        }
        // ★ user_zipcode, user_addr1, user_addr2 로 정확히 매핑
        document.getElementById('user_zipcode').value = data.zonecode;
        document.getElementById('user_addr1').value   = addr + extra;
        document.getElementById('user_addr2').focus();
        // 에러 초기화
        $('#msg_addr').hide();
      }
    }).open();
  }
  </script>
</body>
</html>
