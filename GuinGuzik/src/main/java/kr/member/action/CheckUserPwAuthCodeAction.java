package kr.member.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;

public class CheckUserPwAuthCodeAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		request.setCharacterEncoding("UTF-8");
		response.setContentType("application/json; charset=UTF-8");

		String authCode = request.getParameter("authCode");

		HttpSession session = request.getSession();

		String sessionCode = (String)session.getAttribute("findUserPwAuthCode");

		String result = "";

		if(sessionCode != null && sessionCode.equals(authCode)) {
			session.setAttribute("findUserPwVerified", "Y");
			result = "success";
		}else {
			result = "invalidCode";
		}

		response.getWriter().write("{\"result\":\"" + result + "\"}");

		return null;
	}
}