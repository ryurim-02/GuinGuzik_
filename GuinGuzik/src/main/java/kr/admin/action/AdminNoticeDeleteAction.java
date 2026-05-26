package kr.admin.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;
import kr.notice.dao.NoticeDAO;

public class AdminNoticeDeleteAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		int nt_no = Integer.parseInt(request.getParameter("nt_no"));

		NoticeDAO dao = NoticeDAO.getInstance();

		dao.deleteNotice(nt_no);

		return "redirect:/admin/adminNoticeManage.do";
	}
}