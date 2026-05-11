<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>잡아따 - 기업 마이페이지</title>
<!-- Bootstrap -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Bootstrap Icon -->
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath }/css/MY.css">
</head>
<body>
	<jsp:include page="/WEB-INF/views/common/header.jsp" />
	<div class="page-wrap">
		<c:set var="menu" value="home" scope="request"/>
		<jsp:include page="companySidebar.jsp" />

		<!-- 메인 콘텐츠 -->
		<div class="content-area">

			<div class="page-title">기업 마이페이지</div>

			<!-- 통계 카드 -->
			<div class="status-wrap">

				<div class="status-card">
					<div class="status-icon">📋</div>
					<div class="status-number">4</div>
					<div class="status-title">등록 공고</div>
				</div>

				<div class="status-card">
					<div class="status-icon">👥</div>
					<div class="status-number">12</div>
					<div class="status-title">총 지원자</div>
				</div>

				<div class="status-card">
					<div class="status-icon">🔔</div>
					<div class="status-number text-danger">5</div>
					<div class="status-title">미확인 알림</div>
				</div>

			</div>


			<!-- 기업 정보 -->
			<div class="info-card">

				<div class="info-title">
					<i class="bi bi-gear-fill"></i> 기업 정보
				</div>

				<form action="updateCompany.do" method="post">

					<div class="row">

						<div class="col-md-6 mb-4">
							<label class="form-label">회사명</label>

							<div class="info-value">(주)좋은회사</div>
						</div>

						<div class="col-md-6 mb-4">
							<label class="form-label">대표자명</label>

							<div class="info-value">김대표</div>
						</div>

						<div class="col-md-6 mb-4">
							<label class="form-label">회사 주소</label>

							<div class="info-value">(03291) 서울고로 17 109동 2938호</div>
						</div>

						<div class="col-md-6 mb-4">
							<label class="form-label">담당자명</label>

							<div class="info-value">김담당</div>
						</div>

					</div>

					<div class="btn-area">
						<input type="button" value="수정하기" class="btn btn-primary"
							onclick="location.href='companyModifyForm.do'">
					</div>

				</form>

			</div>

		</div>

	</div>
	<jsp:include page="/WEB-INF/views/common/footer.jsp" />

</body>
</html>
