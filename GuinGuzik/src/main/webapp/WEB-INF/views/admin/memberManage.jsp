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

<script>
	function openMemberModal(user_num, id, name, email, phone, date, auth) {
		document.getElementById('modalUserNum').value = user_num;
		document.getElementById('modalUserId').innerText = id;
		document.getElementById('modalUserName').innerText = name;
		document.getElementById('modalUserEmail').innerText = email;
		document.getElementById('modalUserPhone').innerText = phone || '-';
		document.getElementById('modalUserDate').innerText = date;
		document.getElementById('modalStopBox').style.display = 'none';

		let authText = '기타';
		if (auth == 2)
			authText = '구직자';
		else if (auth == 3)
			authText = '기업';
		else if (auth == 9)
			authText = '관리자';
		else if (auth == 0)
			authText = '탈퇴';

		document.getElementById('modalUserAuth').innerText = authText;
		document.getElementById('memberModal').style.display = 'flex';
	}

	function closeMemberModal() {
		document.getElementById('memberModal').style.display = 'none';
		document.getElementById('modalStopBox').style.display = 'none';
	}

	function openListStopBox(user_num) {
		let box = document.getElementById('listStopBox_' + user_num);

		if (box.style.display == 'none' || box.style.display == '') {
			box.style.display = 'inline-block';
		} else {
			box.style.display = 'none';
		}
	}

	function openModalStopBox() {
		document.getElementById('modalStopUserNum').value = document
				.getElementById('modalUserNum').value;

		document.getElementById('modalStopBox').style.display = 'block';
	}

	function deleteMember() {
		let user_num = document.getElementById('modalUserNum').value;

		if (confirm('탈퇴 처리하시겠습니까?')) {
			location.href = '${pageContext.request.contextPath}/admin/memberDelete.do?user_num='
					+ user_num;
		}
	}
</script>
</head>

<body>

	<div class="page-wrapper">

		<jsp:include page="/WEB-INF/views/common/header.jsp" />

		<main class="admin-member-page">
			<div class="admin-layout">

				<jsp:include page="/WEB-INF/views/admin/adminSidebar.jsp" />

				<section class="admin-member-content">
					<h2>
						<i class="bi bi-people-fill"></i> 회원 관리
					</h2>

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
												<c:when test="${member.user_auth == 0}">탈퇴</c:when>
												<c:otherwise>기타</c:otherwise>
											</c:choose></td>

										<td><c:choose>
												<c:when test="${member.user_auth == 0}">
													<span class="status stopped">탈퇴</span>
												</c:when>
												<c:when
													test="${member.stop_type == 1 || member.stop_type == 2}">
													<span class="status stopped">정지</span>
												</c:when>
												<c:otherwise>
													<span class="status active">활성</span>
												</c:otherwise>
											</c:choose></td>

										<td><input type="button" value="상세" class="btn-detail"
											onclick="openMemberModal(
												'${member.user_num}',
												'${member.user_id}',
												'${member.user_name}',
												'${member.user_email}',
												'${member.user_phone}',
												'${member.user_created_at}',
												'${member.user_auth}'
											)">

											<c:choose>
												<c:when test="${member.user_auth == 0}">
													<span>-</span>
												</c:when>

												<c:when
													test="${member.stop_type == 1 || member.stop_type == 2}">
													<input type="button" value="활성화" class="btn-active"
														onclick="location.href='${pageContext.request.contextPath}/admin/memberActive.do?user_num=${member.user_num}'">
												</c:when>

												<c:otherwise>
													<input type="button" value="정지" class="btn-stop"
														onclick="openListStopBox('${member.user_num}')">

													<form id="listStopBox_${member.user_num}"
														action="${pageContext.request.contextPath}/admin/memberStop.do"
														method="post" style="display: none; margin-top: 6px;">
														<input type="hidden" name="user_num"
															value="${member.user_num}"> <select
															name="stop_type">
															<option value="1">30일 정지</option>
															<option value="2">영구 정지</option>
														</select> <input type="submit" value="처리" class="btn-stop">
													</form>
												</c:otherwise>
											</c:choose></td>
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

						<c:choose>
							<c:when test="${pageNum > 1}">
								<a class="page-btn"
									href="${pageContext.request.contextPath}/admin/memberManage.do?pageNum=${pageNum - 1}&keyfield=${keyfield}&keyword=${keyword}">
									&lt; </a>
							</c:when>
							<c:otherwise>
								<a class="page-btn" href="#" onclick="return false;">&lt;</a>
							</c:otherwise>
						</c:choose>

						<c:forEach var="i" begin="1" end="${totalPage}">
							<a class="page-btn ${i == pageNum ? 'current' : ''}"
								href="${pageContext.request.contextPath}/admin/memberManage.do?pageNum=${i}&keyfield=${keyfield}&keyword=${keyword}">
								${i} </a>
						</c:forEach>

						<c:choose>
							<c:when test="${pageNum < totalPage}">
								<a class="page-btn"
									href="${pageContext.request.contextPath}/admin/memberManage.do?pageNum=${pageNum + 1}&keyfield=${keyfield}&keyword=${keyword}">
									&gt; </a>
							</c:when>
							<c:otherwise>
								<a class="page-btn" href="#" onclick="return false;">&gt;</a>
							</c:otherwise>
						</c:choose>

					</div>
				</section>
			</div>

			<div id="memberModal" class="modal-bg">
				<div class="member-modal">
					<button type="button" class="modal-close"
						onclick="closeMemberModal()">×</button>

					<h3>👤 회원 상세 정보</h3>

					<input type="hidden" id="modalUserNum">

					<div class="modal-info-grid">
						<div>
							<span>아이디</span> <strong id="modalUserId"></strong>
						</div>

						<div>
							<span>이름</span> <strong id="modalUserName"></strong>
						</div>

						<div>
							<span>이메일</span> <strong id="modalUserEmail"></strong>
						</div>

						<div>
							<span>전화번호</span> <strong id="modalUserPhone"></strong>
						</div>

						<div>
							<span>가입일</span> <strong id="modalUserDate"></strong>
						</div>

						<div>
							<span>유형</span> <strong id="modalUserAuth"></strong>
						</div>
					</div>

					<div class="modal-btn-box">
						<button type="button" class="btn-stop"
							onclick="openModalStopBox()">정지</button>

						<button type="button" class="btn-delete" onclick="deleteMember()">탈퇴</button>
					</div>
					<div id="modalStopBox" style="display: none; margin-top: 16px;">
						<form
							action="${pageContext.request.contextPath}/admin/memberStop.do"
							method="post">
							<input type="hidden" name="user_num" id="modalStopUserNum">

							<select name="stop_type">
								<option value="1">30일 정지</option>
								<option value="2">영구 정지</option>
							</select> <input type="submit" value="정지 처리" class="btn-stop">
						</form>
					</div>
				</div>
			</div>

		</main>

		<jsp:include page="/WEB-INF/views/common/footer.jsp" />

	</div>

</body>
</html>