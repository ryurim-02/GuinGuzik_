<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:set var="activeMenu" value="member" scope="request" />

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
	function getCurrentScrollY() {
		return window.scrollY || window.pageYOffset || 0;
	}

	function openMemberModal(user_num, id, name, email, phone, date, auth, stopType) {
		document.getElementById('modalUserNum').value = user_num;
		document.getElementById('modalUserId').innerText = id;
		document.getElementById('modalUserName').innerText = name;
		document.getElementById('modalUserEmail').innerText = email;
		document.getElementById('modalUserPhone').innerText = phone || '-';
		document.getElementById('modalUserDate').innerText = date;
		document.getElementById('modalUserStopType').value = stopType;

		let authText = '기타';
		if (auth == 2) {
			authText = '구직자';
		} else if (auth == 3) {
			authText = '기업';
		} else if (auth == 9) {
			authText = '관리자';
		} else if (auth == 0) {
			authText = '탈퇴';
		}

		document.getElementById('modalUserAuth').innerText = authText;

		makeModalButtons(user_num, auth, stopType);

		document.getElementById('memberModal').style.display = 'flex';
	}

	function closeMemberModal() {
		document.getElementById('memberModal').style.display = 'none';
	}

	function toggleStopMenu(event) {
		event.stopPropagation();

		const dropdown = event.target.closest('.stop-dropdown');
		const allDropdowns = document.querySelectorAll('.stop-dropdown');

		allDropdowns.forEach(function(item) {
			if (item !== dropdown) {
				item.classList.remove('active');
			}
		});

		dropdown.classList.toggle('active');
	}

	function moveStop(userNum, stopType) {
		location.href = '${pageContext.request.contextPath}/admin/memberStop.do?user_num='
			+ userNum
			+ '&stop_type='
			+ stopType
			+ '&pageNum=${pageNum}'
			+ '&keyfield=${keyfield}'
			+ '&keyword=${keyword}'
			+ '&user_status=${user_status}'
			+ '&scrollY='
			+ getCurrentScrollY();
	}

	function moveActive(userNum) {
		location.href = '${pageContext.request.contextPath}/admin/memberActive.do?user_num='
			+ userNum
			+ '&pageNum=${pageNum}'
			+ '&keyfield=${keyfield}'
			+ '&keyword=${keyword}'
			+ '&user_status=${user_status}'
			+ '&scrollY='
			+ getCurrentScrollY();
	}

	function deleteMember(userNum) {
		if (confirm('탈퇴 처리하시겠습니까?')) {
			location.href = '${pageContext.request.contextPath}/admin/memberDelete.do?user_num='
				+ userNum
				+ '&pageNum=${pageNum}'
				+ '&keyfield=${keyfield}'
				+ '&keyword=${keyword}'
				+ '&user_status=${user_status}'
				+ '&scrollY='
				+ getCurrentScrollY();
		}
	}

	function makeModalButtons(userNum, auth, stopType) {
		const actionArea = document.getElementById('modalActionArea');
		let html = '';

		if (auth == 0) {
			actionArea.innerHTML = '';
			return;
		}

		if (stopType == 1 || stopType == 2) {
			html += '<button type="button" class="btn-active" onclick="moveActive(' + userNum + ')">활성화</button>';
			html += '<button type="button" class="btn-delete" onclick="deleteMember(' + userNum + ')">탈퇴</button>';
		} else {
			html += '<div class="stop-dropdown modal-stop-dropdown">';
			html += '<button type="button" class="btn-stop" onclick="toggleStopMenu(event)">정지</button>';
			html += '<div class="stop-menu">';
			html += '<button type="button" onclick="moveStop(' + userNum + ', 1)">30일 정지</button>';
			html += '<button type="button" class="danger" onclick="moveStop(' + userNum + ', 2)">영구 정지</button>';
			html += '</div>';
			html += '</div>';

			html += '<button type="button" class="btn-delete" onclick="deleteMember(' + userNum + ')">탈퇴</button>';
		}

		actionArea.innerHTML = html;
	}

	window.onclick = function(event) {
		const modal = document.getElementById('memberModal');

		if (event.target == modal) {
			closeMemberModal();
		}

		document.querySelectorAll('.stop-dropdown').forEach(function(item) {
			item.classList.remove('active');
		});
	};

	window.addEventListener('load', function() {
		const params = new URLSearchParams(window.location.search);
		const scrollY = params.get('scrollY');

		if (scrollY != null && scrollY !== '') {
			window.scrollTo(0, parseInt(scrollY, 10));
		}
	});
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

					<div class="member-status-filter">
						<a
							href="${pageContext.request.contextPath}/admin/memberManage.do?user_status=전체"
							class="${user_status == '전체' ? 'active' : ''}">전체</a> <a
							href="${pageContext.request.contextPath}/admin/memberManage.do?user_status=활성"
							class="${user_status == '활성' ? 'active' : ''}">활성</a> <a
							href="${pageContext.request.contextPath}/admin/memberManage.do?user_status=정지"
							class="${user_status == '정지' ? 'active' : ''}">정지</a> <a
							href="${pageContext.request.contextPath}/admin/memberManage.do?user_status=탈퇴"
							class="${user_status == '탈퇴' ? 'active' : ''}">탈퇴</a>
					</div>

					<form
						action="${pageContext.request.contextPath}/admin/memberManage.do"
						method="get" class="member-search-box">

						<input type="hidden" name="user_status" value="${user_status}">

						<select name="keyfield">
							<option value="name" ${keyfield == 'name' ? 'selected' : ''}>이름</option>
							<option value="id" ${keyfield == 'id' ? 'selected' : ''}>아이디</option>
							<option value="email" ${keyfield == 'email' ? 'selected' : ''}>이메일</option>
						</select> <input type="search" name="keyword" value="${keyword}"
							placeholder="검색어 입력"> <input type="submit" value="검색">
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
													<span class="status deleted">탈퇴</span>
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
													'${member.user_auth}',
													'${member.stop_type}'
												)">

											<c:choose>
												<c:when test="${member.user_auth == 0}">
												</c:when>

												<c:when
													test="${member.stop_type == 1 || member.stop_type == 2}">
													<input type="button" value="활성화" class="btn-active"
														onclick="moveActive(${member.user_num})">

													<input type="button" value="탈퇴" class="btn-delete"
														onclick="deleteMember(${member.user_num})">
												</c:when>

												<c:otherwise>
													<div class="stop-dropdown">
														<input type="button" value="정지" class="btn-stop"
															onclick="toggleStopMenu(event)">

														<div class="stop-menu">
															<button type="button"
																onclick="moveStop(${member.user_num}, 1)">30일
																정지</button>

															<button type="button" class="danger"
																onclick="moveStop(${member.user_num}, 2)">영구 정지
															</button>
														</div>
													</div>

													<input type="button" value="탈퇴" class="btn-delete"
														onclick="deleteMember(${member.user_num})">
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
									href="${pageContext.request.contextPath}/admin/memberManage.do?pageNum=${pageNum - 1}&keyfield=${keyfield}&keyword=${keyword}&user_status=${user_status}">
									&lt; </a>
							</c:when>
							<c:otherwise>
								<a class="page-btn" href="#" onclick="return false;">&lt;</a>
							</c:otherwise>
						</c:choose>

						<c:forEach var="i" begin="1" end="${totalPage}">
							<a class="page-btn ${i == pageNum ? 'current' : ''}"
								href="${pageContext.request.contextPath}/admin/memberManage.do?pageNum=${i}&keyfield=${keyfield}&keyword=${keyword}&user_status=${user_status}">
								${i} </a>
						</c:forEach>

						<c:choose>
							<c:when test="${pageNum < totalPage}">
								<a class="page-btn"
									href="${pageContext.request.contextPath}/admin/memberManage.do?pageNum=${pageNum + 1}&keyfield=${keyfield}&keyword=${keyword}&user_status=${user_status}">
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

					<input type="hidden" id="modalUserNum"> <input
						type="hidden" id="modalUserStopType">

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

					<div class="modal-btn-box" id="modalActionArea"></div>
				</div>
			</div>

		</main>

		<jsp:include page="/WEB-INF/views/common/footer.jsp" />

	</div>

</body>
</html>