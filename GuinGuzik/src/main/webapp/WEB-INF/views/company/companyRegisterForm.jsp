<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>기업 회원가입</title>
</head>
<body>
	<div>
	<h2>기업 회원가입</h2>
		<form action="companyRegister.do" id="registerForm">
		<ul>
			<li>
				<label for="company_id">아이디*</label>
				<input type="text" id="company_id" name="company_id" min="4" maxlength="12" autocomplete="off">
				<input type="button" value="중복 체크" id="checkId"><br>
				<span id="company_id">4자 이상 12자 이하로 입력해주세요.</span>
			</li>
			<li>
				<label for="company_passwd">비밀번호*</label>
				<input type="password" id="company_passwd" name="company_passwd" min="8" maxlength="20"><br>
				<span id="company_passwd">8자 이상 12자 이하로 입력해주세요</span>
			</li>
			<li>
				<label for="company_cpasswd">비밀번호 확인*</label>
				<input type="password" id="company_cpasswd" name="company_cpasswd" min="8" maxlength="20"><br>
				<span></span>
			</li>
			<li>
				<label for="company_name">회사명*</label>
				<input type="text" id="company_name" name="company_name">
				<span id="company_name"></span>
			</li>
			<li>
				<label for="company_biz_reg_no">사업자등록번호*</label>
				<input type="number" id="company_biz_reg_no" name="company_biz_reg_no" maxlength="10">
				<span id="company_biz_reg_no"></span>
			</li>
			<li>
				<label for="company_rep_name">담당자명*</label>
				<input type="text" id="company_rep_name" name="company_rep_name">
				<span id="company_rep_name"></span>
			</li>
			<li>
				<label for="company_ceo_name">대표자명*</label>
				<input type="text" id="company_ceo_name" name="company_ceo_name">
				<span id="company_rep_name"></span>
			</li>
			<li>
				<label for="company_zipcode">우편번호</label>
				<input type="text" id="company_zipcode" name="company_zipcode">
				<input type="button" value="우편 번호 검색" onclick=""><br>
				<input type="text" id="company_addr1" name="company_addr1" placeholder="기본 주소">
				<input type="text" id="company_addr2" name="company_addr2" placeholder="상세 주소">
			</li>
			<li>
				<label for="company_emp_count">재직인원 수</label>
				<input type="number" id="company_emp_count" name="company_emp_count">
				<span id="company_emp_count"></span>
			</li>
			<li>
				<label for="company_net_profit">순 이익</label>
				<input type="number" id="company_net_profit" name="company_net_profit">
				<span id="company_net_profit"></span>
			</li>
			<li>
				<label for="company_sales_profit">매출 이익</label>
				<input type="number" id="company_sales_profit" name="company_sales_profit">
				<span id="company_sales_profit"></span>
			</li>
			<li>
				<label for="company_founded_date">설립일</label>
				<input type="date" id="company_founded_date" name="company_founded_date">
				<span id="company_founded_date"></span>
			</li>
			<li>
				<label>직무 카테고리</label>
				<select	id="mainJobCategory">
					<option value="">대분류 선택</option>
				</select>
				<select id="subJobCategory">
					<option value="">소분류 선택</option>
				</select>
				
				<div id="etcBox1" style="display:none">
					<input type="text" id="etcInput" placeholder="직접입력">
				</div>
			</li>
			
			<li>
				<label>지역 카테고리</label>
				<select	id="mainJobCategory">
					<option value="">대분류 선택</option>
				</select>
				<select id="subJobCategory">
					<option value="">소분류 선택</option>
				</select>
				<div id="etcBox2" style="display:none">
					<input type="text" id="etcInput" placeholder="직접입력">
				</div>
			</li>
			
			<li>
				<label for="company_desc">회사 소개</label>
				<textarea rows="5" cols="50" name="company_desc" id="company_desc"></textarea>
			</li>
		</ul>
		<div>
			<input type="submit" value="회원 가입">
			<input type="submit" value="돌아가기" onclick="location.href='${pageContext.request.contextPath}/main/main.do'">
		</div>
		</form>
	</div>
</body>
</html>