package kr.admin.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import kr.company.action.CompanyDAO;
import kr.controller.Action;

public class AdminCompanyStatusAction implements Action{

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		long company_num = Long.parseLong(request.getParameter("company_num"));
		String status_type = request.getParameter("status_type");

		CompanyDAO dao = CompanyDAO.companyInstance();

		if ("stop30".equals(status_type)) {
			dao.stopCompany30Days(company_num);
		} else if ("stopPermanent".equals(status_type)) {
			dao.stopCompanyPermanent(company_num);
		} else if ("releaseStop".equals(status_type)) {
			dao.releaseCompanyStop(company_num);
		} else if ("withdraw".equals(status_type)) {
			dao.withdrawCompany(company_num);
		}

		return "redirect:/admin/adminCompanyManage.do?approval_status=승인&company_status=전체";
	}
}