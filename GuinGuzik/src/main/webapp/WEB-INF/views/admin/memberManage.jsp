<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:set var="activeMenu" value="member" />

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>회원 관리</title>

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/header.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/footer.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/adminsidebar.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/adminMember.css">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
</head>
<script>
function openMemberModal(id, name, email, phone, date, auth) {
	document.getElementById('modalUserId').innerText = id;
	document.getElementById('modalUserName').innerText = name;
	document.getElementById('modalUserEmail').innerText = email;
	document.getElementById('modalUserPhone').innerText = phone || '-';
	document.getElementById('modalUserDate').innerText = date;

	let authText = '기타';
	if (auth == 2) authText = '구직자';
	else if (auth == 3) authText = '기업';
	else if (auth == 9) authText = '관리자';

	document.getElementById('modalUserAuth').innerText = authText;
	document.getElementById('memberModal').style.display = 'flex';
}

function closeMemberModal() {
	document.getElementById('memberModal').style.display = 'none';
}
</script>
<body>

	<div class="page-wrapper">

		<jsp:include page="/WEB-INF/views/common/header.jsp" />

		<main class="admin-member-page">
			<div class="admin-layout">

				<jsp:include page="/WEB-INF/views/admin/adminSidebar.jsp" />

				<section class="admin-member-content">
					<h2>👥 회원 관리</h2>

					<form
						action="${pageContext.request.contextPath}/admin/memberManage.do"
						method="get" class="member-search-box">
						<select name="keyfield">
							<option value="name">이름</option>
							<option value="id">아이디</option>
							<option value="email">이메일</option>
						</select> <input type="search" name="keyword" placeholder="검색어 입력">

						<input type="submit" value="검색">
					</form>

					<div class="member-table-box">
						<table class="member-table">
							<thead>
								<tr>
									<th>아이디</th>
									<th>이름</th>
									<th>이메일</th>
									<th>유형</th>
									<th>상태</th>
									<th>관리</th>
								</tr>
							</thead>

							<tbody>
								<c:forEach var="member" items="${list}">
									<tr>
										<td>${member.user_id}</td>
										<td>${member.user_name}</td>
										<td>${member.user_email}</td>
										<td><c:choose>
												<c:when test="${member.user_auth == 2}">구직자</c:when>
												<c:when test="${member.user_auth == 3}">기업</c:when>
												<c:when test="${member.user_auth == 9}">관리자</c:when>
												<c:otherwise>기타</c:otherwise>
											</c:choose></td>
										<td><span class="status active">활성</span></td>
										<td><input type="button" value="상세" class="btn-detail"
	onclick="openMemberModal(
		'${member.user_id}',
		'${member.user_name}',
		'${member.user_email}',
		'${member.user_phone}',
		'${member.user_created_at}',
		'${member.user_auth}'
	)">
											<input type="button" value="정지" class="btn-stop"></td>
									</tr>
								</c:forEach>

								<c:if test="${empty list}">
									<tr>
										<td colspan="6">등록된 회원이 없습니다.</td>
									</tr>
								</c:if>
							</tbody>
						</table>
					</div>

					<div class="page-btn-box">
						<a href="#" class="page-btn">&lt;</a> <a href="#"
							class="page-btn current">1</a> <a href="#" class="page-btn">2</a>
						<a href="#" class="page-btn">3</a> <a href="#" class="page-btn">&gt;</a>
					</div>

				</section>

			</div>
			<div id="memberModal" class="modal-bg">
	<div class="member-modal">
		<button type="button" class="modal-close" onclick="closeMemberModal()">×</button>

		<h3>👤 회원 상세 정보</h3>

		<div class="modal-info-grid">
			<div>
				<span>아이디</span>
				<strong id="modalUserId"></strong>
			</div>

			<div>
				<span>이름</span>
				<strong id="modalUserName"></strong>
			</div>

			<div>
				<span>이메일</span>
				<strong id="modalUserEmail"></strong>
			</div>

			<div>
				<span>전화번호</span>
				<strong id="modalUserPhone"></strong>
			</div>

			<div>
				<span>가입일</span>
				<strong id="modalUserDate"></strong>
			</div>

			<div>
				<span>유형</span>
				<strong id="modalUserAuth"></strong>
			</div>
		</div>

		<div class="modal-btn-box">
			<button type="button" class="btn-stop">정지</button>
			<button type="button" class="btn-active">활성화</button>
		</div>
	</div>
</div>
		</main>

		<jsp:include page="/WEB-INF/views/common/footer.jsp" />

	</div>

</body>
</html>