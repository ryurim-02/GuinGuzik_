package kr.admin.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;
import kr.notice.dao.NoticeDAO;
import kr.notice.vo.NoticeVO;

public class AdminNoticeUpdateFormAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		int nt_no = Integer.parseInt(request.getParameter("nt_no"));

		NoticeDAO dao = NoticeDAO.getInstance();

		NoticeVO notice = dao.getNotice(nt_no);

		request.setAttribute("notice", notice);

		return "admin/adminNoticeUpdateForm.jsp";
	}
}