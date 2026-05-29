<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<%
request.setAttribute("activeMenu", "company");
%>
<c:set var="activeMenu" value="company" />

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>기업 관리</title>

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/style.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/header.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/footer.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/adminsidebar.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/adminCompany.css">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

</head>

<body>
	<div class="page-wrapper">

		<jsp:include page="/WEB-INF/views/common/header.jsp" />

		<main class="admin-main-page">
			<div class="admin-layout">

				<jsp:include page="/WEB-INF/views/admin/adminSidebar.jsp" />

				<div class="company-main">

					<h2>
						<i class="bi bi-building-fill"></i>기업 관리
					</h2>

					<div class="company-tab">
						<a href="adminCompanyManage.do?approval_status=대기"
							class="${approval_status == '대기' ? 'active' : ''}">가입 신청</a> <a
							href="adminCompanyManage.do?approval_status=승인&company_status=전체"
							class="${approval_status == '승인' ? 'active' : ''}">승인된 기업</a> <a
							href="adminCompanyManage.do?approval_status=반려"
							class="${approval_status == '반려' ? 'active' : ''}">반려된 기업</a>
					</div>

					<c:if test="${approval_status == '승인'}">
						<div class="company-status-filter">
							<a
								href="adminCompanyManage.do?approval_status=승인&company_status=전체"
								class="${company_status == '전체' ? 'active' : ''}">전체</a> <a
								href="adminCompanyManage.do?approval_status=승인&company_status=활성"
								class="${company_status == '활성' ? 'active' : ''}">활성</a> <a
								href="adminCompanyManage.do?approval_status=승인&company_status=정지"
								class="${company_status == '정지' ? 'active' : ''}">정지</a> <a
								href="adminCompanyManage.do?approval_status=승인&company_status=탈퇴"
								class="${company_status == '탈퇴' ? 'active' : ''}">탈퇴</a>
						</div>
					</c:if>

					<form action="adminCompanyManage.do" method="get"
						class="company-search-form">

						<input type="hidden" name="approval_status"
							value="${approval_status}"> <input type="hidden"
							name="company_status" value="${company_status}"> <select
							name="keyfield">
							<option value="company_name"
								${keyfield == 'company_name' ? 'selected' : ''}>회사명</option>
							<option value="rep_name"
								${keyfield == 'rep_name' ? 'selected' : ''}>담당자명</option>
							<option value="biz_reg_no"
								${keyfield == 'biz_reg_no' ? 'selected' : ''}>사업자등록번호</option>
							<option value="ceo_name"
								${keyfield == 'ceo_name' ? 'selected' : ''}>대표자명</option>
						</select> <input type="search" name="keyword" value="${keyword}"
							placeholder="검색어 입력">

						<button type="submit">검색</button>
					</form>

					<div class="company-table-box">
						<table class="company-table ${approval_status == '승인' and company_status ne '탈퇴' ? 'company-fixed-table' : ''}">
							<tr>
								<th>회사명</th>
								<th>담당자</th>
								<th>대표자</th>
								<th>사업자번호</th>

								<c:if test="${approval_status == '대기'}">
									<th>신청 유형</th>
								</c:if>

								<th>가입일</th>
								<th>상태</th>
								<th>관리</th>
							</tr>

							<c:if test="${count == 0}">
								<tr>
									<c:choose>
										<c:when test="${approval_status == '대기'}">
											<td colspan="8">표시할 기업이 없습니다.</td>
										</c:when>
										<c:otherwise>
											<td colspan="7">표시할 기업이 없습니다.</td>
										</c:otherwise>
									</c:choose>
								</tr>
							</c:if>

							<c:forEach var="company" items="${list}">
								<tr>
									<td>${company.company_name}</td>
									<td>${company.rep_name}</td>
									<td>${company.ceo_name}</td>
									<td>${company.biz_reg_no}</td>

									<c:if test="${approval_status == '대기'}">
										<td>${company.request_type}</td>
									</c:if>

									<td>${company.company_created_at}</td>

									<td><c:choose>
											<c:when test="${company.approval_status == '대기'}">
												<span class="status pending">대기</span>
											</c:when>

											<c:when test="${company.approval_status == '반려'}">
												<span class="status rejected">반려</span>
											</c:when>

											<c:when test="${company.approval_status == '승인'}">
												<c:choose>
													<c:when test="${company.company_status == '활성'}">
														<span class="status approved">활성</span>
													</c:when>
													<c:when test="${company.company_status == '정지'}">
														<span class="status stopped">정지</span>
													</c:when>
													<c:when test="${company.company_status == '탈퇴'}">
														<span class="status withdrawn">탈퇴</span>
													</c:when>
													<c:otherwise>
														<span class="status approved">${company.company_status}</span>
													</c:otherwise>
												</c:choose>
											</c:when>
										</c:choose></td>

									<td><c:if test="${approval_status == '대기'}">
											<input type="button" value="상세" class="detail-btn"
												onclick="openCompanyModal(this)"
												data-company-num="${company.user_num}"
												data-company-id="${fn:escapeXml(company.company_id)}"
												data-company-name="${fn:escapeXml(company.company_name)}"
												data-biz-reg-no="${fn:escapeXml(company.biz_reg_no)}"
												data-ceo-name="${fn:escapeXml(company.ceo_name)}"
												data-rep-name="${fn:escapeXml(company.rep_name)}"
												data-emp-count="${company.emp_count}"
												data-founded-date="${company.founded_Date}"
												data-net-profit="${company.net_profit}"
												data-sales-profit="${company.sales_profit}"
												data-zipcode="${fn:escapeXml(company.company_zipcode)}"
												data-addr1="${fn:escapeXml(company.company_addr1)}"
												data-addr2="${fn:escapeXml(company.company_addr2)}"
												data-job-num="${company.job_num}"
												data-region-num="${company.region_num}"
												data-company-desc="${fn:escapeXml(company.company_desc)}"
												data-approval-status="${fn:escapeXml(company.approval_status)}"
												data-company-status="${fn:escapeXml(company.company_status)}"
												data-approved-once="${fn:escapeXml(company.approved_once)}"
												data-created-at="${company.company_created_at}"
												data-request-type="${fn:escapeXml(company.request_type)}"
												data-update-company-name="${fn:escapeXml(company.update_company_name)}"
												data-update-biz-reg-no="${fn:escapeXml(company.update_biz_reg_no)}"
												data-update-ceo-name="${fn:escapeXml(company.update_ceo_name)}"
												data-update-rep-name="${fn:escapeXml(company.update_rep_name)}"
												data-update-emp-count="${company.update_emp_count}"
												data-update-founded-date="${company.update_founded_date}"
												data-update-net-profit="${company.update_net_profit}"
												data-update-sales-profit="${company.update_sales_profit}"
												data-update-zipcode="${fn:escapeXml(company.update_company_zipcode)}"
												data-update-addr1="${fn:escapeXml(company.update_company_addr1)}"
												data-update-addr2="${fn:escapeXml(company.update_company_addr2)}"
												data-update-job-num="${company.update_job_num}"
												data-update-region-num="${company.update_region_num}"
												data-update-company-desc="${fn:escapeXml(company.update_company_desc)}"
												data-updated-at="${company.company_updated_at}">

											<input type="button" value="승인" class="approve-btn"
												onclick="moveApproval(${company.user_num}, '승인')">

											<input type="button" value="반려" class="reject-btn"
												onclick="moveApproval(${company.user_num}, '반려')">
										</c:if> <c:if test="${approval_status == '승인'}">
											<input type="button" value="상세" class="detail-btn"
												onclick="openCompanyModal(this)"
												data-company-num="${company.user_num}"
												data-company-id="${fn:escapeXml(company.company_id)}"
												data-company-name="${fn:escapeXml(company.company_name)}"
												data-biz-reg-no="${fn:escapeXml(company.biz_reg_no)}"
												data-ceo-name="${fn:escapeXml(company.ceo_name)}"
												data-rep-name="${fn:escapeXml(company.rep_name)}"
												data-emp-count="${company.emp_count}"
												data-founded-date="${company.founded_Date}"
												data-net-profit="${company.net_profit}"
												data-sales-profit="${company.sales_profit}"
												data-zipcode="${fn:escapeXml(company.company_zipcode)}"
												data-addr1="${fn:escapeXml(company.company_addr1)}"
												data-addr2="${fn:escapeXml(company.company_addr2)}"
												data-job-num="${company.job_num}"
												data-region-num="${company.region_num}"
												data-company-desc="${fn:escapeXml(company.company_desc)}"
												data-approval-status="${fn:escapeXml(company.approval_status)}"
												data-company-status="${fn:escapeXml(company.company_status)}"
												data-approved-once="${fn:escapeXml(company.approved_once)}"
												data-created-at="${company.company_created_at}"
												data-request-type="${fn:escapeXml(company.request_type)}"
												data-update-company-name="${fn:escapeXml(company.update_company_name)}"
												data-update-biz-reg-no="${fn:escapeXml(company.update_biz_reg_no)}"
												data-update-ceo-name="${fn:escapeXml(company.update_ceo_name)}"
												data-update-rep-name="${fn:escapeXml(company.update_rep_name)}"
												data-update-emp-count="${company.update_emp_count}"
												data-update-founded-date="${company.update_founded_date}"
												data-update-net-profit="${company.update_net_profit}"
												data-update-sales-profit="${company.update_sales_profit}"
												data-update-zipcode="${fn:escapeXml(company.update_company_zipcode)}"
												data-update-addr1="${fn:escapeXml(company.update_company_addr1)}"
												data-update-addr2="${fn:escapeXml(company.update_company_addr2)}"
												data-update-job-num="${company.update_job_num}"
												data-update-region-num="${company.update_region_num}"
												data-update-company-desc="${fn:escapeXml(company.update_company_desc)}"
												data-updated-at="${company.company_updated_at}">

											<c:if test="${company.company_status == '활성'}">
												<div class="stop-dropdown">
													<input type="button" value="정지" class="stop-btn"
														onclick="toggleStopMenu(event, ${company.user_num})">

													<div class="stop-menu">
														<button type="button"
															onclick="goStopCompany(${company.user_num}, 'stop30')">
															30일 정지</button>

														<button type="button" class="danger"
															onclick="goStopCompany(${company.user_num}, 'stopPermanent')">
															영구 정지</button>
													</div>
												</div>

												<input type="button" value="탈퇴" class="withdraw-btn"
													onclick="withdrawCompany(${company.user_num})">
											</c:if>

											<c:if test="${company.company_status == '정지'}">
												<input type="button" value="정지해제" class="approve-btn"
													onclick="moveReleaseStop(${company.user_num})">

												<input type="button" value="탈퇴" class="withdraw-btn"
													onclick="withdrawCompany(${company.user_num})">
											</c:if>
										</c:if> <c:if test="${approval_status == '반려'}">
											<input type="button" value="상세" class="detail-btn"
												onclick="openCompanyModal(this)"
												data-company-num="${company.user_num}"
												data-company-id="${fn:escapeXml(company.company_id)}"
												data-company-name="${fn:escapeXml(company.company_name)}"
												data-biz-reg-no="${fn:escapeXml(company.biz_reg_no)}"
												data-ceo-name="${fn:escapeXml(company.ceo_name)}"
												data-rep-name="${fn:escapeXml(company.rep_name)}"
												data-emp-count="${company.emp_count}"
												data-founded-date="${company.founded_Date}"
												data-net-profit="${company.net_profit}"
												data-sales-profit="${company.sales_profit}"
												data-zipcode="${fn:escapeXml(company.company_zipcode)}"
												data-addr1="${fn:escapeXml(company.company_addr1)}"
												data-addr2="${fn:escapeXml(company.company_addr2)}"
												data-job-num="${company.job_num}"
												data-region-num="${company.region_num}"
												data-company-desc="${fn:escapeXml(company.company_desc)}"
												data-approval-status="${fn:escapeXml(company.approval_status)}"
												data-company-status="${fn:escapeXml(company.company_status)}"
												data-approved-once="${fn:escapeXml(company.approved_once)}"
												data-created-at="${company.company_created_at}"
												data-request-type="${fn:escapeXml(company.request_type)}"
												data-update-company-name="${fn:escapeXml(company.update_company_name)}"
												data-update-biz-reg-no="${fn:escapeXml(company.update_biz_reg_no)}"
												data-update-ceo-name="${fn:escapeXml(company.update_ceo_name)}"
												data-update-rep-name="${fn:escapeXml(company.update_rep_name)}"
												data-update-emp-count="${company.update_emp_count}"
												data-update-founded-date="${company.update_founded_date}"
												data-update-net-profit="${company.update_net_profit}"
												data-update-sales-profit="${company.update_sales_profit}"
												data-update-zipcode="${fn:escapeXml(company.update_company_zipcode)}"
												data-update-addr1="${fn:escapeXml(company.update_company_addr1)}"
												data-update-addr2="${fn:escapeXml(company.update_company_addr2)}"
												data-update-job-num="${company.update_job_num}"
												data-update-region-num="${company.update_region_num}"
												data-update-company-desc="${fn:escapeXml(company.update_company_desc)}"
												data-updated-at="${company.company_updated_at}">

											<input type="button" value="탈퇴" class="withdraw-btn"
												onclick="withdrawCompany(${company.user_num})">
										</c:if></td>
								</tr>
							</c:forEach>
						</table>
					</div>

					<div class="page-btn-box">

						<c:choose>
							<c:when test="${pageNum > 1}">
								<a class="page-btn"
									href="${pageContext.request.contextPath}/admin/adminCompanyManage.do?pageNum=${pageNum - 1}&approval_status=${approval_status}&company_status=${company_status}&keyfield=${keyfield}&keyword=${keyword}">
									&lt; </a>
							</c:when>
							<c:otherwise>
								<a class="page-btn" href="#" onclick="return false;">&lt;</a>
							</c:otherwise>
						</c:choose>

						<c:forEach var="i" begin="1" end="${totalPage}">
							<a class="page-btn ${i == pageNum ? 'current' : ''}"
								href="${pageContext.request.contextPath}/admin/adminCompanyManage.do?pageNum=${i}&approval_status=${approval_status}&company_status=${company_status}&keyfield=${keyfield}&keyword=${keyword}">
								${i} </a>
						</c:forEach>

						<c:choose>
							<c:when test="${pageNum < totalPage}">
								<a class="page-btn"
									href="${pageContext.request.contextPath}/admin/adminCompanyManage.do?pageNum=${pageNum + 1}&approval_status=${approval_status}&company_status=${company_status}&keyfield=${keyfield}&keyword=${keyword}">
									&gt; </a>
							</c:when>
							<c:otherwise>
								<a class="page-btn" href="#" onclick="return false;">&gt;</a>
							</c:otherwise>
						</c:choose>

					</div>

				</div>
			</div>
		</main>

		<div id="companyModal" class="company-modal">
			<div class="company-modal-content">

				<button type="button" class="company-modal-close"
					onclick="closeCompanyModal()">&times;</button>

				<h3>기업 상세 정보</h3>

				<div class="company-detail-grid">
					<div>
						<strong>기업번호</strong><span id="modalCompanyNum"></span>
					</div>
					<div>
						<strong>기업 아이디</strong><span id="modalCompanyId"></span>
					</div>
					<div>
						<strong>회사명</strong><span id="modalCompanyName"></span>
					</div>
					<div>
						<strong>사업자등록번호</strong><span id="modalBizRegNo"></span>
					</div>
					<div>
						<strong>대표자명</strong><span id="modalCeoName"></span>
					</div>
					<div>
						<strong>담당자명</strong><span id="modalRepName"></span>
					</div>
					<div>
						<strong>직원 수</strong><span id="modalEmpCount"></span>
					</div>
					<div>
						<strong>설립일</strong><span id="modalFoundedDate"></span>
					</div>
					<div>
						<strong>순이익</strong><span id="modalNetProfit"></span>
					</div>
					<div>
						<strong>매출액</strong><span id="modalSalesProfit"></span>
					</div>
					<div>
						<strong>우편번호</strong><span id="modalZipcode"></span>
					</div>
					<div>
						<strong>주소1</strong><span id="modalAddr1"></span>
					</div>
					<div>
						<strong>주소2</strong><span id="modalAddr2"></span>
					</div>
					<div>
						<strong>직무 번호</strong><span id="modalJobNum"></span>
					</div>
					<div>
						<strong>지역 번호</strong><span id="modalRegionNum"></span>
					</div>
					<div>
						<strong>승인 상태</strong><span id="modalApprovalStatus"></span>
					</div>
					<div>
						<strong>기업 상태</strong><span id="modalCompanyStatus"></span>
					</div>
					<div>
						<strong>승인 이력</strong><span id="modalApprovedOnce"></span>
					</div>
					<div>
						<strong>가입일</strong><span id="modalCreatedAt"></span>
					</div>
					<div>
						<strong>수정일</strong><span id="modalUpdatedAt"></span>
					</div>
				</div>

				<div class="company-desc-box">
					<strong>기업 소개</strong>
					<p id="modalCompanyDesc"></p>
				</div>

				<div class="company-modal-actions" id="modalActionArea"></div>

				<div id="updateRequestBox" class="company-desc-box"
					style="display: none;">
					<strong>수정 요청 정보</strong>

					<div class="company-detail-grid">
						<div>
							<strong>수정 회사명</strong><span id="modalUpdateCompanyName"></span>
						</div>
						<div>
							<strong>수정 사업자등록번호</strong><span id="modalUpdateBizRegNo"></span>
						</div>
						<div>
							<strong>수정 대표자명</strong><span id="modalUpdateCeoName"></span>
						</div>
						<div>
							<strong>수정 담당자명</strong><span id="modalUpdateRepName"></span>
						</div>
						<div>
							<strong>수정 직원 수</strong><span id="modalUpdateEmpCount"></span>
						</div>
						<div>
							<strong>수정 설립일</strong><span id="modalUpdateFoundedDate"></span>
						</div>
						<div>
							<strong>수정 순이익</strong><span id="modalUpdateNetProfit"></span>
						</div>
						<div>
							<strong>수정 매출액</strong><span id="modalUpdateSalesProfit"></span>
						</div>
						<div>
							<strong>수정 우편번호</strong><span id="modalUpdateZipcode"></span>
						</div>
						<div>
							<strong>수정 주소1</strong><span id="modalUpdateAddr1"></span>
						</div>
						<div>
							<strong>수정 주소2</strong><span id="modalUpdateAddr2"></span>
						</div>
						<div>
							<strong>수정 직무 번호</strong><span id="modalUpdateJobNum"></span>
						</div>
						<div>
							<strong>수정 지역 번호</strong><span id="modalUpdateRegionNum"></span>
						</div>
					</div>

					<div class="company-desc-box">
						<strong>수정 기업 소개</strong>
						<p id="modalUpdateCompanyDesc"></p>
					</div>
				</div>

			</div>
		</div>


		<jsp:include page="/WEB-INF/views/common/footer.jsp" />

	</div>

	<script type="text/javascript">


