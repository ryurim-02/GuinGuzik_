package kr.chat.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;

public class ChatRoomListAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		request.setCharacterEncoding("UTF-8");
		response.setContentType("application/json;charset=UTF-8");

		HttpSession session = request.getSession();

		Object userNumObj = session.getAttribute("user_num");
		Object userAuthObj = session.getAttribute("user_auth");

		if(userNumObj == null || userAuthObj == null) {
			response.getWriter().write("{\"result\":\"logout\"}");
			return null;
		}

		int login_user_num = Integer.parseInt(String.valueOf(userNumObj));
		int user_auth = Integer.parseInt(String.valueOf(userAuthObj));

		ChatDAO dao = ChatDAO.getInstance();

		List<ChatRoomVO> list = dao.getChatRoomList(login_user_num, user_auth);

		StringBuilder sb = new StringBuilder();

		sb.append("{");
		sb.append("\"result\":\"success\",");
		sb.append("\"rooms\":[");

		for(int i=0; i<list.size(); i++) {

			ChatRoomVO room = list.get(i);

			if(i > 0) {
				sb.append(",");
			}

			sb.append("{");

			sb.append("\"room_num\":").append(room.getRoom_num()).append(",");
			sb.append("\"post_title\":\"").append(escapeJson(room.getPost_title())).append("\",");
			sb.append("\"last_message\":\"").append(escapeJson(room.getLast_message())).append("\",");
			sb.append("\"last_send_time\":\"").append(escapeJson(room.getLast_send_time())).append("\",");
			sb.append("\"unread_count\":").append(room.getUnread_count()).append(",");

			if(user_auth == 2) {
				sb.append("\"name\":\"").append(escapeJson(room.getCompany_name())).append("\"");
			}

			if(user_auth == 3) {
				sb.append("\"name\":\"").append(escapeJson(room.getUser_name())).append("\"");
			}

			sb.append("}");
		}

		sb.append("]");
		sb.append("}");

		response.getWriter().write(sb.toString());

		return null;
	}

	private String escapeJson(String str) {
	    if(str == null) return "";

	    return str.replace("\\", "\\\\")
	              .replace("\"", "\\\"")
	              .replace("\r", "")
	              .replace("\n", "\\n");
	}
}