package kr.notice.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.notice.dao.NoticeDAO;
import kr.notice.vo.NoticeVO;

public class NoticeListAction implements Action{

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		
		HttpSession session = request.getSession();
		Long user_num = (Long)session.getAttribute("user_num");
		Integer user_auth = (Integer)session.getAttribute("user_auth");
		
		String keyfield = request.getParameter("keyfield");
		String keyword = request.getParameter("keyword");
		
		
		NoticeDAO dao = NoticeDAO.getInstance();
		List<NoticeVO> noticeList = dao.getListNotice(keyfield, keyword);
		
		request.setAttribute("noticeList", noticeList);
		
		return "notice/noticeList.jsp";
	}

}