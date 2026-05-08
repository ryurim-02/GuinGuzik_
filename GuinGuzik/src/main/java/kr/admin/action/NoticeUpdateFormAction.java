package kr.admin.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import kr.controller.Action;
import kr.notice.dao.NoticeDAO;
import kr.notice.vo.NoticeVO;

public class NoticeUpdateFormAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		int nt_no =
				Integer.parseInt(request.getParameter("nt_no"));

		NoticeDAO dao = NoticeDAO.getInstance();

		// 수정할 공지 조회
		NoticeVO notice = dao.getNotice(nt_no);

		request.setAttribute("notice", notice);

		// 수정 페이지 이동
		return "admin/noticeUpdateForm.jsp";
	}
}