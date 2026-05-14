package kr.member.action;

import java.util.Random;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.member.dao.MemberDAO;
import kr.util.MailUtil;

public class SendUserPwAuthCodeAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		request.setCharacterEncoding("UTF-8");
		response.setContentType("application/json; charset=UTF-8");

		String id = request.getParameter("id");
		String email = request.getParameter("email");

		String result = "";

		if(id == null || id.trim().equals("") || email == null || email.trim().equals("")) {
			result = "empty";
		}else {
			id = id.trim();
			email = email.trim();

			MemberDAO dao = MemberDAO.getInstance();

			if(!dao.checkUserIdAndEmail(id, email)) {
				result = "notFound";
			}else {
				try {
					String authCode = String.format("%06d", new Random().nextInt(1000000));

					MailUtil.sendAuthCode(email, authCode);

					HttpSession session = request.getSession();
					session.setAttribute("findUserPwId", id);
					session.setAttribute("findUserPwEmail", email);
					session.setAttribute("findUserPwAuthCode", authCode);
					session.setAttribute("findUserPwVerified", "N");

					result = "success";

				}catch(Exception e) {
					e.printStackTrace();
					result = "mailFail";
				}
			}
		}

		response.getWriter().write("{\"result\":\"" + result + "\"}");

		return null;
	}
}