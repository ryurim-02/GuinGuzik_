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
    /* 대/소분류 나란히 배치를 위한 스타일 */
    .category-flex { display: flex; gap: 10px; margin-bottom: 8px; }
    select { width: 100%; height: 54px; border: 1.5px solid #e2e8f0; border-radius: 14px; padding: 0 15px; font-size: 15px; background-color: #fff; }
    .star { color: #ef4444; margin-left: 2px; }
</style>
</head>
<body>

    <jsp:include page="/WEB-INF/views/common/header.jsp"/>

    <div class="register-container">
        <div class="register-card">
            <h2 class="register-title">회원가입</h2>

            <form id="registerForm" action="${pageContext.request.contextPath}/member/registerUser.do" method="post">
                <input type="hidden" name="user_type" value="1">

                <div class="form-group">
                    <label for="user_id">아이디 <span class="star">★</span></label>
                    <div class="input-flex">
                        <input type="text" id="user_id" name="user_id" placeholder="영문+숫자 4~12자" maxlength="12">
                        <button type="button" class="btn-side" id="id_check">중복체크</button>
                    </div>
                    <div id="message_id" style="font-size:12px; margin-top:5px;"></div>
                </div>

                <div class="form-group">
                    <label for="user_pw">비밀번호 <span class="star">★</span></label>
                    <input type="password" id="user_passwd" name="user_passwd" placeholder="8~20자, 대문자·숫자·특수문자 포함 권장">
                </div>

                <div class="form-group">
                    <label for="user_pw_confirm">비밀번호 확인 <span class="star">★</span></label>
                    <input type="password" id="user_passwd_confirm" placeholder="비밀번호를 다시 입력하세요">
                    <div id="message_pw" style="font-size:12px; margin-top:5px;"></div>
                </div>

                <hr style="border: 0; border-top: 1px solid #f1f5f9; margin: 30px 0;">

                <div class="form-group">
                    <label for="user_name">이름 <span class="star">★</span></label>
                    <input type="text" id="user_name" name="user_name" placeholder="이름을 입력하세요">
                </div>

                <div class="form-group">
                    <label for="user_email">이메일 <span class="star">★</span></label>
                    <input type="email" id="user_email" name="user_email" placeholder="example@jobadda.com">
                </div>

                <div class="form-group">
                    <label for="user_birth_dt">생년월일 <span class="star">★</span></label>
                    <input type="text" id="user_birth_dt" name="user_birth_dt" placeholder="YYYYMMDD (예: 19990101)" maxlength="8">
                </div>

                <div class="form-group">
                    <label for="user_phone">전화번호 <span class="star">★</span></label>
                    <input type="text" id="user_phone" name="user_phone" placeholder="010-0000-0000">
                </div>

                <div class="form-group">
                    <label>주소 <span class="star">★</span></label>
                    <div class="input-flex" style="margin-bottom:8px;">
                        <input type="text" id="zipcode" name="user_zipcode" readonly placeholder="우편번호">
                        <button type="button" class="btn-side" onclick="execDaumPostcode()">우편번호 찾기</button>
                    </div>
                    <input type="text" id="user_addr1" name="user_addr1" readonly placeholder="기본주소" style="margin-bottom:8px;">
                    <input type="text" id="user_addr2" name="user_addr2" placeholder="나머지 주소를 입력하세요">
                </div>

                <hr style="border: 0; border-top: 1px solid #f1f5f9; margin: 30px 0;">

                <div class="form-group">
                    <label>직무 카테고리 <span class="star">★</span></label>
                    <div class="category-flex">
                        <select id="mainJobCategory" name="job_sort">
                            <option value="">대분류 선택</option>
                            <c:forEach var="jobMain" items="${jobMainList}">
                                <option value="${jobMain.job_sort}">${jobMain.job_name}</option>
                            </c:forEach>
                        </select>
                        <select id="subJobCategory" name="job_num">
                            <option value="">소분류 선택</option>
                            <c:forEach var="job" items="${jobList}">
                                <option value="${job.job_num}" data-sort="${job.job_sort}" style="display:none;">${job.job_details_name}</option>
                            </c:forEach>
                        </select>
                    </div>
                </div>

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
                                <option value="${region.region_num}" data-sort="${region.region_sort}" style="display:none;">${region.region_details_name}</option>
                            </c:forEach>
                        </select>
                    </div>
                </div>

                <button type="submit" class="btn-register">가입하기</button>
            </form>
        </div>
    </div>

    <jsp:include page="/WEB-INF/views/common/footer.jsp"/>

    <script>
    $(function() {
        let checkId = 0;
     // 기존의 이 부분을 찾으세요 (대략 110행 근처)
        $('#id_check').click(function() {
            const userId = $('#user_id').val().trim();
            if (userId === '') { alert('아이디를 입력하세요'); return; }

            $.ajax({
                url: '${pageContext.request.contextPath}/member/checkId.do',
                type: 'post',
                // --- 여기서부터 수정 시작 ---
                data: {id: userId}, // 서버가 "id"로 받으므로 user_id를 id로 변경
                dataType: 'json',
                success: function(param) {
                    // 결과값이 "notFound"이므로 idNotFound를 notFound로 변경
                    if (param.result === 'notFound') { 
                        checkId = 1;
                        $('#message_id').css('color', '#2563eb').text('사용 가능한 아이디입니다.');
                    } else if (param.result === 'duplicated') {
                        checkId = 0;
                        $('#message_id').css('color', '#ef4444').text('이미 사용 중인 아이디입니다.');
                    }
                },
                // --- 여기까지 수정 완료 ---
                error: function() {
                    alert('네트워크 오류가 발생했습니다.');
                }
            });
        });
        /** 1. 직무/지역 카테고리 동적 제어 **/
        // 직무 필터링
        $('#mainJobCategory').change(function() {
            const selectedSort = $(this).val();
            $('#subJobCategory').val('').find('option').each(function() {
                if ($(this).val() === '' || $(this).data('sort') == selectedSort) {
                    $(this).show();
                } else {
                    $(this).hide();
                }
            });
        });

        // 지역 필터링
        $('#mainRegionCategory').change(function() {
            const selectedSort = $(this).val();
            $('#subRegionCategory').val('').find('option').each(function() {
                if ($(this).val() === '' || $(this).data('sort') == selectedSort) {
                    $(this).show();
                } else {
                    $(this).hide();
                }
            });
        });

        /** 2. 비밀번호 일치 실시간 체크 **/
        $('#user_pw, #user_pw_confirm').on('input', function() {
            const pw = $('#user_pw').val();
            const confirm = $('#user_pw_confirm').val();
            if(confirm === "") { $('#message_pw').text(''); }
            else if(pw === confirm) { $('#message_pw').css('color', '#2563eb').text('비밀번호가 일치합니다.'); }
            else { $('#message_pw').css('color', '#ef4444').text('비밀번호가 일치하지 않습니다.'); }
        });

        /** 3. 아이디 중복 확인 **/
        $('#id_check').click(function() {
            const userId = $('#user_id').val().trim();
            if (userId === '') { alert('아이디를 입력하세요'); return; }

            $.ajax({
                url: '${pageContext.request.contextPath}/member/checkId.do',
                type: 'post',
                data: {user_id: userId},
                dataType: 'json',
                success: function(param) {
                    if (param.result === 'idNotFound') {
                        checkId = 1;
                        $('#message_id').css('color', '#2563eb').text('사용 가능한 아이디입니다.');
                    } else {
                        checkId = 0;
                        $('#message_id').css('color', '#ef4444').text('이미 사용 중인 아이디입니다.');
                    }
                }
            });
        });

        $('#user_id').on('input', function() { checkId = 0; $('#message_id').text(''); });

        /** 4. 최종 유효성 검사 **/
        $('#registerForm').submit(function() {
            if (checkId === 0) { alert('아이디 중복 확인을 해주세요'); return false; }
            if ($('#user_pw').val() !== $('#user_pw_confirm').val()) { alert('비밀번호가 일치하지 않습니다'); return false; }
            if ($('#user_name').val().trim() === '') { alert('이름을 입력하세요'); return false; }
            if ($('#user_birth').val().trim().length !== 8) { alert('생년월일 8자리를 입력하세요'); return false; }
            if ($('#mainJobCategory').val() === '' || $('#subJobCategory').val() === '') { alert('직무를 선택해주세요'); return false; }
            if ($('#mainRegionCategory').val() === '' || $('#subRegionCategory').val() === '') { alert('지역을 선택해주세요'); return false; }
            return true;
        });
    });

    function execDaumPostcode() {
        new daum.Postcode({
            oncomplete: function(data) {
                var addr = data.userSelectedType === 'R' ? data.roadAddress : data.jibunAddress;
                document.getElementById('zipcode').value = data.zonecode;
                document.getElementById("address1").value = addr;
                document.getElementById("address2").focus();
            }
        }).open();
    }
    </script>
</body>
</html>