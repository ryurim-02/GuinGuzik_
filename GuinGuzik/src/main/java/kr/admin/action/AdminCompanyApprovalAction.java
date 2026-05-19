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

		String reject_reason = request.getParameter("reject_reason");
		if(reject_reason == null) {
			reject_reason = "";
		}

		CompanyDAO dao = CompanyDAO.companyInstance();

		int updateCount = dao.getPendingCompanyUpdateCount(company_num);

		if("승인".equals(approval_status)) {
			if(updateCount > 0) {
				dao.approveCompanyUpdate(company_num);
			}else {
				dao.updateApprovalStatus(company_num, "승인");
			}
		}else if("반려".equals(approval_status)) {
			if(updateCount > 0) {
				dao.rejectCompanyUpdate(company_num, reject_reason);
			}else {
				dao.updateApprovalStatus(company_num, "반려");
			}
		}

		// approval_status 파라미터를 안 넘기면 AdminCompanyManageAction에서 기본값 '대기'로 처리됨
		return "redirect:/admin/adminCompanyManage.do";
	}
}