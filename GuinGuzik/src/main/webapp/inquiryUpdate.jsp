<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    request.setAttribute("activeMenu", "inquiry");

    // 테스트용 로그인 세션
    session.setAttribute("user_num", 1);
    session.setAttribute("user_auth", 2);
    session.setAttribute("user_name", "기업님");

    request.setAttribute("notification_count", 3);
%>

<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>문의글 수정 - 잡아따</title>

<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/DW.css">
</head>

<body>

<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="main-content">

    <div class="inquiry-write-container">

        <h2 class="inquiry-write-title">
            💬 문의글 수정
        </h2>

        <form action="#"
              method="post"
              id="inquiryUpdateForm">

            <!-- 문의 번호 -->
            <input type="hidden"
                   name="inquiry_num"
                   value="${inquiry.inquiry_num}">

            <!-- 제목 -->
            <div class="inquiry-form-group">

                <label for="title">
                    제목 <span class="required">*</span>
                </label>

                <input type="text"
                       id="title"
                       name="title"
                       value="${inquiry.title}"
                       placeholder="문의 제목을 입력하세요.">

            </div>

            <!-- 내용 -->
            <div class="inquiry-form-group">

                <label for="content">
                    내용 <span class="required">*</span>
                </label>

                <textarea id="content"
                          name="content"
                          placeholder="문의 내용을 작성해주세요.">${inquiry.content}</textarea>

            </div>

            <!-- 버튼 -->
            <div class="inquiry-write-actions">

                <button type="submit"
                        class="btn btn-primary inquiry-submit-btn">
                    수정
                </button>

                <a href="${pageContext.request.contextPath}/inquiryList.jsp"
                   class="btn btn-outline inquiry-cancel-btn">
                    취소
                </a>

            </div>

        </form>

    </div>

</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>

</body>
</html>