<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>회원 가입 - 잡아따</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" type="text/css">
<script type="text/javascript" src="${pageContext.request.contextPath}/js/jquery-3.7.1.min.js"></script>
<script src="//t1.daumcdn.net/mapjsapi/bundle/postcode/prod/postcode.v2.js"></script>

<!--  <style>
* { box-sizing: border-box; margin: 0; padding: 0; }
body { background: #f4f6f9; font-family: 'Malgun Gothic', '맑은 고딕', sans-serif; font-size: 14px; }

.page-main { min-height: 100vh; display: flex; flex-direction: column; }
.content-main {
  flex: 1;
  display: flex;
  justify-content: center;
  align-items: flex-start;
  padding: 40px 16px 60px;
}

/* ── 카드 ── */
.register-card {
  background: #fff;
  border: 1px solid #e0e0e0;
  border-radius: 10px;
  padding: 36px 40px 40px;
  width: 100%;
  max-width: 500px;
  box-shadow: 0 2px 12px rgba(0,0,0,0.07);
}
.register-card h4 {
  text-align: center;
  font-size: 20px;
  font-weight: 700;
  color: #222;
  margin-bottom: 24px;
}

/* ── 회원 유형 탭 ── */
.type-tabs {
  display: flex;
  margin-bottom: 24px;
  border: 1px solid #ddd;
  border-radius: 6px;
  overflow: hidden;
}
.type-tab {
  flex: 1;
  padding: 10px;
  text-align: center;
  font-size: 14px;
  font-weight: 600;
  color: #888;
  cursor: pointer;
  background: #fafafa;
  border: none;
  font-family: inherit;
  transition: all 0.15s;
}
.type-tab.active {
  background: #2c5fff;
  color: #fff;
}
.type-tab:first-child { border-right: 1px solid #ddd; }

/* ── 폼 공통 ── */
.form-group {
  display: flex;
  flex-direction: column;
  gap: 5px;
  margin-bottom: 14px;
}
.form-group label {
  font-size: 12px;
  font-weight: 600;
  color: #555;
}
.form-group label .star {
  color: #2c5fff;
  margin-left: 2px;
}
.form-group input[type=text],
.form-group input[type=password],
.form-group input[type=email],
.form-group input[type=tel],
.form-group select {
  width: 100%;
  border: 1px solid #d0d0d0;
  border-radius: 5px;
  padding: 9px 12px;
  font-size: 13px;
  color: #333;
  font-family: inherit;
  background: #fff;
  outline: none;
  transition: border-color 0.15s;
}
.form-group input:focus,
.form-group select:focus { border-color: #2c5fff; }
.form-group input.error { border-color: #e03c3c; }
.form-group input.success { border-color: #16a34a; }
.form-group input::placeholder { color: #bbb; font-size: 12px; }

/* ── 인풋 + 버튼 나란히 ── */
.input-row { display: flex; gap: 8px; align-items: flex-start; }
.input-row input { flex: 1; }
.btn-side {
  flex-shrink: 0;
  padding: 9px 14px;
  border-radius: 5px;
  font-size: 12px;
  font-weight: 600;
  cursor: pointer;
  white-space: nowrap;
  font-family: inherit;
  transition: all 0.15s;
}
.btn-blue { background: #fff; border: 1px solid #2c5fff; color: #2c5fff; }
.btn-blue:hover { background: #2c5fff; color: #fff; }
.btn-gray { background: #fff; border: 1px solid #aaa; color: #555; }
.btn-gray:hover { background: #f0f0f0; }

/* ── 메시지 ── */
.msg {
  font-size: 11px;
  min-height: 14px;
  margin-top: 2px;
}
.msg.error { color: #e03c3c; }
.msg.success { color: #16a34a; }
.msg.info { color: #888; }

/* ── 비밀번호 강도 ── */
.pw-strength { display: flex; gap: 4px; margin-top: 4px; }
.pw-bar {
  height: 4px;
  flex: 1;
  border-radius: 99px;
  background: #e0e0e0;
  transition: background 0.2s;
}
.pw-bar.weak { background: #e03c3c; }
.pw-bar.medium { background: #f59e0b; }
.pw-bar.strong { background: #16a34a; }
.pw-label { font-size: 11px; color: #888; margin-top: 2px; }

/* ── 구분선 ── */
.section-divider {
  font-size: 12px;
  font-weight: 600;
  color: #2c5fff;
  border-bottom: 1px solid #e8edff;
  padding-bottom: 6px;
  margin: 20px 0 16px;
}

/* ── 체크박스 약관 ── */
.terms-box {
  border: 1px solid #e0e0e0;
  border-radius: 6px;
  padding: 12px 14px;
  margin-bottom: 14px;
  background: #fafafa;
}
.terms-all {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 13px;
  font-weight: 700;
  color: #333;
  margin-bottom: 10px;
  padding-bottom: 10px;
  border-bottom: 1px solid #e8e8e8;
  cursor: pointer;
}
.terms-item {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 6px;
}
.terms-item label {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 12px;
  color: #555;
  cursor: pointer;
}
.terms-item a {
  font-size: 11px;
  color: #2c5fff;
  text-decoration: underline;
}
input[type=checkbox] { accent-color: #2c5fff; width: 15px; height: 15px; }

/* ── 제출 버튼 ── */
.btn-register {
  width: 100%;
  background: #2c5fff;
  color: #fff;
  border: none;
  border-radius: 6px;
  padding: 13px;
  font-size: 15px;
  font-weight: 700;
  cursor: pointer;
  font-family: inherit;
  margin-top: 8px;
  transition: background 0.15s;
}
.btn-register:hover { background: #1a4ae8; }
.btn-register:disabled { background: #aaa; cursor: not-allowed; }

.login-link {
  text-align: center;
  margin-top: 14px;
  font-size: 13px;
  color: #888;
}
.login-link a { color: #2c5fff; font-weight: 600; }

/* ── 숨김 ── */
.hidden { display: none; }
</style>-->

<script>
$(function(){

  /* ══════════════════════════════
     탭 전환 (구직자 ↔ 기업회원)
  ══════════════════════════════ */
  $('.type-tab').click(function(){
    $('.type-tab').removeClass('active');
    $(this).addClass('active');
    var type = $(this).data('type');
    if(type === 'jobseeker'){
      $('#jobseeker-fields').show();
      $('#company-fields').hide();
      $('#member_type').val('jobseeker');
    } else {
      $('#jobseeker-fields').hide();
      $('#company-fields').show();
      $('#member_type').val('company');
    }
    // 메시지 초기화
    $('.msg').text('').removeClass('error success info');
    idChecked = 0;
    bizChecked = 0;
  });

  /* ══════════════════════════════
     아이디 중복 체크
  ══════════════════════════════ */
  var idChecked = 0;

  $('#id_check').click(function(){
    var id = $('#id').val().trim();
    if(!/^[A-Za-z0-9]{4,12}$/.test(id)){
      showMsg('msg_id','영문+숫자 4~12자로 입력하세요','error');
      $('#id').addClass('error').focus();
      return;
    }
    $.ajax({
    	url: '${pageContext.request.contextPath}/member/checkId.do', type:'post',
      data:{id:id}, dataType:'json',
      success:function(param){
        if(param.result=='notFound'){
          idChecked = 1;
          showMsg('msg_id','사용 가능한 아이디입니다','success');
          $('#id').removeClass('error').addClass('success');
        } else if(param.result=='duplicated'){
          idChecked = 0;
          showMsg('msg_id','이미 사용중인 아이디입니다','error');
          $('#id').val('').removeClass('success').addClass('error').focus();
        }
      },
      error:function(){ alert('네트워크 오류 발생'); }
    });
  });

  // 아이디 입력 시 중복체크 초기화
  $('#id').on('input', function(){
    idChecked = 0;
    $('#id').removeClass('error success');
    showMsg('msg_id','','');
  });

  /* ══════════════════════════════
     비밀번호 강도 체크
  ══════════════════════════════ */
  $('#passwd').on('input', function(){
    var pw = $(this).val();
    var strength = 0;
    if(pw.length >= 8) strength++;
    if(/[A-Z]/.test(pw)) strength++;
    if(/[0-9]/.test(pw)) strength++;
    if(/[^A-Za-z0-9]/.test(pw)) strength++;

    $('.pw-bar').removeClass('weak medium strong');
    if(pw.length === 0){
      $('.pw-label').text('');
      return;
    }
    if(strength <= 1){
      $('.pw-bar').eq(0).addClass('weak');
      $('.pw-label').text('약함').css('color','#e03c3c');
    } else if(strength <= 2){
      $('.pw-bar').eq(0).eq(0).addClass('medium');
      $('.pw-bar').eq(1).addClass('medium');
      $('.pw-label').text('보통').css('color','#f59e0b');
    } else {
      $('.pw-bar').addClass('strong');
      $('.pw-label').text('강함').css('color','#16a34a');
    }
    // 비밀번호 확인 재검사
    checkPwConfirm();
  });

  $('#passwd_confirm').on('input', checkPwConfirm);

  function checkPwConfirm(){
    var pw = $('#passwd').val();
    var confirm = $('#passwd_confirm').val();
    if(confirm.length === 0){ showMsg('msg_passwd_confirm','',''); return; }
    if(pw === confirm){
      showMsg('msg_passwd_confirm','비밀번호가 일치합니다','success');
      $('#passwd_confirm').removeClass('error').addClass('success');
    } else {
      showMsg('msg_passwd_confirm','비밀번호가 일치하지 않습니다','error');
      $('#passwd_confirm').removeClass('success').addClass('error');
    }
  }

  /* ══════════════════════════════
     전화번호 자동 하이픈
  ══════════════════════════════ */
  $('#phone, #company_phone').on('input', function(){
    var val = $(this).val().replace(/[^0-9]/g,'');
    if(val.length <= 3) $(this).val(val);
    else if(val.length <= 7) $(this).val(val.slice(0,3)+'-'+val.slice(3));
    else $(this).val(val.slice(0,3)+'-'+val.slice(3,7)+'-'+val.slice(7,11));
  });

  /* ══════════════════════════════
     사업자등록번호 자동 하이픈 + 체크
  ══════════════════════════════ */
  var bizChecked = 0;

  $('#biz_num').on('input', function(){
    bizChecked = 0;
    var val = $(this).val().replace(/[^0-9]/g,'');
    if(val.length <= 3) $(this).val(val);
    else if(val.length <= 5) $(this).val(val.slice(0,3)+'-'+val.slice(3));
    else $(this).val(val.slice(0,3)+'-'+val.slice(3,5)+'-'+val.slice(5,10));
    showMsg('msg_biz_num','','');
  });

  $('#biz_check').click(function(){
    var biz = $('#biz_num').val().replace(/-/g,'');
    if(!/^[0-9]{10}$/.test(biz)){
      showMsg('msg_biz_num','사업자등록번호 10자리를 입력하세요','error');
      return;
    }
    // 사업자등록번호 유효성 검사 (체크섬 알고리즘)
    var key = [1,3,7,1,3,7,1,3,5];
    var sum = 0;
    for(var i=0; i<9; i++) sum += key[i] * parseInt(biz[i]);
    sum += Math.floor((5 * parseInt(biz[8])) / 10);
    var valid = (10 - (sum % 10)) % 10 == parseInt(biz[9]);
    if(valid){
      bizChecked = 1;
      showMsg('msg_biz_num','유효한 사업자등록번호입니다','success');
      $('#biz_num').removeClass('error').addClass('success');
    } else {
      bizChecked = 0;
      showMsg('msg_biz_num','유효하지 않은 사업자등록번호입니다','error');
      $('#biz_num').addClass('error');
    }
  });

  /* ══════════════════════════════
     이메일 실시간 유효성 검사
  ══════════════════════════════ */
  $('#email, #company_email').on('blur', function(){
    var email = $(this).val().trim();
    if(email.length === 0) return;
    if(!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)){
      showMsg('msg_'+$(this).attr('id'),'올바른 이메일 형식이 아닙니다','error');
      $(this).addClass('error');
    } else {
      showMsg('msg_'+$(this).attr('id'),'','');
      $(this).removeClass('error');
    }
  });

  /* ══════════════════════════════
     전체 동의 체크박스
  ══════════════════════════════ */
  $('#terms_all').change(function(){
    $('.terms-single').prop('checked', $(this).prop('checked'));
  });
  $('.terms-single').change(function(){
    var allChecked = $('.terms-single').length === $('.terms-single:checked').length;
    $('#terms_all').prop('checked', allChecked);
  });

  /* ══════════════════════════════
     폼 제출 유효성 검사
  ══════════════════════════════ */
  $('#register_form').submit(function(e){
    var isValid = true;
    var type = $('#member_type').val();

    // 공통 필드
    if($('#id').val().trim() === ''){
      showMsg('msg_id','아이디를 입력하세요','error'); isValid = false;
    } else if(idChecked === 0){
      showMsg('msg_id','아이디 중복 체크를 해주세요','error'); isValid = false;
    }

    if($('#passwd').val() === ''){
      showMsg('msg_passwd','비밀번호를 입력하세요','error'); isValid = false;
    } else if($('#passwd').val().length < 8){
      showMsg('msg_passwd','8자 이상 입력하세요','error'); isValid = false;
    }

    if($('#passwd_confirm').val() === ''){
      showMsg('msg_passwd_confirm','비밀번호 확인을 입력하세요','error'); isValid = false;
    } else if($('#passwd').val() !== $('#passwd_confirm').val()){
      showMsg('msg_passwd_confirm','비밀번호가 일치하지 않습니다','error'); isValid = false;
    }

    if(type === 'jobseeker'){
      // 구직자 필드
      if($('#name').val().trim() === ''){
        showMsg('msg_name','이름을 입력하세요','error'); isValid = false;
      }
      if($('#email').val().trim() === ''){
        showMsg('msg_email','이메일을 입력하세요','error'); isValid = false;
      }
      if($('#phone').val().trim() === ''){
        showMsg('msg_phone','전화번호를 입력하세요','error'); isValid = false;
      }
      if($('#zipcode').val().trim() === ''){
        showMsg('msg_zipcode','우편번호를 입력하세요','error'); isValid = false;
      }
      if($('#address1').val().trim() === ''){
        showMsg('msg_address1','주소를 입력하세요','error'); isValid = false;
      }
    } else {
      // 기업회원 필드
      if($('#company_name').val().trim() === ''){
        showMsg('msg_company_name','회사명을 입력하세요','error'); isValid = false;
      }
      if($('#biz_num').val().trim() === ''){
        showMsg('msg_biz_num','사업자등록번호를 입력하세요','error'); isValid = false;
      } else if(bizChecked === 0){
        showMsg('msg_biz_num','사업자등록번호 확인을 해주세요','error'); isValid = false;
      }
      if($('#manager_name').val().trim() === ''){
        showMsg('msg_manager_name','담당자명을 입력하세요','error'); isValid = false;
      }
      if($('#ceo_name').val().trim() === ''){
        showMsg('msg_ceo_name','대표자명을 입력하세요','error'); isValid = false;
      }
      if($('#company_zipcode').val().trim() === ''){
        showMsg('msg_company_zipcode','우편번호를 입력하세요','error'); isValid = false;
      }
      if($('#company_addr1').val().trim() === ''){
        showMsg('msg_company_addr1','주소를 입력하세요','error'); isValid = false;
      }
      if($('#company_email').val().trim() === ''){
        showMsg('msg_company_email','이메일을 입력하세요','error'); isValid = false;
      }
    }

    // 필수 약관 동의
    if(!$('#terms1').prop('checked')){
      alert('서비스 이용약관에 동의해주세요.'); isValid = false;
    }
    if(!$('#terms2').prop('checked')){
      alert('개인정보 처리방침에 동의해주세요.'); isValid = false;
    }

    if(!isValid) e.preventDefault();
  });

  /* ══════════════════════════════
     메시지 출력 헬퍼
  ══════════════════════════════ */
  function showMsg(id, text, type){
    var el = $('#' + id);
    el.text(text).removeClass('error success info');
    if(type) el.addClass(type);
  }

  /* ══════════════════════════════
     우편번호 API (구직자)
  ══════════════════════════════ */
  window.execDaumPostcode = function(prefix){
    new daum.Postcode({
      oncomplete: function(data){
        var addr = data.userSelectedType==='R' ? data.roadAddress : data.jibunAddress;
        var extra = '';
        if(data.userSelectedType==='R'){
          if(data.bname!==''&&/[동|로|가]$/g.test(data.bname)) extra+=data.bname;
          if(data.buildingName!==''&&data.apartment==='Y')
            extra+=(extra!==''?', ':'')+data.buildingName;
          if(extra!=='') extra=' ('+extra+')';
        }
        if(prefix === 'company'){
          $('#company_zipcode').val(data.zonecode);
          $('#company_addr1').val(addr+extra);
          $('#company_addr2').focus();
        } else {
          $('#zipcode').val(data.zonecode);
          $('#address1').val(addr+extra);
          $('#address2').focus();
        }
      }
    }).open();
  };

}); // end ready
</script>
</head>
<body>
<div class="page-main">
  <jsp:include page="/WEB-INF/views/common/header.jsp"/>

  <div class="content-main">
    <div class="register-card">
      <h4>회원가입</h4>

      <!-- 탭 -->
      <div class="type-tabs">
        <button type="button" class="type-tab active" data-type="jobseeker">구직자</button>
        <button type="button" class="type-tab" data-type="company">기업회원</button>
      </div>

      <form id="register_form" action="${pageContext.request.contextPath}/member/registerUser.do" method="post">
        <input type="hidden" id="member_type" name="member_type" value="jobseeker">

        <!-- ══ 공통: 아이디 / 비밀번호 ══ -->
        <div class="form-group">
          <label for="id">아이디 <span class="star">★</span></label>
          <div class="input-row">
            <input type="text" id="id" name="id" maxlength="12"
              autocomplete="off" placeholder="영문+숫자 4~12자">
            <button type="button" class="btn-side btn-blue" id="id_check">중복체크</button>
          </div>
          <span class="msg" id="msg_id"></span>
        </div>

        <div class="form-group">
          <label for="passwd">비밀번호 <span class="star">★</span></label>
          <input type="password" id="passwd" name="passwd" maxlength="20"
            placeholder="8~20자, 대문자·숫자·특수문자 포함 권장">
          <div class="pw-strength">
            <div class="pw-bar"></div>
            <div class="pw-bar"></div>
            <div class="pw-bar"></div>
          </div>
          <span class="pw-label"></span>
          <span class="msg" id="msg_passwd"></span>
        </div>

        <div class="form-group">
          <label for="passwd_confirm">비밀번호 확인 <span class="star">★</span></label>
          <input type="password" id="passwd_confirm" name="passwd_confirm"
            maxlength="20" placeholder="비밀번호를 다시 입력하세요">
          <span class="msg" id="msg_passwd_confirm"></span>
        </div>

        <!-- ══════════════════════════
             구직자 전용 필드
        ══════════════════════════ -->
        <div id="jobseeker-fields">
          <div class="section-divider">개인 정보</div>

          <div class="form-group">
            <label for="name">이름 <span class="star">★</span></label>
            <input type="text" id="name" name="name" maxlength="10"
              placeholder="이름을 입력하세요">
            <span class="msg" id="msg_name"></span>
          </div>

          <div class="form-group">
            <label for="email">이메일 <span class="star">★</span></label>
            <input type="email" id="email" name="email" maxlength="50"
              placeholder="example@email.com">
            <span class="msg" id="msg_email"></span>
          </div>

          <div class="form-group">
            <label for="phone">전화번호 <span class="star">★</span></label>
            <input type="tel" id="phone" name="phone" maxlength="13"
              placeholder="010-0000-0000">
            <span class="msg" id="msg_phone"></span>
          </div>

          <div class="section-divider">주소</div>

          <div class="form-group">
            <label for="zipcode">우편번호 <span class="star">★</span></label>
            <div class="input-row">
              <input type="text" id="zipcode" name="zipcode" maxlength="5"
                placeholder="우편번호" readonly>
              <button type="button" class="btn-side btn-gray"
                onclick="execDaumPostcode('')">우편번호 찾기</button>
            </div>
            <span class="msg" id="msg_zipcode"></span>
          </div>

          <div class="form-group">
            <label for="address1">기본 주소 <span class="star">★</span></label>
            <input type="text" id="address1" name="address1" maxlength="50"
              placeholder="기본주소" readonly>
            <span class="msg" id="msg_address1"></span>
          </div>

          <div class="form-group">
            <label for="address2">나머지 주소</label>
            <input type="text" id="address2" name="address2" maxlength="30"
              placeholder="나머지 주소를 입력하세요">
          </div>

          <div class="section-divider">관심 설정</div>

          <div class="form-group">
            <label for="job_category">관심 직무</label>
            <select id="job_category" name="job_category">
              <option value="" disabled selected>선택하세요</option>
              <option>IT·개발</option>
              <option>디자인</option>
              <option>마케팅·광고</option>
              <option>영업</option>
              <option>경영·사무</option>
              <option>서비스</option>
              <option>생산·제조</option>
              <option>교육</option>
            </select>
          </div>

          <div class="form-group">
            <label for="region_category">관심 지역</label>
            <select id="region_category" name="region_category">
              <option value="" disabled selected>선택하세요</option>
              <option>서울</option>
              <option>경기</option>
              <option>인천</option>
              <option>부산</option>
              <option>대구</option>
              <option>광주</option>
              <option>대전</option>
              <option>울산</option>
              <option>세종</option>
            </select>
          </div>
        </div><!-- /jobseeker-fields -->

        <!-- ══════════════════════════
             기업회원 전용 필드
        ══════════════════════════ -->
        <div id="company-fields" class="hidden">
          <div class="section-divider">기업 정보</div>

          <div class="form-group">
            <label for="company_name">회사명 <span class="star">★</span></label>
            <input type="text" id="company_name" name="company_name"
              maxlength="50" placeholder="회사명을 입력하세요">
            <span class="msg" id="msg_company_name"></span>
          </div>

          <div class="form-group">
            <label for="biz_num">사업자등록번호 <span class="star">★</span></label>
            <div class="input-row">
              <input type="text" id="biz_num" name="biz_num"
                maxlength="12" placeholder="000-00-00000">
              <button type="button" class="btn-side btn-blue" id="biz_check">확인</button>
            </div>
            <span class="msg" id="msg_biz_num"></span>
          </div>

          <div class="form-group">
            <label for="ceo_name">대표자명 <span class="star">★</span></label>
            <input type="text" id="ceo_name" name="ceo_name"
              maxlength="20" placeholder="대표자 이름을 입력하세요">
            <span class="msg" id="msg_ceo_name"></span>
          </div>

          <div class="form-group">
            <label for="manager_name">담당자명 <span class="star">★</span></label>
            <input type="text" id="manager_name" name="manager_name"
              maxlength="20" placeholder="담당자 이름을 입력하세요">
            <span class="msg" id="msg_manager_name"></span>
          </div>

          <div class="form-group">
            <label for="company_phone">회사 전화번호</label>
            <input type="tel" id="company_phone" name="company_phone"
              maxlength="13" placeholder="02-0000-0000">
          </div>

          <div class="form-group">
            <label for="company_email">회사 이메일 <span class="star">★</span></label>
            <input type="email" id="company_email" name="company_email"
              maxlength="50" placeholder="company@example.com">
            <span class="msg" id="msg_company_email"></span>
          </div>

          <div class="section-divider">회사 주소</div>

          <div class="form-group">
            <label for="company_zipcode">우편번호 <span class="star">★</span></label>
            <div class="input-row">
              <input type="text" id="company_zipcode" name="company_zipcode"
                maxlength="5" placeholder="우편번호" readonly>
              <button type="button" class="btn-side btn-gray"
                onclick="execDaumPostcode('company')">우편번호 찾기</button>
            </div>
            <span class="msg" id="msg_company_zipcode"></span>
          </div>

          <div class="form-group">
            <label for="company_addr1">기본 주소 <span class="star">★</span></label>
            <input type="text" id="company_addr1" name="company_addr1"
              maxlength="100" placeholder="기본주소" readonly>
            <span class="msg" id="msg_company_addr1"></span>
          </div>

          <div class="form-group">
            <label for="company_addr2">나머지 주소</label>
            <input type="text" id="company_addr2" name="company_addr2"
              maxlength="50" placeholder="나머지 주소를 입력하세요">
          </div>

          <div class="form-group">
            <label for="industry">업종</label>
            <select id="industry" name="industry">
              <option value="" disabled selected>선택하세요</option>
              <option>IT·소프트웨어</option>
              <option>제조·생산</option>
              <option>유통·물류</option>
              <option>금융·보험</option>
              <option>교육</option>
              <option>의료·제약</option>
              <option>건설·부동산</option>
              <option>미디어·광고</option>
              <option>서비스</option>
              <option>기타</option>
            </select>
          </div>

          <div class="form-group">
            <label for="company_size">기업 규모</label>
            <select id="company_size" name="company_size">
              <option value="" disabled selected>선택하세요</option>
              <option>스타트업 (10인 미만)</option>
              <option>중소기업 (10~300인)</option>
              <option>중견기업 (300~1000인)</option>
              <option>대기업 (1000인 이상)</option>
            </select>
          </div>
        </div><!-- /company-fields -->

        <!-- ══ 약관 동의 ══ -->
        <div class="section-divider">약관 동의</div>
        <div class="terms-box">
          <div class="terms-all">
            <input type="checkbox" id="terms_all">
            <label for="terms_all">전체 동의</label>
          </div>
          <div class="terms-item">
            <label>
              <input type="checkbox" class="terms-single" id="terms1" name="terms1">
              [필수] 서비스 이용약관 동의
            </label>
            <a href="#" onclick="alert('이용약관 내용')">보기</a>
          </div>
          <div class="terms-item">
            <label>
              <input type="checkbox" class="terms-single" id="terms2" name="terms2">
              [필수] 개인정보 처리방침 동의
            </label>
            <a href="#" onclick="alert('개인정보처리방침 내용')">보기</a>
          </div>
          <div class="terms-item">
            <label>
              <input type="checkbox" class="terms-single" id="terms3" name="terms3">
              [선택] 마케팅 정보 수신 동의
            </label>
          </div>
        </div>

        <button type="submit" class="btn-register">회원가입</button>
      </form>

      <div class="login-link">
        이미 계정이 있으신가요?
        <a href="${pageContext.request.contextPath}/main/loginForm.do">로그인</a>
      </div>
    </div>
  </div>
</div>

<!-- 우편번호 팝업 레이어 (구형 방식 호환) -->
<div id="layer" style="display:none;position:fixed;overflow:hidden;z-index:999;"></div>

</body>
</html>
