<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<%
    request.setAttribute("activeMenu", "");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>로그인 - 잡아따</title>

<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/DW.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/footer.css" type="text/css">
</head>

<body>

<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="login-page">

    <div class="login-container">

        <h2 class="login-title">로그인</h2>

        <div class="login-tab">

		    <a href="${pageContext.request.contextPath}/member/loginForm.do"
		       class="tab-link active">
		        개인회원
		    </a>
		
		    <a href="${pageContext.request.contextPath}/company/companyLoginForm.do"
		       class="tab-link">
		        기업회원
		    </a>
		
		</div>

        <c:if test="${not empty login_error}">
            <div style="
                margin-bottom:16px;
                padding:12px;
                border-radius:8px;
                background:#fee2e2;
                color:#dc2626;
                font-size:14px;
                text-align:center;
                font-weight:bold;">
                ${login_error}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/member/login.do"
              method="post">

            <div class="login-form-group">
                <label for="id">아이디</label>

                <input type="text"
                       id="id"
                       name="id"
                       placeholder="아이디를 입력하세요.">
            </div>

            <div class="login-form-group">
                <label for="passwd">비밀번호</label>

                <input type="password"
                       id="passwd"
                       name="passwd"
                       placeholder="비밀번호를 입력하세요.">
            </div>

            <div class="login-check-wrap">

                <label class="check-label">
                    <input type="checkbox" name="login_keep">
                    로그인 유지
                </label>

                <label class="check-label">
                    <input type="checkbox" name="id_save">
                    아이디 저장
                </label>

            </div>

            <button type="submit"
                    class="login-submit-btn">
                로그인
            </button>

        </form>

        <div class="login-bottom-menu">

            <a href="${pageContext.request.contextPath}/member/findAccountForm.do">
    			아이디 / 비밀번호 찾기
			</a>

            <a href="${pageContext.request.contextPath}/member/registerUserForm.do">
                회원가입
            </a>

        </div>

    </div>

</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>

</body>
</html>