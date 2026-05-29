<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>기업 회원가입</title>
<script src="//t1.daumcdn.net/mapjsapi/bundle/postcode/prod/postcode.v2.js"></script>
<!-- Bootstrap -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Bootstrap Icon -->
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath }/css/MY.css">
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
</head>
<body>
<jsp:include page="/WEB-INF/views/common/header.jsp" />
	<div>
	
		<form action="companyRegister.do" id="registerForm">
		<h2 id="registerFormTitle">기업 회원가입</h2>
		<ul>
			<li>
				<label for="company_id">아이디*</label>
				<input type="text" id="company_id" name="company_id" min="4" maxlength="12" autocomplete="off">
				<input type="button" value="중복 체크" id="checkId"><br>
				<span id="message_company_id">4자 이상 12자 이하로 입력해주세요.</span>
			</li>
			<li>
				<label for="company_passwd">비밀번호*</label>
				<input type="password" id="company_passwd" name="company_passwd" min="8" maxlength="20"><br>
				<span id="message_company_passwd">8자 이상 12자 이하로 입력해주세요</span>
			</li>
			<li>
				<label for="company_cpasswd">비밀번호 확인*</label>
				<input type="password" id="company_cpasswd" name="company_cpasswd" min="8" maxlength="20"><br>
				<span></span>
			</li>
			<li>
				<label for="company_name">회사명*</label>
				<input type="text" id="company_name" name="company_name">
				<span id="message_company_name"></span>
			</li>
			<li>
				<label for="company_biz_reg_no">사업자등록번호*</label>
				<input type="number" id="company_biz_reg_no" name="company_biz_reg_no" maxlength="10">
				<span id="message_company_biz_reg_no"></span>
			</li>
			<li>
				<label for="company_rep_name">담당자명*</label>
				<input type="text" id="company_rep_name" name="company_rep_name">
				<span id="message_company_rep_name"></span>
			</li>
			<li>
				<label for="company_ceo_name">대표자명*</label>
				<input type="text" id="company_ceo_name" name="company_ceo_name">
				<span id="message_company_rep_name"></span>
			</li>
			<li>
				<label for="company_zipcode">우편번호</label>
				<input type="text" id="company_zipcode" name="company_zipcode">
				<input type="button" value="우편 번호 검색" onclick="execDaumPostcode('company')">
				<input type="text" id="company_addr1" name="company_addr1" placeholder="기본 주소">
				<input type="text" id="company_addr2" name="company_addr2" placeholder="상세 주소">
			</li>
			<li>
				<label for="company_emp_count">재직인원 수</label>
				<input type="number" id="company_emp_count" name="company_emp_count">
				<span id="message_company_emp_count"></span>
			</li>
			<li>
				<label for="company_net_profit">순 이익</label>
				<input type="number" id="company_net_profit" name="company_net_profit">
				<span id="message_company_net_profit"></span>
			</li>
			<li>
				<label for="company_sales_profit">매출 이익</label>
				<input type="number" id="company_sales_profit" name="company_sales_profit">
				<span id="message_company_sales_profit"></span>
			</li>
			<li>
				<label for="company_founded_date">설립일</label>
				<input type="date" id="company_founded_date" name="company_founded_date">
				<span id="message_company_founded_date"></span>
			</li>
			<li>
			<label>직무 카테고리</label>

			<!-- 직무 대분류 (항상 표시) -->
			<select id="mainJobCategory">
				<option value="">대분류 선택</option>
				<c:forEach var="jobMain" items="${jobMainList}">
					<c:if test="${jobMain.job_sort != 0}">
						<option value="${jobMain.job_sort}">${jobMain.job_name}</option>
					</c:if>
				</c:forEach>
				<option value="0">기타</option>
			</select>

			<!-- 직무 소분류 (대분류 기타 선택 시 hide) -->
			<select id="subJobCategory" name="job_num">
				<option value="">소분류 선택</option>
				<c:forEach var="job" items="${jobList}">
					<option value="${job.job_num}"
							data-sort="${job.job_sort}"
							style="display:none;">
						${job.job_details_name}
					</option>
				</c:forEach>
			</select>

			<!-- 대분류 기타 선택 시 등장 -->
			<div id="jobEtcBox" style="display:none; margin-top:8px;">
				<!-- 대분류 select2 -->
				<select id="jobEtcMainSelect">
					<option value="">대분류 선택</option>
					<c:forEach var="jobMain" items="${jobMainList}">
						<c:if test="${jobMain.job_sort != 0}">
							<option value="${jobMain.job_sort}">${jobMain.job_name}</option>
						</c:if>
					</c:forEach>
					<option value="ETC_MAIN">기타 (직접입력)</option>
				</select>
				<!-- 소분류 텍스트 input (대분류 선택 후 등장) -->
				<input type="text" id="jobEtcDetailsInput" name="job_add_details_name"
					   placeholder="소분류 직접 입력" style="display:none;" disabled>
				<!-- 대분류도 기타 선택 시 등장 -->
				<div id="jobEtcMainBox" style="display:none; margin-top:8px;">
					<input type="text" id="jobEtcMainInput" name="job_add_name"
						   placeholder="대분류 직접 입력" disabled>
				</div>
				<input type="hidden" id="jobAddNameHidden" name="job_add_name" disabled>
				<input type="hidden" id="jobEtcNumHidden" name="job_num" value="101" disabled>
				<input type="hidden" name="is_job_etc" value="Y" disabled id="isJobEtcHidden">
			</div>
			</li>
			
		<li>
			<label>지역 카테고리</label>

			<!-- 지역 대분류 -->
			<select id="mainRegionCategory">
				<option value="">대분류 선택</option>

				<c:forEach var="regionMain" items="${regionMainList}">
					<option value="${regionMain.region_sort}">
						${regionMain.region_name}
					</option>
				</c:forEach>
			</select>

			<!-- 지역 소분류 -->
			<select id="subRegionCategory" name="region_num">
				<option value="">소분류 선택</option>

				<c:forEach var="region" items="${regionList}">
					<option value="${region.region_num}"
							data-sort="${region.region_sort}"
							style="display:none;">
						${region.region_details_name}
					</option>
				</c:forEach>
			</select>

			<div id="etcBox2" style="display:none">
				<input type="text" id="etcInput2" placeholder="직접입력">
			</div>
		</li>
			
			<li>
				<label for="company_desc">회사 소개</label>
				<textarea rows="5" cols="50" name="company_desc" id="company_desc"></textarea>
			</li>
		</ul>
		<div>
			<input type="submit" value="회원 가입">
			<input type="button" value="돌아가기" onclick="location.href='${pageContext.request.contextPath}/main/main.do'">
		</div>
		</form>
