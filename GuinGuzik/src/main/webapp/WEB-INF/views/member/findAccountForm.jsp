<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
    request.setAttribute("activeMenu", "");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>계정찾기 - 잡아따</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/DW.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/footer.css" type="text/css">
</head>

<body>

<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="find-account-page">

	<div class="find-account-container">

		<h2 class="find-account-title">계정찾기</h2>

		<!-- 1차 탭 : 회원유형 -->
		<div class="find-main-tab">
			<button type="button" class="find-main-tab-btn active" data-member="user">구직자</button>
			<button type="button" class="find-main-tab-btn" data-member="company">기업회원</button>
		</div>

		<!-- 2차 탭 : 아이디/비밀번호 -->
		<div class="find-sub-tab">
			<button type="button" class="find-sub-tab-btn active" data-type="id">아이디 찾기</button>
			<button type="button" class="find-sub-tab-btn" data-type="pw">비밀번호 찾기</button>
		</div>

		<!-- 구직자 아이디 찾기 -->
		<form class="find-form active" id="user-id-form" method="post">

			<div class="login-form-group">
				<label for="user_id_email">이메일</label>

				<div class="find-email-row">
					<input type="text" id="user_id_email" name="email"
					       placeholder="가입한 이메일을 입력하세요.">

					<button type="button" class="find-small-btn" id="sendUserIdCodeBtn">
						인증코드 발송
					</button>
				</div>
			</div>

			<div class="login-form-group">
				<label for="user_id_code">인증코드</label>
				<input type="text" id="user_id_code" name="authCode"
				       placeholder="이메일로 받은 인증코드를 입력하세요.">
			</div>

			<div class="find-code-check-row">

				<button type="button"
				        class="login-submit-btn"
				        id="findUserIdBtn">
					인증 확인
				</button>
			
			</div>
			
			<div class="find-result-box" id="userIdResultBox">
				회원님의 아이디는
				<strong id="userIdResultText"></strong>
				입니다.
			</div>

		</form>

		<!-- 구직자 비밀번호 찾기 -->
		<form class="find-form" id="user-pw-form" method="post">

			<div class="login-form-group">
				<label for="user_pw_id">아이디</label>
				<input type="text" id="user_pw_id" name="id"
				       placeholder="아이디를 입력하세요.">
			</div>

			<div class="login-form-group">
				<label for="user_pw_email">이메일</label>

				<div class="find-email-row">
					<input type="text" id="user_pw_email" name="email"
					       placeholder="가입한 이메일을 입력하세요.">

					<button type="button" class="find-small-btn" id="sendUserPwCodeBtn">
						인증코드 발송
					</button>
				</div>
			</div>

			<div class="login-form-group">
				<label for="user_pw_code">인증코드</label>
				<input type="text" id="user_pw_code" name="authCode"
				       placeholder="이메일로 받은 인증코드를 입력하세요.">
			</div>

			<button type="button" class="login-submit-btn" id="checkUserPwCodeBtn">
				인증 확인
			</button>

			<div class="password-reset-box" id="userPwResetBox">

				<div class="login-form-group">
					<label for="user_new_pw">새 비밀번호</label>
					<input type="password" id="user_new_pw" name="newPassword"
					       placeholder="새 비밀번호를 입력하세요.">
				</div>

				<div class="login-form-group">
					<label for="user_new_pw_check">새 비밀번호 확인</label>
					<input type="password" id="user_new_pw_check"
					       placeholder="새 비밀번호를 한 번 더 입력하세요.">
				</div>

				<button type="button" class="login-submit-btn" id="resetUserPwBtn">
					비밀번호 변경
				</button>

			</div>

		</form>

		<!-- 기업회원 아이디 찾기 -->
		<form class="find-form" id="company-id-form"
		      action="${pageContext.request.contextPath}/member/findCompanyId.do"
		      method="post">
		
			<div class="login-form-group">
				<label for="company_id_manager_name">담당자명</label>
				<input type="text" id="company_id_manager_name" name="managerName"
				       placeholder="가입한 담당자명을 입력하세요.">
			</div>
		
			<div class="login-form-group">
				<label for="company_id_biznum">사업자등록번호</label>
				<input type="text" id="company_id_biznum" name="businessNum"
				       placeholder="사업자등록번호를 입력하세요.">
			</div>
		
			<button type="button" class="login-submit-btn" id="findCompanyIdBtn">
				아이디 찾기
			</button>
			
			<div class="find-result-box" id="companyIdResultBox">
				회원님의 기업 아이디는
				<strong id="companyIdResultText"></strong>
				입니다.
			</div>
		</form>
		
		<!-- 기업회원 비밀번호 찾기 -->
		<form class="find-form" id="company-pw-form"
		      action="${pageContext.request.contextPath}/member/checkCompanyForPw.do"
		      method="post">
		
			<div class="login-form-group">
				<label for="company_pw_id">아이디</label>
				<input type="text" id="company_pw_id" name="id"
				       placeholder="아이디를 입력하세요.">
			</div>
		
			<div class="login-form-group">
				<label for="company_pw_manager_name">담당자명</label>
				<input type="text" id="company_pw_manager_name" name="managerName"
				       placeholder="가입한 담당자명을 입력하세요.">
			</div>
		
			<div class="login-form-group">
				<label for="company_pw_biznum">사업자등록번호</label>
				<input type="text" id="company_pw_biznum" name="businessNum"
				       placeholder="사업자등록번호를 입력하세요.">
			</div>
		
			<button type="button" class="login-submit-btn" id="checkCompanyPwBtn">
				비밀번호 재설정
			</button>
			
			<div class="password-reset-box" id="companyPwResetBox">
			
				<div class="login-form-group">
					<label for="company_new_pw">새 비밀번호</label>
					<input type="password" id="company_new_pw" name="newPassword"
					       placeholder="새 비밀번호를 입력하세요.">
				</div>
			
				<div class="login-form-group">
					<label for="company_new_pw_check">새 비밀번호 확인</label>
					<input type="password" id="company_new_pw_check"
					       placeholder="새 비밀번호를 한 번 더 입력하세요.">
				</div>
			
				<button type="button" class="login-submit-btn" id="resetCompanyPwBtn">
					비밀번호 변경
				</button>
			
			</div>
		</form>

		<div class="find-bottom-menu">
			<a href="${pageContext.request.contextPath}/member/loginForm.do">로그인으로 돌아가기</a>
			<a href="${pageContext.request.contextPath}/member/registerUserForm.do" id="findJoinLink">회원가입</a>
		</div>

	</div>

