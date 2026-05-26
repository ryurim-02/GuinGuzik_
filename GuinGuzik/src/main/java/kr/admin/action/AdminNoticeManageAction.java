package kr.admin.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;
import kr.notice.dao.NoticeDAO;
import kr.notice.vo.NoticeVO;

public class AdminNoticeManageAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		NoticeDAO dao = NoticeDAO.getInstance();

		String keyfield = request.getParameter("keyfield");
		String keyword = request.getParameter("keyword");

		List<NoticeVO> list = dao.getListNotice(keyfield, keyword);

		request.setAttribute("list", list);
		request.setAttribute("keyfield", keyfield);
		request.setAttribute("keyword", keyword);

		return "admin/adminNoticeManage.jsp";
	}
}