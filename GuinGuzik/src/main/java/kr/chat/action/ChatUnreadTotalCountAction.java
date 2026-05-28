package kr.chat.action;

import java.util.HashMap;
import java.util.Map;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import kr.controller.Action;
import kr.util.StringUtil;
import kr.notification.action.NotificationDAO;

public class ChatUnreadTotalCountAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		Map<String, Object> mapAjax = new HashMap<String, Object>();

		HttpSession session = request.getSession();
		Object userNumObj = session.getAttribute("user_num");

		if (userNumObj == null) {
			mapAjax.put("result", "logout");
			mapAjax.put("chat_count", 0);
			mapAjax.put("notice_count", 0);
			mapAjax.put("total_count", 0);
		} else {
			int loginUserNum = Integer.parseInt(String.valueOf(userNumObj));

			ChatDAO chatDao = ChatDAO.getInstance();

			int chatCount = chatDao.getUnreadChatTotalCount(loginUserNum);

			/*
			 * 일반 알림 unread 개수
			 * 아직 notification 테이블/DAO가 없으면 일단 0으로 둔다.
			 * 나중에 NotificationDAO 만들면 여기만 교체하면 됨.
			 */
			NotificationDAO notificationDao = NotificationDAO.getInstance();
			int noticeCount = notificationDao.getUnreadCount(loginUserNum);

			int totalCount = chatCount + noticeCount;

			mapAjax.put("result", "success");
			mapAjax.put("chat_count", chatCount);
			mapAjax.put("notice_count", noticeCount);
			mapAjax.put("total_count", totalCount);
		}

		return StringUtil.parseJSON(request, mapAjax);
	}
}