function setText(id, value) {
	document.getElementById(id).textContent = value || '-';
}

function openCompanyModal(btn) {
	setText('modalCompanyNum', btn.dataset.companyNum);
	setText('modalCompanyId', btn.dataset.companyId);
	setText('modalCompanyName', btn.dataset.companyName);
	setText('modalBizRegNo', btn.dataset.bizRegNo);
	setText('modalCeoName', btn.dataset.ceoName);
	setText('modalRepName', btn.dataset.repName);
	setText('modalEmpCount', btn.dataset.empCount);
	setText('modalFoundedDate', btn.dataset.foundedDate);
	setText('modalNetProfit', btn.dataset.netProfit);
	setText('modalSalesProfit', btn.dataset.salesProfit);
	setText('modalZipcode', btn.dataset.zipcode);
	setText('modalAddr1', btn.dataset.addr1);
	setText('modalAddr2', btn.dataset.addr2);
	setText('modalJobNum', btn.dataset.jobNum);
	setText('modalRegionNum', btn.dataset.regionNum);
	setText('modalApprovalStatus', btn.dataset.approvalStatus);
	setText('modalCompanyStatus', btn.dataset.companyStatus);
	setText('modalApprovedOnce', btn.dataset.approvedOnce);
	setText('modalCreatedAt', btn.dataset.createdAt);
	setText('modalUpdatedAt', btn.dataset.updatedAt);
	setText('modalCompanyDesc', btn.dataset.companyDesc);

	const updateRequestBox = document.getElementById('updateRequestBox');

	if (btn.dataset.requestType === '정보 수정') {
		updateRequestBox.style.display = 'block';

		setText('modalUpdateCompanyName', btn.dataset.updateCompanyName);
		setText('modalUpdateBizRegNo', btn.dataset.updateBizRegNo);
		setText('modalUpdateCeoName', btn.dataset.updateCeoName);
		setText('modalUpdateRepName', btn.dataset.updateRepName);
		setText('modalUpdateEmpCount', btn.dataset.updateEmpCount);
		setText('modalUpdateFoundedDate', btn.dataset.updateFoundedDate);
		setText('modalUpdateNetProfit', btn.dataset.updateNetProfit);
		setText('modalUpdateSalesProfit', btn.dataset.updateSalesProfit);
		setText('modalUpdateZipcode', btn.dataset.updateZipcode);
		setText('modalUpdateAddr1', btn.dataset.updateAddr1);
		setText('modalUpdateAddr2', btn.dataset.updateAddr2);
		setText('modalUpdateJobNum', btn.dataset.updateJobNum);
		setText('modalUpdateRegionNum', btn.dataset.updateRegionNum);
		setText('modalUpdateCompanyDesc', btn.dataset.updateCompanyDesc);
	} else {
		updateRequestBox.style.display = 'none';
	}

	makeModalButtons(
		btn.dataset.companyNum,
		btn.dataset.approvalStatus,
		btn.dataset.companyStatus
	);

	document.getElementById('companyModal').style.display = 'block';
}

