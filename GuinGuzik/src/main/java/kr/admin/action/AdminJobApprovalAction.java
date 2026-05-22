package kr.admin.action;

import java.net.URLEncoder;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;
import kr.job.action.JobDAO;

public class AdminJobApprovalAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		long post_num = Long.parseLong(request.getParameter("post_num"));
		String post_status = request.getParameter("post_status");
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
		if(scrollY == null || "".equals(scrollY)) {
			scrollY = "0";
		}

		String reject_reason = request.getParameter("reject_reason");
		if(reject_reason == null || "".equals(reject_reason.trim())) {
			reject_reason = "관리자에 의해 반려되었습니다.";
		}

		JobDAO dao = JobDAO.getJobInstance();

		if("APPROVED".equals(post_status)) {
			dao.approveJobPost(post_num);

		}else if("REJECTED".equals(post_status)) {
			dao.rejectJobPost(post_num, reject_reason);
		}

		return "redirect:/admin/adminJobManage.do?pageNum=" + pageNum
				+ "&keyfield=" + URLEncoder.encode(keyfield, "UTF-8")
				+ "&keyword=" + URLEncoder.encode(keyword, "UTF-8")
				+ "&post_status=" + URLEncoder.encode(current_status, "UTF-8")
				+ "&scrollY=" + scrollY;
	}
}