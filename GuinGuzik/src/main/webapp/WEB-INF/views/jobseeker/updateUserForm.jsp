<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>회원정보 수정 - 잡아따</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script src="//t1.daumcdn.net/mapjsapi/bundle/postcode/prod/postcode.v2.js"></script>
<style>
/* ── 전체 리셋 (MB.css 충돌 방지) ── */
* { box-sizing: border-box; }

body {
  background: #f0f2f5;
  font-family: 'Malgun Gothic', '맑은 고딕', sans-serif;
  font-size: 14px; color: #333;
  min-height: 100vh;
  display: flex; flex-direction: column;
}

.content-wrap {
  flex: 1;
  max-width: 860px; width: 100%;
  margin: 80px auto 40px;
  padding: 0 20px;
}

/* ── 탭 ── */
.tab-nav {
  display: flex; list-style: none; padding: 0; margin: 0 0 0 0;
  border-bottom: 2px solid #e2e8f0;
}
.tab-nav li button {
  padding: 12px 22px; font-size: 14px; font-weight: 600;
  color: #94a3b8; background: none; border: none;
  border-bottom: 3px solid transparent; margin-bottom: -2px;
  cursor: pointer; font-family: inherit; transition: all 0.15s;
}
.tab-nav li button.active { color: #2c5fff; border-bottom-color: #2c5fff; }
.tab-panel { display: none; }
.tab-panel.active { display: block; }

/* ── 카드 ── */
.card-box {
  background: #fff; border-radius: 12px;
  box-shadow: 0 1px 8px rgba(0,0,0,0.07);
  padding: 36px 40px; margin-top: 0;
}

/* ── 폼 그리드 ── */
.f-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 20px 28px; }
.f-grid.one { grid-template-columns: 1fr; gap: 16px; }
.f-group { display: flex; flex-direction: column; gap: 7px; }
.f-group label {
  font-size: 13px; font-weight: 600; color: #475569;
}
.f-group label .req { color: #ef4444; margin-left: 3px; }

/* ── input / select 스타일 (MB.css 덮어쓰기) ── */
.f-input {
  display: block !important;
  width: 100% !important;
  height: auto !important;
  padding: 11px 14px !important;
  font-size: 14px !important;
  font-family: inherit !important;
  color: #333 !important;
  background: #f8fafc !important;
  border: 1.5px solid #e2e8f0 !important;
  border-radius: 10px !important;
  outline: none !important;
  transition: border-color 0.15s !important;
  box-shadow: none !important;
}
.f-input:focus {
  border-color: #2c5fff !important;
  background: #fff !important;
}
.f-input.err { border-color: #ef4444 !important; }

.err-msg { font-size: 11px; color: #ef4444; display: none; margin-top: 2px; }

/* ── 주소 행 ── */
.addr-row { display: flex; gap: 8px; }
.addr-row .f-input { flex: 1; }
.btn-zip {
  flex-shrink: 0;
  padding: 11px 16px; font-size: 13px; font-weight: 600;
  background: #fff; border: 1.5px solid #94a3b8; border-radius: 10px;
  cursor: pointer; font-family: inherit; white-space: nowrap;
  transition: background 0.15s;
}
.btn-zip:hover { background: #f1f5f9; }

/* ── 하단 버튼 ── */
.form-actions {
  display: flex; justify-content: flex-end; gap: 10px;
  margin-top: 28px;
}
.btn-cancel {
  padding: 12px 36px; font-size: 14px; font-weight: 600;
  background: #94a3b8; color: #fff; border: none; border-radius: 10px;
  cursor: pointer; font-family: inherit;
}
.btn-save {
  padding: 12px 36px; font-size: 14px; font-weight: 600;
  background: #2c5fff; color: #fff; border: none; border-radius: 10px;
  cursor: pointer; font-family: inherit;
}
.btn-save:hover { background: #1a4ae8; }

/* ── 푸터 ── */
.jb-footer {
  background: #2a2f3a; color: #aaa;
  padding: 16px 40px;
  display: flex; align-items: center; justify-content: space-between;
  font-size: 12px;
}
.jb-footer .f-logo { font-weight: 700; color: #fff; font-size: 14px; }
.jb-footer .f-sub  { font-size: 11px; color: #777; margin-top: 2px; }
.jb-footer .f-links { display: flex; gap: 16px; }
.jb-footer .f-links a { color: #aaa; text-decoration: none; }
.jb-footer .f-links a:hover { color: #fff; }
</style>
</head>
<body>

  <jsp:include page="/WEB-INF/views/common/header.jsp"/>

  <div class="content-wrap">

    <h3 style="font-weight:700; color:#1e293b; margin-bottom:20px;">회원정보 수정</h3>

    <c:if test="${not empty error_msg}">
      <div style="background:#fff5f5; border:1px solid #fca5a5; color:#ef4444;
                  border-radius:8px; padding:12px 16px; margin-bottom:16px; font-size:13px;">
        ${error_msg}
      </div>
    </c:if>

    <!-- 탭 메뉴 -->
    <ul class="tab-nav">
      <li><button class="active" onclick="switchTab('basic', this)">기본정보</button></li>
      <li><button onclick="switchTab('address', this)">주소정보</button></li>
    </ul>

    <form id="updateForm"
          action="${pageContext.request.contextPath}/jobseeker/updateUser.do"
          method="post">

      <!-- ── 기본정보 탭 ── -->
      <div id="tab-basic" class="tab-panel active">
        <div class="card-box">
          <div class="f-grid">

            <div class="f-group">
              <label>이름</label>
              <input type="text" name="user_name" class="f-input"
                value="${member.user_name}" placeholder="이름을 입력하세요">
            </div>

            <div class="f-group">
              <label>이메일 <span class="req">*</span></label>
              <input type="email" name="user_email" id="user_email" class="f-input"
                value="${member.user_email}" placeholder="example@email.com" maxlength="30">
              <span id="msg_email" class="err-msg"></span>
            </div>

            <div class="f-group">
              <label>전화번호 <span class="req">*</span></label>
              <input type="tel" name="user_phone" id="user_phone" class="f-input"
                value="${member.user_phone}" placeholder="010-0000-0000" maxlength="13">
              <span id="msg_phone" class="err-msg"></span>
            </div>

            <div class="f-group">
              <label>생년월일</label>
              <input type="date" name="user_birth_dt" class="f-input"
                value="${member.user_birth_dt}">
            </div>

            <div class="f-group">
              <label>성별</label>
              <select name="user_gender_cd" class="f-input">
                <option value="M" ${member.user_gender_cd == 'M' ? 'selected' : ''}>남성</option>
                <option value="F" ${member.user_gender_cd == 'F' ? 'selected' : ''}>여성</option>
              </select>
            </div>

          </div>
        </div>
      </div>

      <!-- ── 주소정보 탭 ── -->
      <div id="tab-address" class="tab-panel">
        <div class="card-box">
          <div class="f-grid one">

            <div class="f-group">
              <label>우편번호</label>
              <div class="addr-row">
                <input type="text" name="user_zipcode" id="user_zipcode" class="f-input"
                  value="${member.user_zipcode}" readonly placeholder="우편번호" maxlength="10">
                <button type="button" class="btn-zip" onclick="execDaumPostcode()">우편번호 찾기</button>
              </div>
            </div>

            <div class="f-group">
              <label>기본주소</label>
              <input type="text" name="user_addr1" id="user_addr1" class="f-input"
                value="${member.user_addr1}" readonly placeholder="기본주소" maxlength="100">
            </div>

            <div class="f-group">
              <label>나머지 주소</label>
              <input type="text" name="user_addr2" id="user_addr2" class="f-input"
                value="${member.user_addr2}" placeholder="나머지 주소 입력" maxlength="50">
            </div>

          </div>
        </div>
      </div>

      <div class="form-actions">
        <button type="button" class="btn-cancel" onclick="history.back()">취소</button>
        <button type="submit" class="btn-save">저장하기</button>
      </div>

    </form>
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

  <script>
  /* ── 탭 전환 ── */
  function switchTab(name, btn) {
    document.querySelectorAll('.tab-panel').forEach(function(p) { p.classList.remove('active'); });
    document.querySelectorAll('.tab-nav button').forEach(function(b) { b.classList.remove('active'); });
    document.getElementById('tab-' + name).classList.add('active');
    btn.classList.add('active');
  }

  /* ── 전화번호 자동 하이픈 ── */
  $('#user_phone').on('input', function() {
    var v = $(this).val().replace(/[^0-9]/g,'');
    if (v.length <= 3)      $(this).val(v);
    else if (v.length <= 7) $(this).val(v.slice(0,3)+'-'+v.slice(3));
    else                    $(this).val(v.slice(0,3)+'-'+v.slice(3,7)+'-'+v.slice(7,11));
  });

  /* ── 유효성 검사 ── */
  document.getElementById('updateForm').addEventListener('submit', function(e) {
    var ok = true;
    var email = document.getElementById('user_email');
    var phone = document.getElementById('user_phone');
    var msgE  = document.getElementById('msg_email');
    var msgP  = document.getElementById('msg_phone');

    if (!email.value.trim()) {
      email.classList.add('err');
      msgE.textContent = '이메일을 입력하세요.';
      msgE.style.display = 'block';
      ok = false;
    } else {
      email.classList.remove('err');
      msgE.style.display = 'none';
    }

    if (!phone.value.trim()) {
      phone.classList.add('err');
      msgP.textContent = '전화번호를 입력하세요.';
      msgP.style.display = 'block';
      ok = false;
    } else {
      phone.classList.remove('err');
      msgP.style.display = 'none';
    }

    if (!ok) {
      switchTab('basic', document.querySelector('.tab-nav button'));
      e.preventDefault();
    }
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
        document.getElementById('user_zipcode').value = data.zonecode;
        document.getElementById('user_addr1').value   = addr + extra;
        switchTab('address', document.querySelectorAll('.tab-nav button')[1]);
        setTimeout(function() { document.getElementById('user_addr2').focus(); }, 150);
      }
    }).open();
  }
  </script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
