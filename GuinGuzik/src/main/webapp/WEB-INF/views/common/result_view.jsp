<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>${result_title }</title>
<link rel="stylesheet" href="${ pageContext.request.contextPath}/css/style.css" type="text/css">
</head>
<body>
<%-- 회원가입 완료일 때만 alert 후 자동 이동 --%>
<c:choose>
  <c:when test="${result_title == '회원 가입 완료'}">
    <script type="text/javascript">
        alert("${result_msg}\n메인화면으로 이동합니다.");
        location.href = "${result_url}";
    </script>
  </c:when>
  <c:otherwise>
    <div class="page-main">
    <jsp:include page="/WEB-INF/views/common/header.jsp"/>
    <div class="content-main">
        <h2>${result_title }</h2>
        <div class="result-display">
            <div class="align-center">
                ${result_msg }
                <p>
                <input type="button" value="확인" onclick="location.href='${result_url}'">
            </div>
        </div>
    </div>
    </div>
  </c:otherwise>
</c:choose>
</body>
</html>
