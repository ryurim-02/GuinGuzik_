package kr.admin.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;
import kr.member.dao.MemberDAO;

public class MemberStopAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		long user_num = Long.parseLong(request.getParameter("user_num"));
		int stop_type = Integer.parseInt(request.getParameter("stop_type"));

		MemberDAO dao = MemberDAO.getInstance();
		dao.stopMemberByAdmin(user_num, stop_type);

		return "redirect:/admin/memberManage.do";
	}
}