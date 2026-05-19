<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>

<%
request.setAttribute("activeMenu", "company");
%>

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
							class="${approval_status == '대기' ? 'active' : ''}">가입 신청</a>

						<a href="adminCompanyManage.do?approval_status=승인&company_status=전체"
							class="${approval_status == '승인' ? 'active' : ''}">승인된 기업</a>

						<a href="adminCompanyManage.do?approval_status=반려"
							class="${approval_status == '반려' ? 'active' : ''}">반려된 기업</a>
					</div>

					<c:if test="${approval_status == '승인'}">
						<div class="company-status-filter">
							<a href="adminCompanyManage.do?approval_status=승인&company_status=전체"
								class="${company_status == '전체' ? 'active' : ''}">전체</a>

							<a href="adminCompanyManage.do?approval_status=승인&company_status=활성"
								class="${company_status == '활성' ? 'active' : ''}">활성</a>

							<a href="adminCompanyManage.do?approval_status=승인&company_status=정지"
								class="${company_status == '정지' ? 'active' : ''}">정지</a>

							<a href="adminCompanyManage.do?approval_status=승인&company_status=탈퇴"
								class="${company_status == '탈퇴' ? 'active' : ''}">탈퇴</a>
						</div>
					</c:if>

					<form action="adminCompanyManage.do" method="get"
						class="company-search-form">

						<input type="hidden" name="approval_status"
							value="${approval_status}">
						<input type="hidden" name="company_status"
							value="${company_status}">

						<select name="keyfield">
							<option value="company_name"
								${keyfield == 'company_name' ? 'selected' : ''}>회사명</option>
							<option value="rep_name"
								${keyfield == 'rep_name' ? 'selected' : ''}>담당자명</option>
							<option value="biz_reg_no"
								${keyfield == 'biz_reg_no' ? 'selected' : ''}>사업자등록번호</option>
							<option value="ceo_name"
								${keyfield == 'ceo_name' ? 'selected' : ''}>대표자명</option>
						</select>

						<input type="search" name="keyword" value="${keyword}"
							placeholder="검색어 입력">

						<button type="submit">검색</button>
					</form>

					<div class="company-table-box">
						<table class="company-table">
							<tr>
								<th>회사명</th>
								<th>담당자</th>
								<th>대표자</th>
								<th>사업자번호</th>
								<th>가입일</th>
								<th>상태</th>
								<th>관리</th>
							</tr>

							<c:if test="${count == 0}">
								<tr>
									<td colspan="7">표시할 기업이 없습니다.</td>
								</tr>
							</c:if>

							<c:forEach var="company" items="${list}">
								<tr>
									<td>${company.company_name}</td>
									<td>${company.rep_name}</td>
									<td>${company.ceo_name}</td>
									<td>${company.biz_reg_no}</td>
									<td>${company.company_created_at}</td>

									<td>
										<c:choose>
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
										</c:choose>
									</td>

									<td>
										<c:if test="${approval_status == '대기'}">
											<input type="button" value="승인" class="approve-btn"
												onclick="location.href='adminCompanyApproval.do?company_num=${company.user_num}&approval_status=승인'">

											<input type="button" value="반려" class="reject-btn"
												onclick="location.href='adminCompanyApproval.do?company_num=${company.user_num}&approval_status=반려'">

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
												data-updated-at="${company.company_updated_at}">
										</c:if>

										<c:if test="${approval_status == '승인'}">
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
												data-updated-at="${company.company_updated_at}">

											<c:if test="${company.company_status == '활성'}">
												<input type="button" value="정지" class="stop-btn"
													onclick="openStopModal(${company.user_num})">

												<input type="button" value="탈퇴" class="withdraw-btn"
													onclick="withdrawCompany(${company.user_num})">
											</c:if>

											<c:if test="${company.company_status == '정지'}">
												<input type="button" value="정지해제" class="approve-btn"
													onclick="location.href='adminCompanyStatus.do?company_num=${company.user_num}&status_type=releaseStop'">

												<input type="button" value="탈퇴" class="withdraw-btn"
													onclick="withdrawCompany(${company.user_num})">
											</c:if>
										</c:if>

										<c:if test="${approval_status == '반려'}">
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
												data-updated-at="${company.company_updated_at}">

											<input type="button" value="탈퇴" class="withdraw-btn"
												onclick="withdrawCompany(${company.user_num})">
										</c:if>
									</td>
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
					onclick="closeCompanyModal()">
					&times;
				</button>

				<h3>기업 상세 정보</h3>

				<div class="company-detail-grid">
					<div><strong>기업번호</strong><span id="modalCompanyNum"></span></div>
					<div><strong>기업 아이디</strong><span id="modalCompanyId"></span></div>
					<div><strong>회사명</strong><span id="modalCompanyName"></span></div>
					<div><strong>사업자등록번호</strong><span id="modalBizRegNo"></span></div>
					<div><strong>대표자명</strong><span id="modalCeoName"></span></div>
					<div><strong>담당자명</strong><span id="modalRepName"></span></div>
					<div><strong>직원 수</strong><span id="modalEmpCount"></span></div>
					<div><strong>설립일</strong><span id="modalFoundedDate"></span></div>
					<div><strong>순이익</strong><span id="modalNetProfit"></span></div>
					<div><strong>매출액</strong><span id="modalSalesProfit"></span></div>
					<div><strong>우편번호</strong><span id="modalZipcode"></span></div>
					<div><strong>주소1</strong><span id="modalAddr1"></span></div>
					<div><strong>주소2</strong><span id="modalAddr2"></span></div>
					<div><strong>직무 번호</strong><span id="modalJobNum"></span></div>
					<div><strong>지역 번호</strong><span id="modalRegionNum"></span></div>
					<div><strong>승인 상태</strong><span id="modalApprovalStatus"></span></div>
					<div><strong>기업 상태</strong><span id="modalCompanyStatus"></span></div>
					<div><strong>승인 이력</strong><span id="modalApprovedOnce"></span></div>
					<div><strong>가입일</strong><span id="modalCreatedAt"></span></div>
					<div><strong>수정일</strong><span id="modalUpdatedAt"></span></div>
				</div>

				<div class="company-desc-box">
					<strong>기업 소개</strong>
					<p id="modalCompanyDesc"></p>
				</div>

			</div>
		</div>

		<div id="stopModal" class="company-modal">
			<div class="stop-modal-content">

				<button type="button" class="company-modal-close"
					onclick="closeStopModal()">
					&times;
				</button>

				<h3>기업 정지 처리</h3>
				<p>정지 유형을 선택해주세요.</p>

				<div class="stop-btn-box">
					<input type="button" value="30일 정지" class="stop-btn"
						onclick="goStopCompany('stop30')">

					<input type="button" value="영구정지" class="reject-btn"
						onclick="goStopCompany('stopPermanent')">
				</div>

			</div>
		</div>

		<jsp:include page="/WEB-INF/views/common/footer.jsp" />

	</div>

