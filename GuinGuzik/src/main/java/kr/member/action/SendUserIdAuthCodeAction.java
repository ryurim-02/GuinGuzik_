package kr.member.action;

import java.util.Random;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.util.MailUtil;

public class SendUserIdAuthCodeAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		request.setCharacterEncoding("UTF-8");
		response.setContentType("application/json; charset=UTF-8");

		String email = request.getParameter("email");
		String result = "";

		if(email == null || email.trim().equals("")) {

			result = "emptyEmail";

		}else {

			email = email.trim();

			try {

				String authCode =
						String.format("%06d", new Random().nextInt(1000000));

				MailUtil.sendAuthCode(email, authCode);

				HttpSession session = request.getSession();

				session.setAttribute("findUserIdEmail", email);
				session.setAttribute("findUserIdAuthCode", authCode);

				result = "success";

				System.out.println("[메일 인증] 성공 / code = " + authCode);

			}catch(Exception e) {

				e.printStackTrace();

				result = "mailFail";
			}
		}

		response.getWriter().write("{\"result\":\"" + result + "\"}");

		return null;
	}
}