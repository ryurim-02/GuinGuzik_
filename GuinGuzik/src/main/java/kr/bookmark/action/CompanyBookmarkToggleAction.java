package kr.bookmark.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.util.StringUtil;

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

        // bookmarked: true=추가됨, false=삭제됨
        map.put("result",     "OK");
        map.put("bookmarked", bookmarked);

        return StringUtil.parseJSON(request, map);
    }
}