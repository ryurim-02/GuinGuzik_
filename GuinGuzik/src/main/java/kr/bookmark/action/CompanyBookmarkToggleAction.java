package kr.bookmark.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.util.StringUtil;
import kr.notification.action.NotificationDAO;
import kr.notification.action.NotificationVO;
import kr.notification.action.NotificationSocket;

import java.util.HashMap;
import java.util.Map;

public class CompanyBookmarkToggleAction implements Action {

    @Override
    public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

        HttpSession session = request.getSession(false);
        Map<String, Object> map = new HashMap<>();

        // 로그인 체크
        if (session == null || session.getAttribute("user_num") == null) {
            map.put("result", "ERROR");
            map.put("msg", "로그인이 필요합니다.");
            return StringUtil.parseJSON(request, map);
        }

        long company_num = (Long) session.getAttribute("user_num");
        long user_num    = Long.parseLong(request.getParameter("user_num"));

        CompanyBookmarkDAO dao = CompanyBookmarkDAO.getInstance();
        boolean bookmarked = dao.toggleBookmark(company_num, user_num);
        
        if (bookmarked) {
        	NotificationVO noti = new NotificationVO();

        	noti.setReceiver_num((int) user_num);              // 알림 받는 사람: 구직자
        	noti.setReceiver_type("USER");
        	noti.setSender_num((int) company_num);            // 알림 보낸 사람: 기업
        	noti.setNoti_type("PROFILE_BOOKMARK");
        	
        	String companyName = dao.getCompanyName(company_num);

        	noti.setNoti_title(companyName + "에서 회원님을 관심 인재로 등록했습니다.");
        	noti.setNoti_content("기업 프로필 북마크가 추가되었습니다.");
        	
        	noti.setTarget_type("PROFILE");
        	noti.setTarget_num((int) user_num);
        	noti.setTarget_url("/main/main.do");
        	noti.setImportance("HIGH");

        	NotificationDAO notiDao = NotificationDAO.getInstance();
        	notiDao.insertNotification(noti);
        	NotificationSocket.sendNotification((int) user_num);
        }

        // bookmarked: true=추가됨, false=삭제됨
        map.put("result",     "OK");
        map.put("bookmarked", bookmarked);

        return StringUtil.parseJSON(request, map);
    }
}