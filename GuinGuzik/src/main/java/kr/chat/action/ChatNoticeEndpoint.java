package kr.chat.action;

import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

import jakarta.websocket.OnClose;
import jakarta.websocket.OnOpen;
import jakarta.websocket.Session;
import jakarta.websocket.server.PathParam;
import jakarta.websocket.server.ServerEndpoint;

@ServerEndpoint("/chatNoticeSocket/{userNum}")
public class ChatNoticeEndpoint {

    private static Map<Integer, Session> userSessionMap = new ConcurrentHashMap<>();

    @OnOpen
    public void onOpen(Session session, @PathParam("userNum") int userNum) {
        userSessionMap.put(userNum, session);
    }

    @OnClose
    public void onClose(@PathParam("userNum") int userNum) {
        userSessionMap.remove(userNum);
    }

    public static void sendNotice(int receiverNum) {
        try {
            Session session = userSessionMap.get(receiverNum);

            if (session != null && session.isOpen()) {
                session.getBasicRemote().sendText("{\"type\":\"roomUpdate\"}");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}