package kr.jobseeker.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.bookmark.action.UserBookmarkDAO;
import kr.controller.Action;

public class BookmarkDeleteAction implements Action {

    @Override
    public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
        HttpSession session = request.getSession();
        long user_num = (long) session.getAttribute("user_num");

        long post_num = Long.parseLong(request.getParameter("post_num"));

        UserBookmarkDAO dao = UserBookmarkDAO.getInstance();
        dao.deleteBookmark(user_num, post_num);

        return "redirect:/jobseeker/bookmarkList.do";
        
    }
}