</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
  
<script>
	window.onload = function() {

		const mainTabs = document.querySelectorAll('.find-main-tab-btn');
		const subTabs = document.querySelectorAll('.find-sub-tab-btn');
		const forms = document.querySelectorAll('.find-form');

		let selectedMember = 'user';
		let selectedType = 'id';

		function showForm() {
			forms.forEach(function(form) {
				form.classList.remove('active');
			});

			const targetForm = document.getElementById(selectedMember + '-' + selectedType + '-form');
			targetForm.classList.add('active');
			
			const joinLink = document.getElementById('findJoinLink');

			if(selectedMember === 'company') {
				joinLink.href = '${pageContext.request.contextPath}/company/companyRegisterForm.do';
			}else{
				joinLink.href = '${pageContext.request.contextPath}/member/registerUserForm.do';
			}
		}

		mainTabs.forEach(function(tab) {
			tab.onclick = function() {
				mainTabs.forEach(function(btn) {
					btn.classList.remove('active');
				});

				this.classList.add('active');
				selectedMember = this.dataset.member;

				showForm();
			};
		});

		subTabs.forEach(function(tab) {
			tab.onclick = function() {
				subTabs.forEach(function(btn) {
					btn.classList.remove('active');
				});

				this.classList.add('active');
				selectedType = this.dataset.type;

				showForm();
			};
		});

		/* 구직자 아이디 찾기 */
		document.getElementById('sendUserIdCodeBtn').onclick = function() {
			const email = document.getElementById('user_id_email').value.trim();
		
			if(email === '') {
				alert('이메일을 입력해주세요.');
				return;
			}
		
			fetch('${pageContext.request.contextPath}/member/sendUserIdAuthCode.do', {
				method: 'POST',
				headers: {
					'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8'
				},
				body: 'email=' + encodeURIComponent(email)
			})
			.then(function(response) {
				return response.json();
			})
			.then(function(param) {
				if(param.result === 'success') {
					alert('인증코드가 발송되었습니다.');
				}else if(param.result === 'emptyEmail') {
					alert('이메일을 입력해주세요.');
				}else{
					alert('메일 발송에 실패했습니다. 잠시 후 다시 시도해주세요.');
				}
			})
			.catch(function() {
				alert('요청 처리 중 오류가 발생했습니다.');
			});
		};

		document.getElementById('findUserIdBtn').onclick = function() {

			const code = document.getElementById('user_id_code').value.trim();

			if(code === '') {
				alert('인증코드를 입력해주세요.');
				return;
			}

			fetch('${pageContext.request.contextPath}/member/checkUserIdAuthCode.do', {
				method : 'POST',
				headers : {
					'Content-Type':'application/x-www-form-urlencoded; charset=UTF-8'
				},
				body : 'authCode=' + encodeURIComponent(code)
			})
			.then(function(response){
				return response.json();
			})
			.then(function(param){

				if(param.result === 'success'){

					const resultBox = document.getElementById('userIdResultBox');
					const resultText = document.getElementById('userIdResultText');

					resultText.textContent = param.userId;
					resultBox.style.display = 'block';

				}else if(param.result === 'notFound'){

					alert('해당 이메일로 가입된 아이디가 없습니다.');

				}else{

					alert('인증코드가 올바르지 않습니다.');
				}
			})
			.catch(function(){
				alert('요청 처리 중 오류가 발생했습니다.');
			});
		};

		/* 구직자 비밀번호 찾기 */
		const userPwResetBox = document.getElementById('userPwResetBox');

		document.getElementById('sendUserPwCodeBtn').onclick = function() {
			const id = document.getElementById('user_pw_id').value.trim();
			const email = document.getElementById('user_pw_email').value.trim();

			if(id === '') {
				alert('아이디를 입력해주세요.');
				return;
			}

			if(email === '') {
				alert('이메일을 입력해주세요.');
				return;
			}

			fetch('${pageContext.request.contextPath}/member/sendUserPwAuthCode.do', {
				method : 'POST',
				headers : {
					'Content-Type':'application/x-www-form-urlencoded; charset=UTF-8'
				},
				body : 'id=' + encodeURIComponent(id) + '&email=' + encodeURIComponent(email)
			})
			.then(function(response) {
				return response.json();
			})
			.then(function(param) {
				if(param.result === 'success') {
					alert('인증코드가 발송되었습니다.');
				}else if(param.result === 'notFound') {
					alert('아이디와 이메일이 일치하는 회원이 없습니다.');
				}else {
					alert('메일 발송에 실패했습니다.');
				}
			})
			.catch(function() {
				alert('요청 처리 중 오류가 발생했습니다.');
			});
		};

		document.getElementById('checkUserPwCodeBtn').onclick = function() {
			const code = document.getElementById('user_pw_code').value.trim();

			if(code === '') {
				alert('인증코드를 입력해주세요.');
				return;
			}

			fetch('${pageContext.request.contextPath}/member/checkUserPwAuthCode.do', {
				method : 'POST',
				headers : {
					'Content-Type':'application/x-www-form-urlencoded; charset=UTF-8'
				},
				body : 'authCode=' + encodeURIComponent(code)
			})
			.then(function(response) {
				return response.json();
			})
			.then(function(param) {
				if(param.result === 'success') {
					alert('이메일 인증이 완료되었습니다.');
					userPwResetBox.style.display = 'block';
				}else {
					alert('인증코드가 올바르지 않습니다.');
					userPwResetBox.style.display = 'none';
				}
			})
			.catch(function() {
				alert('요청 처리 중 오류가 발생했습니다.');
			});
		};

		document.getElementById('resetUserPwBtn').onclick = function() {
			const pw = document.getElementById('user_new_pw').value.trim();
			const pwCheck = document.getElementById('user_new_pw_check').value.trim();

			if(pw === '') {
				alert('새 비밀번호를 입력해주세요.');
				return;
			}

			if(pwCheck === '') {
				alert('새 비밀번호 확인을 입력해주세요.');
				return;
			}

			if(pw !== pwCheck) {
				alert('비밀번호가 일치하지 않습니다.');
				return;
			}

			fetch('${pageContext.request.contextPath}/member/resetUserPwAjax.do', {
				method : 'POST',
				headers : {
					'Content-Type':'application/x-www-form-urlencoded; charset=UTF-8'
				},
				body : 'newPassword=' + encodeURIComponent(pw)
			})
			.then(function(response) {
				return response.json();
			})
			.then(function(param) {
				if(param.result === 'success') {
					alert('비밀번호가 변경되었습니다. 다시 로그인해주세요.');
					location.href = '${pageContext.request.contextPath}/member/loginForm.do';
				}else if(param.result === 'notVerified') {
					alert('이메일 인증을 먼저 완료해주세요.');
				}else {
					alert('비밀번호 변경에 실패했습니다.');
				}
			})
			.catch(function() {
				alert('요청 처리 중 오류가 발생했습니다.');
			});
		};
		/* 기업회원 아이디 찾기 */
		document.getElementById('findCompanyIdBtn').onclick = function() {

			const managerName = document.getElementById('company_id_manager_name').value.trim();
			const businessNum = document.getElementById('company_id_biznum').value.trim();

			if(managerName === '') {
				alert('담당자명을 입력해주세요.');
				return;
			}

			if(businessNum === '') {
				alert('사업자등록번호를 입력해주세요.');
				return;
			}

			fetch('${pageContext.request.contextPath}/member/findCompanyId.do', {
				method : 'POST',
				headers : {
					'Content-Type':'application/x-www-form-urlencoded; charset=UTF-8'
				},
				body : 'managerName=' + encodeURIComponent(managerName)
				     + '&businessNum=' + encodeURIComponent(businessNum)
			})
			.then(function(response) {
				return response.json();
			})
			.then(function(param) {
				if(param.result === 'success') {

					const resultBox = document.getElementById('companyIdResultBox');
					const resultText = document.getElementById('companyIdResultText');

					resultText.textContent = param.companyId;
					resultBox.style.display = 'block';

				}else if(param.result === 'empty') {

					alert('담당자명과 사업자등록번호를 입력해주세요.');

				}else {

					alert('일치하는 기업회원 정보가 없습니다.');
				}
			})
			.catch(function() {
				alert('요청 처리 중 오류가 발생했습니다.');
			});
		};
		/* 기업회원 비밀번호 찾기 */
		const companyPwResetBox = document.getElementById('companyPwResetBox');

		document.getElementById('checkCompanyPwBtn').onclick = function() {

			const id = document.getElementById('company_pw_id').value.trim();
			const managerName = document.getElementById('company_pw_manager_name').value.trim();
			const businessNum = document.getElementById('company_pw_biznum').value.trim();

			if(id === '') {
				alert('아이디를 입력해주세요.');
				return;
			}

			if(managerName === '') {
				alert('담당자명을 입력해주세요.');
				return;
			}

			if(businessNum === '') {
				alert('사업자등록번호를 입력해주세요.');
				return;
			}

			fetch('${pageContext.request.contextPath}/member/checkCompanyForPw.do', {
				method : 'POST',
				headers : {
					'Content-Type':'application/x-www-form-urlencoded; charset=UTF-8'
				},
				body : 'id=' + encodeURIComponent(id)
				     + '&managerName=' + encodeURIComponent(managerName)
				     + '&businessNum=' + encodeURIComponent(businessNum)
			})
			.then(function(response) {
				return response.json();
			})
			.then(function(param) {
				if(param.result === 'success') {
					alert('기업회원 정보가 확인되었습니다.');
					companyPwResetBox.style.display = 'block';
				}else if(param.result === 'empty') {
					alert('아이디, 담당자명, 사업자등록번호를 모두 입력해주세요.');
					companyPwResetBox.style.display = 'none';
				}else {
					alert('일치하는 기업회원 정보가 없습니다.');
					companyPwResetBox.style.display = 'none';
				}
			})
			.catch(function() {
				alert('요청 처리 중 오류가 발생했습니다.');
			});
		};

		document.getElementById('resetCompanyPwBtn').onclick = function() {

			const pw = document.getElementById('company_new_pw').value.trim();
			const pwCheck = document.getElementById('company_new_pw_check').value.trim();

			if(pw === '') {
				alert('새 비밀번호를 입력해주세요.');
				return;
			}

			if(pwCheck === '') {
				alert('새 비밀번호 확인을 입력해주세요.');
				return;
			}

			if(pw !== pwCheck) {
				alert('비밀번호가 일치하지 않습니다.');
				return;
			}

			fetch('${pageContext.request.contextPath}/member/resetCompanyPassword.do', {
				method : 'POST',
				headers : {
					'Content-Type':'application/x-www-form-urlencoded; charset=UTF-8'
				},
				body : 'newPassword=' + encodeURIComponent(pw)
			})
			.then(function(response) {
				return response.json();
			})
			.then(function(param) {
				if(param.result === 'success') {
					alert('비밀번호가 변경되었습니다. 다시 로그인해주세요.');
					location.href = '${pageContext.request.contextPath}/member/loginForm.do';
				}else if(param.result === 'notVerified') {
					alert('기업회원 정보를 먼저 확인해주세요.');
				}else {
					alert('비밀번호 변경에 실패했습니다.');
				}
			})
			.catch(function() {
				alert('요청 처리 중 오류가 발생했습니다.');
			});
		};

	};
</script>

</body>
</html>