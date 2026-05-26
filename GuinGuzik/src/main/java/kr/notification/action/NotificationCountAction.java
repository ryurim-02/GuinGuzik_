package kr.notification.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import kr.controller.Action;

public class NotificationCountAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		
		HttpSession session = request.getSession();
		Object userObj = session.getAttribute("user_num");

		if (userObj == null) {
			request.setAttribute("ajaxData", "{\"result\":\"logout\"}");
			return "/WEB-INF/views/common/ajax_view.jsp";
		}

		int user_num = ((Number) userObj).intValue();
		
		NotificationDAO dao = NotificationDAO.getInstance();
		int count = dao.getUnreadCount(user_num);
		
		request.setAttribute("ajaxData", "{\"result\":\"success\",\"count\":" + count + "}");
		
		return "/common/ajax_view.jsp";
	}
}