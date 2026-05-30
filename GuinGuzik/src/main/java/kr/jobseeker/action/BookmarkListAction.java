package kr.jobseeker.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.bookmark.action.UserBookmarkDAO;
import kr.bookmark.action.UserBookmarkVO;
import kr.controller.Action;

public class BookmarkListAction implements Action{

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
	    HttpSession session = request.getSession();
	    
	    // 로그인 체크
	    Long user_num = (Long) session.getAttribute("user_num");
	    if (user_num == null) {
	        return "member/login.jsp";
	    }
	    
	    UserBookmarkDAO dao = UserBookmarkDAO.getInstance();
	    List<UserBookmarkVO> bookmarkList = dao.selectBookmarkList(user_num);
	    request.setAttribute("bookmarkList", bookmarkList);
	    
	    return "jobseeker/bookmarkList.jsp";
	}
} 