<script type="text/javascript">
let selectedCompanyNum = null;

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

	document.getElementById('companyModal').style.display = 'block';
}

function closeCompanyModal() {
	document.getElementById('companyModal').style.display = 'none';
}

function openStopModal(companyNum) {
	selectedCompanyNum = companyNum;
	document.getElementById('stopModal').style.display = 'block';
}

function closeStopModal() {
	document.getElementById('stopModal').style.display = 'none';
	selectedCompanyNum = null;
}

function goStopCompany(statusType) {
	if (selectedCompanyNum == null) {
		alert('기업 정보가 올바르지 않습니다.');
		return;
	}

	location.href = 'adminCompanyStatus.do?company_num='
		+ selectedCompanyNum
		+ '&status_type='
		+ statusType;
}

function withdrawCompany(companyNum) {
	if (confirm('탈퇴 처리하시겠습니까?')) {
		location.href = 'adminCompanyStatus.do?company_num='
			+ companyNum
			+ '&status_type=withdraw';
	}
}

window.onclick = function(event) {
	const companyModal = document.getElementById('companyModal');
	const stopModal = document.getElementById('stopModal');

	if (event.target == companyModal) {
		closeCompanyModal();
	}

	if (event.target == stopModal) {
		closeStopModal();
	}
};
</script>

</body>
</html>