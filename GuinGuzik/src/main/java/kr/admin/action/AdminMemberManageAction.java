package kr.admin.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;
import kr.member.dao.MemberDAO;
import kr.member.dao.MemberVO;

public class AdminMemberManageAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		String keyfield = request.getParameter("keyfield");
		String keyword = request.getParameter("keyword");

		// 회원 상태 필터
		String user_status = request.getParameter("user_status");
		if(user_status == null || user_status.equals("")) {
			user_status = "전체";
		}

		int pageNum = 1;
		if (request.getParameter("pageNum") != null) {
			pageNum = Integer.parseInt(request.getParameter("pageNum"));
		}

		int rowCount = 10;
		int start = (pageNum - 1) * rowCount + 1;
		int end = pageNum * rowCount;

		MemberDAO dao = MemberDAO.getInstance();

		int count = dao.getAdminMemberCount(keyfield, keyword, user_status);
		List<MemberVO> list = dao.getAdminMemberList(start, end, keyfield, keyword, user_status);

		int totalPage = (int)Math.ceil((double)count / rowCount);

		request.setAttribute("list", list);
		request.setAttribute("count", count);
		request.setAttribute("pageNum", pageNum);
		request.setAttribute("totalPage", totalPage);
		request.setAttribute("keyfield", keyfield);
		request.setAttribute("keyword", keyword);
		request.setAttribute("user_status", user_status);

		return "admin/memberManage.jsp";
	}
}