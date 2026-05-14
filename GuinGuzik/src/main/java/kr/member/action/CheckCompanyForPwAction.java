package kr.member.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.company.action.CompanyDAO;
import kr.controller.Action;

public class CheckCompanyForPwAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		request.setCharacterEncoding("UTF-8");
		response.setContentType("application/json; charset=UTF-8");

		String companyId = request.getParameter("id");
		String managerName = request.getParameter("managerName");
		String businessNum = request.getParameter("businessNum");

		String result = "";

		if(companyId == null || companyId.trim().equals("")
				|| managerName == null || managerName.trim().equals("")
				|| businessNum == null || businessNum.trim().equals("")) {

			result = "empty";

		}else {

			CompanyDAO dao = CompanyDAO.companyInstance();

			boolean check = dao.checkCompanyForPw(
					companyId.trim(),
					managerName.trim(),
					businessNum.trim()
			);

			if(check) {
				HttpSession session = request.getSession();
				session.setAttribute("findCompanyPwId", companyId.trim());
				session.setAttribute("findCompanyPwVerified", "Y");

				result = "success";
			}else {
				result = "notFound";
			}
		}

		response.getWriter().write("{\"result\":\"" + result + "\"}");

		return null;
	}
}