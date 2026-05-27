<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>잡아따 - 문의 수정</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/MY.css">
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
</head>
<body>
	<jsp:include page="/WEB-INF/views/common/header.jsp" />

	<div class="page-wrap">
		<c:set var="menu" value="chat" scope="request" />
		<jsp:include page="/WEB-INF/views/company/companySidebar.jsp" />

		<div class="content-area">

			<div class="myjob-header">
				<div class="myjob-title">
					<i class="bi bi-pencil"></i> 문의 수정
				</div>
				<span class="apply-badge apply-badge-applied">답변대기 상태에서만 수정
					가능합니다</span>
			</div>

			<div class="info-card">
				<form
					action="${pageContext.request.contextPath}/inquiry/companyInquiryUpdate.do"
					method="post" id="inquiryUpdateForm">

					<input type="hidden" name="inq_no" value="${inquiry.inq_no}">

					<div class="row g-4">
						<div class="col-12">
							<label class="form-label fw-bold">제목 <span
								class="text-danger">*</span></label> <input type="text"
								class="form-control" name="inq_title" id="inq_title"
								value="${inquiry.inq_title}" placeholder="문의 제목을 입력하세요.">
						</div>
						<div class="col-12">
							<label class="form-label fw-bold">내용 <span
								class="text-danger">*</span></label>
							<textarea class="form-control" name="inq_content"
								id="inq_content" rows="8" placeholder="문의 내용을 작성해주세요.">${inquiry.inq_content}</textarea>
						</div>
					</div>

					<div class="btn-area mt-4">
						<button type="submit" class="btn-save">
							<i class="bi bi-check-lg"></i> 수정 완료
						</button>
						<button type="button" class="btn-cancel"
							onclick="location.href='${pageContext.request.contextPath}/company/companyInquiryList.do'">
							<i class="bi bi-x-lg"></i> 취소
						</button>
					</div>

				</form>
			</div>

		</div>
	</div>

	<jsp:include page="/WEB-INF/views/common/footer.jsp" />

	<script>
$('#inquiryUpdateForm').submit(function() {
    if ($('#inq_title').val().trim() === '') {
        alert('제목을 입력하세요.');
        $('#inq_title').focus();
        return false;
    }
    if ($('#inq_content').val().trim() === '') {
        alert('내용을 입력하세요.');
        $('#inq_content').focus();
        return false;
    }
});
</script>
</body>
</html>
