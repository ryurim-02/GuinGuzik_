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

		MemberDAO dao = MemberDAO.getInstance();
		List<MemberVO> list = dao.getAdminMemberList(keyfield, keyword);

		request.setAttribute("list", list);

		return "admin/memberManage.jsp";
	}
}