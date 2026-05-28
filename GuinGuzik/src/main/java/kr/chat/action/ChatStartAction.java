package kr.chat.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;

public class ChatStartAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		request.setCharacterEncoding("UTF-8");
		response.setContentType("application/json;charset=UTF-8");

		HttpSession session = request.getSession();

		Object userNumObj = session.getAttribute("user_num");
		Object userAuthObj = session.getAttribute("user_auth");

		Integer user_num = null;
		Integer user_auth = null;

		if(userNumObj != null) {
			user_num = Integer.parseInt(String.valueOf(userNumObj));
		}

		if(userAuthObj != null) {
			user_auth = Integer.parseInt(String.valueOf(userAuthObj));
		}

		if(user_num == null) {
			return "redirect:/member/loginForm.do";
		}

		if(user_auth == null || user_auth != 3) {
			response.getWriter().write("{\"result\":\"wrongAccess\"}");
			return null;
		}

		int target_user_num = Integer.parseInt(request.getParameter("user_num"));
		int post_num = Integer.parseInt(request.getParameter("post_num"));

		int company_num = user_num;

		ChatDAO dao = ChatDAO.getInstance();

		int beforeRoomNum = dao.checkChatRoom(target_user_num, company_num, post_num);

		int room_num = dao.getOrCreateChatRoom(target_user_num, company_num, post_num);

		if (beforeRoomNum == 0) {
		    String jobMessage = dao.getJobIntroMessage(post_num, company_num);

		    ChatMessageVO message = new ChatMessageVO();
		    message.setRoom_num(room_num);
		    message.setSender_num(company_num);
		    message.setMsg_content(jobMessage);

		    dao.insertMessage(message);
		}

		response.getWriter().write("{\"result\":\"success\", \"room_num\":" + room_num + "}");

		return null;
	}
}