<script>
$(function(){
	

let checkId = 0;

/* ── 기타 영역 표시/숨김 함수 (var로 선언해야 스코프 문제 없음) ── */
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

// 초기화
hideJobEtcBox();

/* 직무 대분류 변경 */
$('#mainJobCategory').change(function(){
	var sel = $(this).val();
	if (sel === '0') {
		$('#subJobCategory').hide().val('');
		showJobEtcBox();
	} else {
		$('#subJobCategory').show();
		$('#subJobCategory option').hide();
		$('#subJobCategory option:first').show();
		$('#subJobCategory option[data-sort="' + sel + '"]').show();
		$('#subJobCategory').val('');
		hideJobEtcBox();
	}
});

/* 기타 영역의 대분류 select 변경 */
$('#jobEtcMainSelect').change(function(){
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

/* 지역 카테고리 */
$('#mainRegionCategory').change(function(){

	let sort = $(this).val();

	$('#subRegionCategory option').hide();
	$('#subRegionCategory option:first').show();

	$('#subRegionCategory option[data-sort="' + sort + '"]').show();

	$('#subRegionCategory').val('');
});

/* 아이디 변경 시 중복체크 초기화 */
$('#company_id').keydown(function(){
	checkId = 0;
});

/* 아이디 중복 체크 */
$('#checkId').click(function(){

	if($('#company_id').val().trim() == ''){
		alert('아이디를 입력하세요');
		$('#company_id').focus();
		return;
	}

	$.ajax({
		url:'${pageContext.request.contextPath}/company/checkDuplicatedId.do',
		type:'post',
		data:{company_id:$('#company_id').val()},
		dataType:'json',
		success:function(param){

			if(param.result == 'idNotFound'){
				checkId = 1;
				alert('사용 가능한 아이디입니다.');
			}else if(param.result == 'idDuplicated'){
				checkId = 0;
				alert('이미 사용중인 아이디입니다.');
				$('#company_id').focus();
			}else{
				checkId = 0;
				alert('아이디 중복체크 오류');
			}
		},
		error:function(){
			checkId = 0;
			alert('네트워크 오류 발생');
		}
	});
});

/* 회원가입 유효성 검사 */
$('#registerForm').submit(function(){

	if($('#company_id').val().trim()==''){
		alert('아이디를 입력하세요');
		$('#company_id').focus();
		return false;
	}
	
	if($('#company_id').val().length < 4 ||
	  $('#company_id').val().length > 12){

	  alert('아이디는 4~12자로 입력하세요');
	  $('#company_id').focus();
	  return false;
	}

	if(checkId == 0){
		alert('아이디 중복체크를 하세요');
		return false;
	}

	if($('#company_passwd').val().trim()==''){
		alert('비밀번호를 입력하세요');
		$('#company_passwd').focus();
		return false;
	}
	
	if($('#company_passwd').val().length < 8 ||
	   $('#company_passwd').val().length > 12){

	   alert('비밀번호는 8~12자로 입력하세요');
	   $('#company_passwd').focus();
	   return false;
	}
	

	if($('#company_cpasswd').val().trim()==''){
		alert('비밀번호 확인을 입력하세요');
		$('#company_cpasswd').focus();
		return false;
	}

	if($('#company_passwd').val() != $('#company_cpasswd').val()){
		alert('비밀번호가 일치하지 않습니다');
		$('#company_cpasswd').focus();
		return false;
	}

	if($('#company_name').val().trim()==''){
		alert('회사명을 입력하세요');
		$('#company_name').focus();
		return false;
	}

	if($('#company_biz_reg_no').val().trim()==''){
		alert('사업자등록번호를 입력하세요');
		$('#company_biz_reg_no').focus();
		return false;
	}

	if($('#company_rep_name').val().trim()==''){
		alert('담당자명을 입력하세요');
		$('#company_rep_name').focus();
		return false;
	}

	if($('#company_ceo_name').val().trim()==''){
		alert('대표자명을 입력하세요');
		$('#company_ceo_name').focus();
		return false;
	}

	if($('#company_desc').val().trim()==''){
		alert('회사 소개를 입력하세요');
		$('#company_desc').focus();
		return false;
	}

});
function showMsg(id, text, type){
    var el = $('#' + id);
    el.text(text).removeClass('error success info');
    if(type) el.addClass(type);
  }

  window.execDaumPostcode = function(prefix){
    new daum.Postcode({
      oncomplete: function(data){
        var addr = data.userSelectedType==='R' ? data.roadAddress : data.jibunAddress;
        var extra = '';
        if(data.userSelectedType==='R'){
          if(data.bname!==''&&/[동|로|가]$/g.test(data.bname)) extra+=data.bname;
          if(data.buildingName!==''&&data.apartment==='Y') extra+=(extra!==''?', ':'')+data.buildingName;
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
});
</script>
	</div>
<!-- 우편번호 팝업 레이어 (구형 방식 호환) -->
<div id="layer" style="display:none;position:fixed;overflow:hidden;z-index:999;"></div>
	<jsp:include page="/WEB-INF/views/common/footer.jsp" />

</body>
</html>