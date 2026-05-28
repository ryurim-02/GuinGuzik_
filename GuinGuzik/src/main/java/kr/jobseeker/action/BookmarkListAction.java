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
	    long user_num = (long) session.getAttribute("user_num"); // 세션 키 이름 확인 필요

	    UserBookmarkDAO dao = UserBookmarkDAO.getInstance();
	    List<UserBookmarkVO> bookmarkList = dao.selectBookmarkList(user_num);

	    request.setAttribute("bookmarkList", bookmarkList);
	 // 세션에 어떤 키가 있는지 출력
	    java.util.Enumeration<String> names = session.getAttributeNames();
	    while(names.hasMoreElements()) {
	        String name = names.nextElement();
	        System.out.println("세션키: " + name + " = " + session.getAttribute(name));
	    }
	    return "jobseeker/bookmarkList.jsp";
	}
} 
