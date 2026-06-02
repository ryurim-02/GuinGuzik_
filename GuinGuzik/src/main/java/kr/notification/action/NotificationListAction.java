package kr.notification.action;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.ArrayList;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import kr.controller.Action;
import kr.util.StringUtil;

public class NotificationListAction implements Action {

    @Override
    public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

        response.setHeader("Cache-Control", "no-store, no-cache, must-revalidate, max-age=0");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);

        HttpSession session = request.getSession();
        Object userObj = session.getAttribute("user_num");

        Map<String, Object> mapAjax = new HashMap<>();

        if (userObj == null) {
            mapAjax.put("result", "logout");
            return StringUtil.parseJSON(request, mapAjax);
        }

        int user_num = ((Number) userObj).intValue();

        NotificationDAO dao = NotificationDAO.getInstance();
        List<NotificationVO> list = dao.getNotificationList(user_num);

        List<Map<String, Object>> ajaxList = new ArrayList<>();

        for (NotificationVO noti : list) {
            Map<String, Object> map = new HashMap<>();

            map.put("noti_num", noti.getNoti_num());
            map.put("noti_type", noti.getNoti_type());
            map.put("noti_title", noti.getNoti_title());
            map.put("noti_content", noti.getNoti_content());
            map.put("target_url", noti.getTarget_url());
            map.put("importance", noti.getImportance());
            map.put("is_read", noti.getIs_read());
            map.put("created_at", String.valueOf(noti.getCreated_at()));

            ajaxList.add(map);
        }

        mapAjax.put("result", "success");
        mapAjax.put("list", ajaxList);

        return StringUtil.parseJSON(request, mapAjax);
    }
}