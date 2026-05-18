package kr.admin.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import kr.company.action.CompanyDAO;
import kr.controller.Action;

public class AdminCompanyApprovalAction implements Action{

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		long company_num = Long.parseLong(request.getParameter("company_num"));
		String approval_status = request.getParameter("approval_status");

		// 반려 사유가 있으면 받고, 없으면 빈 문자열
		String reject_reason = request.getParameter("reject_reason");
		if (reject_reason == null) {
			reject_reason = "";
		}

		CompanyDAO dao = CompanyDAO.companyInstance();

		// 이 기업에게 대기 중인 정보 수정 요청이 있는지 확인
		int updateCount = dao.getPendingCompanyUpdateCount(company_num);

		if ("승인".equals(approval_status)) {
			if (updateCount > 0) {
				// 기존 승인 기업의 정보 수정 승인
				dao.approveCompanyUpdate(company_num);
			} else {
				// 신규 기업 가입 승인
				dao.updateApprovalStatus(company_num, "승인");
			}
		} else if ("반려".equals(approval_status)) {
			if (updateCount > 0) {
				// 기존 승인 기업의 정보 수정 반려
				dao.rejectCompanyUpdate(company_num, reject_reason);
			} else {
				// 신규 기업 가입 반려
				dao.updateApprovalStatus(company_num, "반려");
			}
		}

		return "redirect:/admin/adminCompanyManage.do?approval_status=대기";
	}
}