function closeCompanyModal() {
	document.getElementById('companyModal').style.display = 'none';
}





function goStopCompany(companyNum, statusType) {
	const currentCompanyStatus = '${company_status}';

	location.href = 'adminCompanyStatus.do?company_num='
		+ companyNum
		+ '&status_type='
		+ statusType
		+ '&company_status='
		+ encodeURIComponent(currentCompanyStatus)
		+ '&pageNum=${pageNum}'
		+ '&keyfield=${keyfield}'
		+ '&keyword=${keyword}'
		+ '&scrollY='
		+ getCurrentScrollY();
}
function toggleStopMenu(event, companyNum) {
	event.stopPropagation();

	const dropdown = event.target.closest('.stop-dropdown');
	const allMenus = document.querySelectorAll('.stop-dropdown');

	allMenus.forEach(function(item) {
		if (item !== dropdown) {
			item.classList.remove('active');
		}
	});

	dropdown.classList.toggle('active');
}

function withdrawCompany(companyNum) {
	if (confirm('탈퇴 처리하시겠습니까?')) {
		const currentCompanyStatus = '${company_status}';

		location.href = 'adminCompanyStatus.do?company_num='
			+ companyNum
			+ '&status_type=withdraw'
			+ '&company_status='
			+ encodeURIComponent(currentCompanyStatus)
			+ '&pageNum=${pageNum}'
			+ '&keyfield=${keyfield}'
			+ '&keyword=${keyword}'
			+ '&scrollY='
			+ getCurrentScrollY();
	}
}

