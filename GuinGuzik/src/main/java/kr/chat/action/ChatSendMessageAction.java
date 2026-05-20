package kr.chat.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;

public class ChatSendMessageAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		request.setCharacterEncoding("UTF-8");
		response.setContentType("application/json;charset=UTF-8");

		HttpSession session = request.getSession();

		Object userNumObj = session.getAttribute("user_num");

		if(userNumObj == null) {
			response.getWriter().write("{\"result\":\"logout\"}");
			return null;
		}

		int sender_num = Integer.parseInt(String.valueOf(userNumObj));

		int room_num = Integer.parseInt(request.getParameter("room_num"));
		String msg_content = request.getParameter("msg_content");

		if(msg_content == null || msg_content.trim().length() == 0) {
			response.getWriter().write("{\"result\":\"empty\"}");
			return null;
		}

		ChatMessageVO message = new ChatMessageVO();
		message.setRoom_num(room_num);
		message.setSender_num(sender_num);
		message.setMsg_content(msg_content.trim());

		ChatDAO dao = ChatDAO.getInstance();
		dao.insertMessage(message);

		response.getWriter().write("{\"result\":\"success\"}");

		return null;
	}
}