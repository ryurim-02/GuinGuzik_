package kr.member.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.company.action.CompanyDAO;
import kr.controller.Action;

public class FindCompanyIdAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		request.setCharacterEncoding("UTF-8");
		response.setContentType("application/json; charset=UTF-8");

		String managerName = request.getParameter("managerName");
		String businessNum = request.getParameter("businessNum");

		String result = "";
		String companyId = "";

		if(managerName == null || managerName.trim().equals("")
				|| businessNum == null || businessNum.trim().equals("")) {

			result = "empty";

		}else {

			CompanyDAO dao = CompanyDAO.companyInstance();

			companyId = dao.findCompanyId(managerName.trim(), businessNum.trim());

			if(companyId != null) {
				result = "success";
			}else {
				result = "notFound";
			}
		}

		String json = "{\"result\":\"" + result + "\", \"companyId\":\"" + companyId + "\"}";

		response.getWriter().write(json);

		return null;
	}
}