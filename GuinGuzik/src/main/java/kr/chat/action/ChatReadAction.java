package kr.chat.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;

public class ChatReadAction implements Action {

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

		int login_user_num = Integer.parseInt(String.valueOf(userNumObj));
		int room_num = Integer.parseInt(request.getParameter("room_num"));

		ChatDAO dao = ChatDAO.getInstance();
		dao.updateReadCheck(room_num, login_user_num);
		
		ChatEndpoint.broadcastRead(room_num, login_user_num);

		response.getWriter().write("{\"result\":\"success\"}");

		return null;
	}
}