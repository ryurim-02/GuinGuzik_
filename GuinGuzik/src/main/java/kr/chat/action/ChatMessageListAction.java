package kr.chat.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;

public class ChatMessageListAction implements Action {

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

		int room_num = Integer.parseInt(request.getParameter("room_num"));

		ChatDAO dao = ChatDAO.getInstance();

		List<ChatMessageVO> list = dao.getMessageList(room_num);

		StringBuilder sb = new StringBuilder();

		sb.append("{");
		sb.append("\"result\":\"success\",");
		sb.append("\"messages\":[");

		for(int i=0; i<list.size(); i++) {
			ChatMessageVO message = list.get(i);

			if(i > 0) {
				sb.append(",");
			}

			sb.append("{");
			sb.append("\"msg_num\":").append(message.getMsg_num()).append(",");
			sb.append("\"room_num\":").append(message.getRoom_num()).append(",");
			sb.append("\"sender_num\":").append(message.getSender_num()).append(",");
			sb.append("\"msg_content\":\"").append(escapeJson(message.getMsg_content())).append("\",");
			sb.append("\"send_date\":\"").append(message.getSend_date()).append("\",");
			sb.append("\"send_time\":\"").append(message.getSend_time()).append("\",");
			sb.append("\"unread_count\":").append(message.getUnread_count());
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