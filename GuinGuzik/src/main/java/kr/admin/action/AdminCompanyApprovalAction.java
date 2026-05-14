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

		CompanyDAO dao = CompanyDAO.companyInstance();
		dao.updateApprovalStatus(company_num, approval_status);

		return "redirect:/admin/adminCompanyManage.do?approval_status=대기";
	}
}