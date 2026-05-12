<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    request.setAttribute("activeMenu", "inquiry");
%>

<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<title>문의 답변 - 잡아따</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/DW.css">
</head>

<body>

<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="main-content">

    <div class="inquiry-write-container">

        <h2 class="inquiry-write-title">
            🛠 문의 답변
        </h2>

        <form action="${pageContext.request.contextPath}/inquiry/inquiryAnswer.do" method="post" id="inquiryAnswerForm">

            <input type="hidden" name="inq_no" value="${inquiry.inq_no}">

            <div class="inquiry-form-group">
                <label>문의 제목</label>

                <input type="text"
                       value="${inquiry.inq_title}"
                       readonly>
            </div>

            <div class="inquiry-form-group">
                <label>문의 내용</label>

                <textarea readonly>${inquiry.inq_content}</textarea>
            </div>

            <div class="inquiry-form-group">
                <label for="ans_content">
                    답변 내용 <span class="required">*</span>
                </label>

                <textarea id="ans_content"
                          name="ans_content"
                          placeholder="답변 내용을 작성해주세요.">${inquiry.ans_content}</textarea>
            </div>

            <div class="inquiry-write-actions">
                <button type="submit" class="btn btn-primary inquiry-submit-btn">
                    답변 등록
                </button>

                <a href="${pageContext.request.contextPath}/inquiry/inquiryList.do"
                   class="btn btn-outline inquiry-cancel-btn">
                    목록
                </a>
            </div>

        </form>

    </div>

</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>

</body>
</html>