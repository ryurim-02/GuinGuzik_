package kr.admin.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;
import kr.member.dao.MemberDAO;

public class MemberActiveAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		long user_num = Long.parseLong(request.getParameter("user_num"));

		MemberDAO dao = MemberDAO.getInstance();
		dao.activeMemberByAdmin(user_num);

		return "redirect:/admin/memberManage.do";
	}
}