<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>공고 지원</title>

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/MY.css" type="text/css">

</head>

<body>

	<div class="page-main">

		<jsp:include page="/WEB-INF/views/common/header.jsp" />

		<div class="main-content">

			<div class="resume-select-container">

				<div class="resume-select-box">

					<div class="resume-select-header">

						<h2>이력서 선택</h2>
						<p class="resume-select-sub">지원할 이력서를 선택해주세요</p>

					</div>

					<form
						action="${pageContext.request.contextPath}/apply/applyInsert.do"
						method="post">

						<input type="hidden" name="post_num" value="${post_num}">

						<c:forEach var="resume" items="${resumeList}">

							<div class="resume-card">

								<!-- 상단 영역 -->
								<div class="resume-card-top">

									<div class="resume-card-left">

										<input type="radio" id="resume-${resume.resume_num}"
											name="resume_num" value="${resume.resume_num}" required>

										<div class="resume-info">

											<label class="resume-title" for="resume-${resume.resume_num}">

												${resume.resume_title} </label>

											<div class="resume-meta">

												<span> <c:choose>

														<c:when test="${resume.is_opened == 'Y'}">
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

									<!-- ▼ 버튼 -->
									<button type="button" class="resume-toggle-btn"
										onclick="toggleResume(${resume.resume_num}, this)">
										<span>▼</span>
									</button>

								</div>

								<!-- 숨겨질 상세 -->
								<div class="resume-detail"
									id="resume-detail-${resume.resume_num}">

									<div class="detail-section">

										<h4>학력</h4>
										<p>${resume.resume_education}</p>

									</div>

									<div class="detail-section">

										<h4>기술 스택</h4>
										<div class="skill-box">${resume.resume_skill}</div>

									</div>

									<div class="detail-section">

										<h4>자기소개</h4>
										<div class="introduce-box">${resume.resume_introduce}</div>

									</div>

									<div class="detail-section">

										<h4>경력</h4>

										<c:choose>

											<c:when test="${empty resume.careerList}">

												<p>등록된 경력이 없습니다.</p>

											</c:when>

											<c:otherwise>

												<c:forEach var="career" items="${resume.careerList}">

													<div class="career-item">

														<p>
															<strong>회사명:</strong> ${career.company_name}
														</p>

														<p>
															<strong>기간:</strong> ${career.start_date} ~
															${career.end_date}
														</p>

														<p>
															<strong>업무:</strong> ${career.job_desc}
														</p>

													</div>

												</c:forEach>

											</c:otherwise>

										</c:choose>

									</div>

								</div>

							</div>

						</c:forEach>

						<div class="resume-btn-area">

							<input type="submit" value="지원하기" class="apply-submit-btn">

							<input type="button" value="취소" class="apply-cancel-btn"
								onclick="location.href='${pageContext.request.contextPath}/job/jobDetail.do?post_num=${post_num}'">

						</div>

					</form>
				</div>
			</div>

		</div>

		<jsp:include page="/WEB-INF/views/common/footer.jsp" />

	</div>
	<script>
function toggleResume(resumeNum, button){

	// 현재 클릭한 상세 영역
	const currentDetail =
		document.getElementById(
			"resume-detail-" + resumeNum
		);

	// 현재 열려있는지 확인
	const isOpen =
		currentDetail.classList.contains("open");

	// 모든 상세 닫기
	const allDetails =
		document.querySelectorAll(".resume-detail");

	allDetails.forEach(detail => {
		detail.classList.remove("open");
	});

	// 모든 버튼 회전 제거
	const allButtons =
		document.querySelectorAll(".resume-toggle-btn");

	allButtons.forEach(btn => {
		btn.classList.remove("rotate");
	});

	// 현재 것이 닫혀있던 상태면 다시 열기
	if(!isOpen){

		currentDetail.classList.add("open");

		button.classList.add("rotate");
	}
}
</script>
</body>
</html>