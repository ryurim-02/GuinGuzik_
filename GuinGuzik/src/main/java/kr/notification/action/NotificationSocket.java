package kr.notification.action;

import java.io.IOException;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

import jakarta.websocket.OnClose;
import jakarta.websocket.OnOpen;
import jakarta.websocket.Session;
import jakarta.websocket.server.ServerEndpoint;

@ServerEndpoint("/notificationSocket")
public class NotificationSocket {

	// user_num 별 세션 저장
	private static Map<Integer, Session> userSessions = new ConcurrentHashMap<>();

	@OnOpen
	public void onOpen(Session session) {
		try {
			String userNumStr = session.getRequestParameterMap()
					.get("user_num")
					.get(0);

			int user_num = Integer.parseInt(userNumStr);

			userSessions.put(user_num, session);

			System.out.println("[알림소켓 연결] user_num : " + user_num);

		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	@OnClose
	public void onClose(Session session) {

		userSessions.values().remove(session);

		System.out.println("[알림소켓 종료]");
	}

	// 특정 사용자에게 알림 push
	public static void sendNotification(int user_num) {

		Session session = userSessions.get(user_num);

		if (session != null && session.isOpen()) {
			try {
				session.getBasicRemote()
						.sendText("{\"type\":\"NOTIFICATION_REFRESH\"}");

				System.out.println("[알림 전송 성공] user_num : " + user_num);

			} catch (IOException e) {
				e.printStackTrace();
			}
		}
	}
}