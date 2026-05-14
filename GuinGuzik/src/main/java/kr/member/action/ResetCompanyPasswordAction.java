package kr.member.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.company.action.CompanyDAO;
import kr.controller.Action;

public class ResetCompanyPasswordAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		request.setCharacterEncoding("UTF-8");
		response.setContentType("application/json; charset=UTF-8");

		String newPassword = request.getParameter("newPassword");

		HttpSession session = request.getSession();

		String companyId = (String)session.getAttribute("findCompanyPwId");
		String verified = (String)session.getAttribute("findCompanyPwVerified");

		String result = "";

		if(!"Y".equals(verified)) {
			result = "notVerified";
		}else if(newPassword == null || newPassword.trim().equals("")) {
			result = "emptyPassword";
		}else {
			CompanyDAO dao = CompanyDAO.companyInstance();
			dao.updateCompanyPassword(companyId, newPassword.trim());

			session.removeAttribute("findCompanyPwId");
			session.removeAttribute("findCompanyPwVerified");

			result = "success";
		}

		response.getWriter().write("{\"result\":\"" + result + "\"}");

		return null;
	}
}