package kr.admin.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import kr.controller.Action;
import kr.notice.dao.NoticeDAO;
import kr.notice.vo.NoticeVO;

public class NoticeWriteAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		request.setCharacterEncoding("utf-8");

		NoticeVO notice = new NoticeVO();

		// 임시 관리자 번호
		notice.setAdmin_num(1);

		notice.setNt_title(
				request.getParameter("nt_title"));

		notice.setNt_content(
				request.getParameter("nt_content"));

		NoticeDAO dao = NoticeDAO.getInstance();

		// 공지 등록
		dao.insertNotice(notice);

		return "redirect:/admin/noticeManage.do";
	}
}