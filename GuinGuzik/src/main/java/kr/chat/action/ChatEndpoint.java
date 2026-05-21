package kr.chat.action;

import java.io.IOException;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.Locale;

import jakarta.websocket.OnClose;
import jakarta.websocket.OnError;
import jakarta.websocket.OnMessage;
import jakarta.websocket.OnOpen;
import jakarta.websocket.Session;
import jakarta.websocket.server.PathParam;
import jakarta.websocket.server.ServerEndpoint;

@ServerEndpoint("/chatSocket/{room_num}")
public class ChatEndpoint {

	private static Map<Integer, Set<Session>> roomSessionMap =
			Collections.synchronizedMap(new HashMap<Integer, Set<Session>>());

	@OnOpen
	public void onOpen(Session session, @PathParam("room_num") int room_num) {
		roomSessionMap.putIfAbsent(room_num, Collections.synchronizedSet(new HashSet<Session>()));
		roomSessionMap.get(room_num).add(session);

		session.getUserProperties().put("room_num", room_num);
	}

	@OnMessage
	public void onMessage(String message, Session session) {
		try {
			int room_num = (int) session.getUserProperties().get("room_num");

			int sender_num = Integer.parseInt(getValue(message, "sender_num"));
			String msg_content = getValue(message, "msg_content");

			ChatMessageVO vo = new ChatMessageVO();
			vo.setRoom_num(room_num);
			vo.setSender_num(sender_num);
			vo.setMsg_content(msg_content);

			ChatDAO dao = ChatDAO.getInstance();
			dao.insertMessage(vo);
			
			int receiver_num = dao.getReceiverNum(room_num, sender_num);
			ChatNoticeEndpoint.sendNotice(receiver_num);

			String send_time = LocalTime.now()
					.format(DateTimeFormatter.ofPattern("a h:mm", Locale.KOREAN));

			String sendJson = "{"
					+ "\"room_num\":" + room_num + ","
					+ "\"sender_num\":" + sender_num + ","
					+ "\"msg_content\":\"" + escapeJson(msg_content) + "\","
					+ "\"send_time\":\"" + send_time + "\","
					+ "\"unread_count\":1"
					+ "}";

			broadcast(room_num, sendJson);

		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	@OnClose
	public void onClose(Session session) {
		Integer room_num = (Integer) session.getUserProperties().get("room_num");

		if(room_num != null && roomSessionMap.containsKey(room_num)) {
			roomSessionMap.get(room_num).remove(session);
		}
	}

	@OnError
	public void onError(Session session, Throwable throwable) {
		throwable.printStackTrace();
	}

	private void broadcast(int room_num, String message) throws IOException {
		Set<Session> sessions = roomSessionMap.get(room_num);

		if(sessions == null) {
			return;
		}

		synchronized (sessions) {
			for(Session s : sessions) {
				if(s.isOpen()) {
					s.getBasicRemote().sendText(message);
				}
			}
		}
	}

	private String getValue(String json, String key) {
		String pattern = "\"" + key + "\":";

		int start = json.indexOf(pattern);

		if(start == -1) {
			return "";
		}

		start += pattern.length();

		if(json.charAt(start) == '"') {
			start++;
			int end = json.indexOf("\"", start);
			return json.substring(start, end);
		}

		int end = json.indexOf(",", start);

		if(end == -1) {
			end = json.indexOf("}", start);
		}

		return json.substring(start, end).trim();
	}

	private String escapeJson(String str) {
		if(str == null) return "";

		return str.replace("\\", "\\\\")
				  .replace("\"", "\\\"")
				  .replace("\r", "")
				  .replace("\n", "\\n");
	}
	public static void broadcastRead(int room_num, int reader_num) {
		try {
			String readJson = "{"
					+ "\"type\":\"read\","
					+ "\"room_num\":" + room_num + ","
					+ "\"reader_num\":" + reader_num
					+ "}";

			Set<Session> sessions = roomSessionMap.get(room_num);

			if(sessions == null) return;

			synchronized (sessions) {
				for(Session s : sessions) {
					if(s.isOpen()) {
						s.getBasicRemote().sendText(readJson);
					}
				}
			}
		} catch(Exception e) {
			e.printStackTrace();
		}
	}
}
