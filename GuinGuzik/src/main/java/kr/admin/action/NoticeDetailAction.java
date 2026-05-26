package kr.admin.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import kr.controller.Action;
import kr.notice.dao.NoticeDAO;
import kr.notice.vo.NoticeVO;

public class NoticeDetailAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		int nt_no = Integer.parseInt(request.getParameter("nt_no"));

		NoticeDAO dao = NoticeDAO.getInstance();

		NoticeVO notice = dao.getNotice(nt_no);

		request.setAttribute("notice", notice);

		// 사이드바 없는 일반 공지 상세
		return "admin/noticeDetail.jsp";
	}
}