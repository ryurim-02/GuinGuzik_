package kr.bookmark.action;

import java.util.HashMap;
import java.util.Map;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.util.StringUtil;

public class ToggleBookmarkAction implements Action{

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		HttpSession session = request.getSession();
		Long user_num = (Long)session.getAttribute("user_num");
		Integer user_auth = (Integer)session.getAttribute("user_auth");
		long post_num = Long.parseLong(request.getParameter("post_num"));
		Map<String,String> mapAjax = new HashMap<String,String>();
		boolean check = false;
		UserBookmarkDAO ub = UserBookmarkDAO.getInstance();
		if(user_num == null) {//로그인이 되어 있지 않으면
			mapAjax.put("result", "logout");
			return StringUtil.parseJSON(request, mapAjax);
		}
		else if(user_auth == null || user_auth != 2) {
			mapAjax.put("result", "wrongAccess");
			return StringUtil.parseJSON(request, mapAjax);
		}else {
			check = ub.checkBookmark(post_num, user_num);
		}

		if(check) {//북마크를 했을 경우
			ub.deleteUserBookmark(post_num, user_num);
			mapAjax.put("result", "success");
			mapAjax.put("status", "remove");
		}else {
			ub.insertUserBookmark(post_num, user_num);
			mapAjax.put("result", "success");
			mapAjax.put("status", "add");
		}
		
		return StringUtil.parseJSON(request, mapAjax);
	}
	
}
