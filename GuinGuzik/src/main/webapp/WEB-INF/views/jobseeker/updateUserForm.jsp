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
/* ── 전체 리셋 ── */
* { box-sizing: border-box; margin: 0; padding: 0; }
a { text-decoration: none; color: inherit; }

body {
  display: flex !important;
  flex-direction: column !important;
  min-height: 100vh;
  background: #f0f2f5;
  font-family: 'Malgun Gothic', '맑은 고딕', sans-serif;
  font-size: 14px; color: #333;
}

/* ── 전체 레이아웃 래퍼 ── */
#page-wrap {
  flex: 1;
  display: flex;
  flex-direction: row !important;
  max-width: 1100px;
  width: 100%;
  margin: 72px auto 40px;
  padding: 0 16px;
  gap: 20px;
  align-items: flex-start;
}

/* ════════════════════════
   사이드바
════════════════════════ */
#sidebar {
  width: 180px;
  flex-shrink: 0;
  background: #fff;
  border-radius: 12px;
  box-shadow: 0 1px 6px rgba(0,0,0,0.07);
  overflow: hidden;
  height: fit-content;
}
.sb-profile {
  display: flex; flex-direction: column; align-items: center;
  padding: 24px 12px 16px;
  border-bottom: 1px solid #f0f0f0; text-align: center;
}
.sb-avatar {
  width: 60px; height: 60px; border-radius: 50%;
  background: #e8edff;
  display: flex; align-items: center; justify-content: center;
  font-size: 28px; color: #2c5fff; margin-bottom: 10px;
}
.sb-name { font-size: 14px; font-weight: 700; color: #222; word-break: break-all; }
.sb-role { font-size: 12px; color: #999; margin-top: 3px; }

.sb-menu { list-style: none; padding: 6px 0; margin: 0; }
.sb-menu li a {
  display: flex; align-items: center; gap: 8px;
  padding: 10px 14px; font-size: 13px; color: #555;
  white-space: nowrap;
  border-left: 3px solid transparent;
  transition: all 0.15s;
}
.sb-menu li a i { font-size: 14px; flex-shrink: 0; width: 16px; text-align: center; }
.sb-menu li a:hover,
.sb-menu li.active a { background: #f0f4ff; color: #2c5fff; border-left-color: #2c5fff; }
.sb-menu li.logout a { color: #e03c3c; }
.sb-menu li.logout a:hover { background: #fff5f5; border-left-color: #e03c3c; }

/* ════════════════════════
   메인 콘텐츠
════════════════════════ */
#main-content { flex: 1; min-width: 0; }
.page-title { font-size: 19px; font-weight: 700; color: #222; margin-bottom: 18px; }

/* ── 폼 카드 ── */
.form-card {
  background: #fff; border-radius: 12px;
  box-shadow: 0 1px 8px rgba(0,0,0,0.07);
  padding: 32px 36px;
}
.sec-title {
  font-size: 14px; font-weight: 700; color: #1e293b;
  margin-bottom: 20px; padding-bottom: 10px;
  border-bottom: 2px solid #e8edff;
}
.form-divider { border: none; border-top: 1px solid #f0f0f0; margin: 24px 0; }

/* ── 그리드 ── */
.fg-row { display: grid; grid-template-columns: 1fr 1fr; gap: 18px 24px; margin-bottom: 18px; }
.fg-row.one { grid-template-columns: 1fr; gap: 14px; margin-bottom: 0; }
.fg { display: flex; flex-direction: column; gap: 7px; }
.fg label { font-size: 13px; font-weight: 600; color: #475569; }
.fg label .req { color: #ef4444; margin-left: 2px; }

/* ── input / select ── */
.fi {
  display: block !important; width: 100% !important;
  padding: 10px 14px !important; font-size: 14px !important;
  font-family: inherit !important; color: #333 !important;
  background: #f8fafc !important; border: 1.5px solid #e2e8f0 !important;
  border-radius: 10px !important; outline: none !important;
  box-shadow: none !important; transition: border-color 0.15s !important;
  height: auto !important; line-height: 1.4 !important;
}
.fi:focus { border-color: #2c5fff !important; background: #fff !important; }
.fi.err   { border-color: #ef4444 !important; }
.err-msg  { font-size: 11px; color: #ef4444; display: none; margin-top: 2px; }

/* ── 주소 행 ── */
.addr-row { display: flex; gap: 8px; }
.addr-row .fi { flex: 1; }
.btn-zip {
  flex-shrink: 0; padding: 10px 14px; font-size: 13px; font-weight: 600;
  font-family: inherit; background: #fff; border: 1.5px solid #94a3b8;
  border-radius: 10px; cursor: pointer; white-space: nowrap;
  transition: background 0.15s;
}
.btn-zip:hover { background: #f1f5f9; }

/* ── 하단 버튼 ── */
.form-actions { display: flex; justify-content: flex-end; gap: 10px; margin-top: 24px; }
.btn-cancel {
  padding: 11px 32px; font-size: 14px; font-weight: 600; font-family: inherit;
  background: #94a3b8; color: #fff; border: none; border-radius: 10px; cursor: pointer;
}
.btn-save {
  padding: 11px 32px; font-size: 14px; font-weight: 600; font-family: inherit;
  background: #2c5fff; color: #fff; border: none; border-radius: 10px; cursor: pointer;
}
.btn-save:hover { background: #1a4ae8; }

/* ── 푸터 ── */
#page-footer {
  flex-shrink: 0; background: #2a2f3a; color: #aaa;
  padding: 16px 40px;
  display: flex; align-items: center; justify-content: space-between; font-size: 12px;
}
#page-footer .f-logo { font-weight: 700; color: #fff; font-size: 14px; }
#page-footer .f-sub  { font-size: 11px; color: #777; margin-top: 2px; }
#page-footer .f-links { display: flex; gap: 16px; }
#page-footer .f-links a { color: #aaa; }
#page-footer .f-links a:hover { color: #fff; }
</style>
</head>
<body>

  <jsp:include page="/WEB-INF/views/common/header.jsp"/>

  <div id="page-wrap">

    <!-- ══ 사이드바 ══ -->
    <aside id="sidebar">
      <div class="sb-profile">
        <div class="sb-avatar"><i class="bi bi-person-fill"></i></div>
        <div class="sb-name">
          <c:choose>
            <c:when test="${not empty sessionScope.user_name}">${sessionScope.user_name}</c:when>
            <c:otherwise>${sessionScope.user_id}</c:otherwise>
          </c:choose>
        </div>
        <div class="sb-role">구직자</div>
      </div>
      <ul class="sb-menu">
        <li><a href="${pageContext.request.contextPath}/myPage/JobSeekerMyPage.do">
          <i class="bi bi-house-fill"></i> 사용자 홈</a></li>
        <li><a href="${pageContext.request.contextPath}/resume/resumeList.do">
          <i class="bi bi-file-earmark-text-fill"></i> 이력서 관리</a></li>
        <li><a href="#"><i class="bi bi-clipboard-check-fill"></i> 입사지원 현황</a></li>
        <li><a href="#"><i class="bi bi-star-fill"></i> 관심 공고</a></li>
        <li class="active"><a href="${pageContext.request.contextPath}/jobseeker/updateUserForm.do">
          <i class="bi bi-pencil-square"></i> 회원정보수정</a></li>
        <li><a href="#"><i class="bi bi-bell-fill"></i> 알림함</a></li>
        <li><a href="#"><i class="bi bi-chat-dots-fill"></i> 문의하기</a></li>
        <li class="logout"><a href="${pageContext.request.contextPath}/member/logout.do">
          <i class="bi bi-box-arrow-right"></i> 로그아웃</a></li>
      </ul>
    </aside>

    <!-- ══ 메인 콘텐츠 ══ -->
    <div id="main-content">
      <div class="page-title">회원정보 수정</div>

      <c:if test="${not empty error_msg}">
        <div style="background:#fff5f5;border:1px solid #fca5a5;color:#ef4444;
                    border-radius:8px;padding:12px 16px;margin-bottom:16px;font-size:13px;">
          ${error_msg}
        </div>
      </c:if>

      <form id="updateForm"
            action="${pageContext.request.contextPath}/jobseeker/updateUser.do"
            method="post">

        <div class="form-card">

          <!-- 기본 정보 -->
          <div class="sec-title">기본 정보</div>

          <div class="fg-row">
            <div class="fg">
              <label>이름</label>
              <input type="text" name="user_name" class="fi"
                value="${member.user_name}" placeholder="이름을 입력하세요">
            </div>
            <div class="fg">
              <label>생년월일</label>
              <input type="date" name="user_birth_dt" class="fi"
                value="${member.user_birth_dt}">
            </div>
          </div>

          <div class="fg-row">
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
          </div>

          <div class="fg-row one">
            <div class="fg">
              <label>이메일 <span class="req">*</span></label>
              <input type="email" name="user_email" id="user_email" class="fi"
                value="${member.user_email}" placeholder="example@email.com" maxlength="30">
              <span id="msg_email" class="err-msg"></span>
            </div>
          </div>

          <hr class="form-divider">

          <!-- 주소 -->
          <div class="sec-title" style="margin-top:0;">주소</div>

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

        </div><%-- /form-card --%>

        <div class="form-actions">
          <button type="button" class="btn-cancel" onclick="history.back()">취소</button>
          <button type="submit" class="btn-save">저장하기</button>
        </div>

      </form>
    </div><%-- /main-content --%>

  </div><%-- /page-wrap --%>

  <footer id="page-footer">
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
  /* 전화번호 자동 하이픈 */
  $('#user_phone').on('input', function() {
    var v = $(this).val().replace(/[^0-9]/g,'');
    if (v.length <= 3)      $(this).val(v);
    else if (v.length <= 7) $(this).val(v.slice(0,3)+'-'+v.slice(3));
    else                    $(this).val(v.slice(0,3)+'-'+v.slice(3,7)+'-'+v.slice(7,11));
  });

  /* 유효성 검사 */
  document.getElementById('updateForm').addEventListener('submit', function(e) {
    var ok = true;

    var email = document.getElementById('user_email');
    var msgE  = document.getElementById('msg_email');
    if (!email.value.trim()) {
      email.classList.add('err');
      msgE.textContent = '이메일을 입력하세요.';
      msgE.style.display = 'block';
      ok = false;
    } else { email.classList.remove('err'); msgE.style.display = 'none'; }

    var phone = document.getElementById('user_phone');
    var msgP  = document.getElementById('msg_phone');
    if (!phone.value.trim()) {
      phone.classList.add('err');
      msgP.textContent = '전화번호를 입력하세요.';
      msgP.style.display = 'block';
      ok = false;
    } else { phone.classList.remove('err'); msgP.style.display = 'none'; }

    if (!ok) e.preventDefault();
  });

  /* 우편번호 API */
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
        document.getElementById('user_addr2').focus();
      }
    }).open();
  }
  </script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
