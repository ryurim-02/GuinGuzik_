package kr.admin.action;

import java.net.URLEncoder;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;
import kr.member.dao.MemberDAO;

public class MemberStopAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		long user_num = Long.parseLong(request.getParameter("user_num"));
		int stop_type = Integer.parseInt(request.getParameter("stop_type"));

		String pageNum = request.getParameter("pageNum");
		if(pageNum == null || pageNum.equals("")) {
			pageNum = "1";
		}

		String keyfield = request.getParameter("keyfield");
		if(keyfield == null) {
			keyfield = "";
		}

		String keyword = request.getParameter("keyword");
		if(keyword == null) {
			keyword = "";
		}

		String user_status = request.getParameter("user_status");
		if(user_status == null || user_status.equals("")) {
			user_status = "전체";
		}

		String scrollY = request.getParameter("scrollY");
		if(scrollY == null || scrollY.equals("")) {
			scrollY = "0";
		}

		MemberDAO dao = MemberDAO.getInstance();
		dao.stopMemberByAdmin(user_num, stop_type);

		return "redirect:/admin/memberManage.do?pageNum=" + pageNum
				+ "&keyfield=" + URLEncoder.encode(keyfield, "UTF-8")
				+ "&keyword=" + URLEncoder.encode(keyword, "UTF-8")
				+ "&user_status=" + URLEncoder.encode(user_status, "UTF-8")
				+ "&scrollY=" + scrollY;
	}
}