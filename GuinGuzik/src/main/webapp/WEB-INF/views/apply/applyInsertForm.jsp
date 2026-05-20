<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>공고 지원</title>

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/MY.css"
	type="text/css">

</head>

<body>

<div class="page-main">

	<jsp:include page="/WEB-INF/views/common/header.jsp"/>

	<div class="main-content">

		<div class="resume-select-container">

			<div class="resume-select-header">

				<h2>이력서 선택</h2>

			</div>

			<form action="${pageContext.request.contextPath}/apply/applyInsert.do"
				method="post">

				<input type="hidden"
					name="post_num"
					value="${post_num}">

				<c:forEach var="resume" items="${resumeList}">

					<label class="resume-card">

						<div class="resume-card-left">

							<input type="radio"
								name="resume_num"
								value="${resume.resume_num}"
								required>

							<div class="resume-info">

								<div class="resume-title">
									${resume.resume_title}
								</div>

								<div class="resume-meta">

									<span>
										<c:choose>

											<c:when test="${resume.resume_public == 'Y'}">
												공개
											</c:when>

											<c:otherwise>
												비공개
											</c:otherwise>

										</c:choose>
									</span>

								</div>

							</div>

						</div>

					</label>

				</c:forEach>

				<div class="resume-btn-area">

					<input type="submit"
						value="지원하기"
						class="apply-submit-btn">

					<input type="button"
						value="취소"
						class="apply-cancel-btn"
						onclick="location.href='${pageContext.request.contextPath}/job/jobDetail.do?post_num=${post_num}'">

				</div>

			</form>

		</div>

	</div>

	<jsp:include page="/WEB-INF/views/common/footer.jsp"/>

</div>

</body>
</html>