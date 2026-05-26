package kr.notification.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import kr.controller.Action;

public class NotificationListAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		
		HttpSession session = request.getSession();
		Object userObj = session.getAttribute("user_num");

		if (userObj == null) {
			request.setAttribute("ajaxData", "{\"result\":\"logout\"}");
			return "/common/ajax_view.jsp";
		}

		int user_num = ((Number) userObj).intValue();
		
		NotificationDAO dao = NotificationDAO.getInstance();
		List<NotificationVO> list = dao.getNotificationList(user_num);
		
		StringBuilder sb = new StringBuilder();
		sb.append("{\"result\":\"success\",\"list\":[");
		
		for (int i = 0; i < list.size(); i++) {
			NotificationVO noti = list.get(i);
			
			if (i > 0) sb.append(",");
			
			sb.append("{");
			sb.append("\"noti_num\":").append(noti.getNoti_num()).append(",");
			sb.append("\"noti_type\":\"").append(noti.getNoti_type()).append("\",");
			sb.append("\"noti_title\":\"").append(noti.getNoti_title()).append("\",");
			sb.append("\"noti_content\":\"").append(noti.getNoti_content()).append("\",");
			sb.append("\"target_url\":\"").append(noti.getTarget_url()).append("\",");
			sb.append("\"importance\":\"").append(noti.getImportance()).append("\",");
			sb.append("\"is_read\":\"").append(noti.getIs_read()).append("\",");
			sb.append("\"created_at\":\"").append(noti.getCreated_at()).append("\"");
			sb.append("}");
		}
		
		sb.append("]}");
		
		request.setAttribute("ajaxData", sb.toString());
		
		return "/common/ajax_view.jsp";
	}
}