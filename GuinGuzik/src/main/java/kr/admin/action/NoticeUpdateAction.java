package kr.admin.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import kr.controller.Action;
import kr.notice.dao.NoticeDAO;
import kr.notice.vo.NoticeVO;

public class NoticeUpdateAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		request.setCharacterEncoding("utf-8");

		NoticeVO notice = new NoticeVO();

		notice.setNt_no(
			Integer.parseInt(request.getParameter("nt_no")));

		notice.setNt_title(
				request.getParameter("nt_title"));

		notice.setNt_content(
				request.getParameter("nt_content"));

		NoticeDAO dao = NoticeDAO.getInstance();

		// 공지 수정
		dao.updateNotice(notice);

		return "redirect:/admin/noticeDetail.do?nt_no="
				+ notice.getNt_no();
	}
}