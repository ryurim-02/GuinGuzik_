package kr.admin.action;

import java.net.URLEncoder;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;
import kr.job.action.JobDAO;

public class AdminJobDeleteAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		long post_num = Long.parseLong(request.getParameter("post_num"));

		String current_status = request.getParameter("current_status");
		String pageNum = request.getParameter("pageNum");
		String keyfield = request.getParameter("keyfield");
		String keyword = request.getParameter("keyword");
		String scrollY = request.getParameter("scrollY");
		

		if(current_status == null || "".equals(current_status)) {
			current_status = "전체";
		}
		if(pageNum == null || "".equals(pageNum)) {
			pageNum = "1";
		}
		if(keyfield == null) {
			keyfield = "";
		}
		if(keyword == null) {
			keyword = "";
		}

		String delete_reason = request.getParameter("delete_reason");
		if(delete_reason == null || "".equals(delete_reason.trim())) {
			delete_reason = "관리자에 의해 삭제되었습니다.";
		}

		JobDAO dao = JobDAO.getJobInstance();
		dao.deleteJobPostByAdmin(post_num, delete_reason);

		return "redirect:/admin/adminJobManage.do?pageNum=" + pageNum
				+ "&keyfield=" + URLEncoder.encode(keyfield, "UTF-8")
				+ "&keyword=" + URLEncoder.encode(keyword, "UTF-8")
				+ "&post_status=" + URLEncoder.encode(current_status, "UTF-8")
				+ "&scrollY=" + scrollY;
	}
}