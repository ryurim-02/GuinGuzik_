<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>잡아따 - 기업문의하기</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/MY.css">
</head>
<body>
	<jsp:include page="/WEB-INF/views/common/header.jsp" />

	<div class="page-wrap">
		<c:set var="menu" value="chat" scope="request" />
		<jsp:include page="/WEB-INF/views/company/companySidebar.jsp" />

		<div class="content-area">

			<!-- 헤더 -->
			<div class="myjob-header">
				<div class="myjob-title">
					<i class="bi bi-chat-dots"></i> 문의하기
				</div>
				<a
					href="${pageContext.request.contextPath}/inquiry/companyInquiryWrite.do"
					class="btn-save"> <i class="bi bi-pencil"></i> 문의 작성
				</a>
			</div>

			<!-- FAQ -->
			<div class="info-card mb-4">
				<div class="info-title">
					<i class="bi bi-question-circle"></i> 자주 묻는 질문
				</div>
				<div class="faq-list">
					<div class="faq-item" onclick="toggleFaq(this)">
						<div class="faq-question">
							<span>Q. 기업회원은 바로 이용이 가능한가요?</span> <i
								class="bi bi-chevron-down faq-icon"></i>
						</div>
						<div class="faq-answer">A. 기업회원은 관리자의 승인 후 이용이 가능합니다.</div>
					</div>
					<div class="faq-item" onclick="toggleFaq(this)">
						<div class="faq-question">
							<span>Q. 공고 등록 후 수정이 가능한가요?</span> <i
								class="bi bi-chevron-down faq-icon"></i>
						</div>
						<div class="faq-answer">A. 공고 관리 페이지에서 모집 중인 공고에 한해 수정이
							가능합니다.</div>
					</div>
					<div class="faq-item" onclick="toggleFaq(this)">
						<div class="faq-question">
							<span>Q. 기업 정보 수정은 어떻게 하나요?</span> <i
								class="bi bi-chevron-down faq-icon"></i>
						</div>
						<div class="faq-answer">A. 기업 홈 > 수정하기에서 정보 수정 요청이 가능하며, 관리자
							검토 후 반영됩니다.</div>
					</div>
				</div>
			</div>

			<!-- 문의 목록 -->
			<div class="myjob-table-wrap">
				<table class="myjob-table">
					<thead>
						<tr>
							<th>번호</th>
							<th>제목</th>
							<th>작성일</th>
							<th>상태</th>
						</tr>
					</thead>
					<tbody>
						<c:choose>
							<c:when test="${empty list}">
								<tr>
									<td colspan="4" class="empty-cell"><i
										class="bi bi-chat-square"></i> 등록된 문의 내역이 없습니다.</td>
								</tr>
							</c:when>
							<c:otherwise>
								<c:forEach var="inquiry" items="${list}">
									<c:choose>
										<%-- PENDING이면 기업 수정 폼으로 --%>
										<c:when test="${inquiry.inq_status == 'PENDING'}">
											<tr style="cursor: pointer"
												onclick="location.href='${pageContext.request.contextPath}/inquiry/companyInquiryUpdateForm.do?inq_no=${inquiry.inq_no}'">
										</c:when>
										<c:otherwise>
											<tr style="cursor: pointer"
												onclick="location.href='${pageContext.request.contextPath}/inquiry/companyInquiryDetail.do?inq_no=${inquiry.inq_no}'">
										</c:otherwise>
									</c:choose>
									<td>${inquiry.inq_no}</td>
									<td>${inquiry.inq_title}</td>
									<td><fmt:formatDate value="${inquiry.inq_created_at}"
											pattern="yyyy.MM.dd" /></td>
									<td><c:choose>
											<c:when test="${inquiry.inq_status == 'PENDING'}">
												<span class="apply-badge apply-badge-applied">답변대기</span>
											</c:when>
											<c:when test="${inquiry.inq_status == 'COMPLETE'}">
												<span class="apply-badge apply-badge-passed">답변완료</span>
											</c:when>
											<c:otherwise>
                                                ${inquiry.inq_status}
                                            </c:otherwise>
										</c:choose></td>
									</tr>
								</c:forEach>
							</c:otherwise>
						</c:choose>
					</tbody>
				</table>
			</div>

			<!-- 페이지네이션 -->
			<div class="myjob-pagination">
				<c:choose>
					<c:when test="${pageNum > 1}">
						<a
							href="${pageContext.request.contextPath}/inquiry/companyInquiryList.do?pageNum=${pageNum - 1}">
							<i class="bi bi-chevron-left"></i>
						</a>
					</c:when>
					<c:otherwise>
						<span style="color: #d1d5db"><i class="bi bi-chevron-left"></i></span>
					</c:otherwise>
				</c:choose>

				<c:forEach var="i" begin="1" end="${pageCount}">
					<c:choose>
						<c:when test="${i == pageNum}">
							<span>${i}</span>
						</c:when>
						<c:otherwise>
							<a
								href="${pageContext.request.contextPath}/inquiry/companyInquiryList.do?pageNum=${i}">${i}</a>
						</c:otherwise>
					</c:choose>
				</c:forEach>

				<c:choose>
					<c:when test="${pageNum < pageCount}">
						<a
							href="${pageContext.request.contextPath}/inquiry/companyInquiryList.do?pageNum=${pageNum + 1}">
							<i class="bi bi-chevron-right"></i>
						</a>
					</c:when>
					<c:otherwise>
						<span style="color: #d1d5db"><i class="bi bi-chevron-right"></i></span>
					</c:otherwise>
				</c:choose>
			</div>

		</div>
		<%-- /content-area --%>
	</div>

	<jsp:include page="/WEB-INF/views/common/footer.jsp" />

	<script>
		function toggleFaq(el) {
			const answer = el.querySelector('.faq-answer');
			const icon = el.querySelector('.faq-icon');
			const isOpen = answer.style.display === 'block';
			answer.style.display = isOpen ? 'none' : 'block';
			icon.style.transform = isOpen ? 'rotate(0deg)' : 'rotate(180deg)';
		}
	</script>
</body>
</html>