function makeModalButtons(companyNum, approvalStatus, companyStatus) {
	const actionArea = document.getElementById('modalActionArea');
	let html = '';

	if (approvalStatus === '대기') {
		html += '<input type="button" value="승인" class="approve-btn" '
			+ 'onclick="moveApproval(' + companyNum + ', \'승인\')">';

		html += '<input type="button" value="반려" class="reject-btn" '
			+ 'onclick="moveApproval(' + companyNum + ', \'반려\')">';
	}

	if (approvalStatus === '승인' && companyStatus === '활성') {
		html += '<div class="stop-dropdown modal-stop-dropdown">';
		html += '<input type="button" value="정지" class="stop-btn" '
			+ 'onclick="toggleStopMenu(event, ' + companyNum + ')">';
		html += '<div class="stop-menu">';
		html += '<button type="button" onclick="goStopCompany(' + companyNum + ', \'stop30\')">30일 정지</button>';
		html += '<button type="button" class="danger" onclick="goStopCompany(' + companyNum + ', \'stopPermanent\')">영구 정지</button>';
		html += '</div>';
		html += '</div>';

		html += '<input type="button" value="탈퇴" class="withdraw-btn" '
			+ 'onclick="withdrawCompany(' + companyNum + ')">';
	}

	if (approvalStatus === '승인' && companyStatus === '정지') {
		html += '<input type="button" value="정지해제" class="approve-btn" '
			+ 'onclick="moveReleaseStop(' + companyNum + ')">';

		html += '<input type="button" value="탈퇴" class="withdraw-btn" '
			+ 'onclick="withdrawCompany(' + companyNum + ')">';
	}

	if (approvalStatus === '반려') {
		html += '<input type="button" value="탈퇴" class="withdraw-btn" '
			+ 'onclick="withdrawCompany(' + companyNum + ')">';
	}

	actionArea.innerHTML = html;
}



function getCurrentScrollY() {
	return window.scrollY || window.pageYOffset || 0;
}

function moveApproval(companyNum, approvalStatus) {
	location.href = 'adminCompanyApproval.do?company_num='
		+ companyNum
		+ '&approval_status='
		+ encodeURIComponent(approvalStatus)
		+ '&pageNum=${pageNum}'
		+ '&keyfield=${keyfield}'
		+ '&keyword=${keyword}'
		+ '&scrollY='
		+ getCurrentScrollY();
}

function moveReleaseStop(companyNum) {
	location.href = 'adminCompanyStatus.do?company_num='
		+ companyNum
		+ '&status_type=releaseStop'
		+ '&company_status='
		+ encodeURIComponent('${company_status}')
		+ '&pageNum=${pageNum}'
		+ '&keyfield=${keyfield}'
		+ '&keyword=${keyword}'
		+ '&scrollY='
		+ getCurrentScrollY();
}

window.onclick = function(event) {
	const companyModal = document.getElementById('companyModal');

	if (event.target == companyModal) {
		closeCompanyModal();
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

</body>
</html>