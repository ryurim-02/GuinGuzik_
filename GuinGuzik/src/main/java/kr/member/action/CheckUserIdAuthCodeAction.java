package kr.member.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.member.dao.MemberDAO;

public class CheckUserIdAuthCodeAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		request.setCharacterEncoding("UTF-8");
		response.setContentType("application/json; charset=UTF-8");

		String authCode = request.getParameter("authCode");

		HttpSession session = request.getSession();

		String sessionCode = (String)session.getAttribute("findUserIdAuthCode");
		String email = (String)session.getAttribute("findUserIdEmail");

		String result = "";
		String userId = "";

		if(sessionCode != null && sessionCode.equals(authCode)) {

			MemberDAO dao = MemberDAO.getInstance();
			userId = dao.findUserIdByEmail(email);

			if(userId != null) {
				result = "success";
			}else {
				result = "notFound";
			}

		}else {
			result = "invalidCode";
		}

		String json = "{\"result\":\"" + result + "\", \"userId\":\"" + userId + "\"}";

		response.getWriter().write(json);

		return null;
	}
}