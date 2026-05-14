package kr.member.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.member.dao.MemberDAO;

public class ResetUserPwAjaxAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		request.setCharacterEncoding("UTF-8");
		response.setContentType("application/json; charset=UTF-8");

		String newPassword = request.getParameter("newPassword");

		HttpSession session = request.getSession();

		String id = (String)session.getAttribute("findUserPwId");
		String verified = (String)session.getAttribute("findUserPwVerified");

		String result = "";

		if(!"Y".equals(verified)) {
			result = "notVerified";
		}else if(newPassword == null || newPassword.trim().equals("")) {
			result = "emptyPassword";
		}else {
			MemberDAO dao = MemberDAO.getInstance();
			dao.updateUserPassword(id, newPassword.trim());

			session.removeAttribute("findUserPwId");
			session.removeAttribute("findUserPwEmail");
			session.removeAttribute("findUserPwAuthCode");
			session.removeAttribute("findUserPwVerified");

			result = "success";
		}

		response.getWriter().write("{\"result\":\"" + result + "\"}");

		return null;
	}
}