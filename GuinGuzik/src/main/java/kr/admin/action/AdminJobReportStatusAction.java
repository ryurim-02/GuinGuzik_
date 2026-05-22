package kr.admin.action;

import java.net.URLEncoder;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;
import kr.job.action.JobDAO;

public class AdminJobReportStatusAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		long report_num = Long.parseLong(request.getParameter("report_num"));
		long post_num = Long.parseLong(request.getParameter("post_num"));
		String report_status = request.getParameter("report_status");

		if(report_status == null || "".equals(report_status)) {
			report_status = "대기";
		}
		
		String pageNum = request.getParameter("pageNum");
		String keyfield = request.getParameter("keyfield");
		String keyword = request.getParameter("keyword");
		String post_status = request.getParameter("post_status");
		String scrollY = request.getParameter("scrollY");

		if(pageNum == null || "".equals(pageNum)) {
			pageNum = "1";
		}
		if(keyfield == null) {
			keyfield = "";
		}
		if(keyword == null) {
			keyword = "";
		}
		if(post_status == null || "".equals(post_status)) {
			post_status = "전체";
		}
		if(scrollY == null || "".equals(scrollY)) {
			scrollY = "0";
		}

		JobDAO dao = JobDAO.getJobInstance();
		dao.updateJobReportStatus(report_num, report_status);

		return "redirect:/admin/adminJobReport.do?post_num=" + post_num
				+ "&pageNum=" + pageNum
				+ "&keyfield=" + URLEncoder.encode(keyfield, "UTF-8")
				+ "&keyword=" + URLEncoder.encode(keyword, "UTF-8")
				+ "&post_status=" + URLEncoder.encode(post_status, "UTF-8")
				+ "&scrollY=" + scrollY;
	}
}