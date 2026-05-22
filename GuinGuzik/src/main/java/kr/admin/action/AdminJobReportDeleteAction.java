package kr.admin.action;

import java.net.URLEncoder;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;
import kr.job.action.JobDAO;

public class AdminJobReportDeleteAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		long post_num = Long.parseLong(request.getParameter("post_num"));
		long report_num = Long.parseLong(request.getParameter("report_num"));

		String delete_reason = request.getParameter("delete_reason");

		String pageNum = request.getParameter("pageNum");
		String keyfield = request.getParameter("keyfield");
		String keyword = request.getParameter("keyword");
		String post_status = request.getParameter("post_status");
		String scrollY = request.getParameter("scrollY");

		if(delete_reason == null) {
			delete_reason = "";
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
		if(post_status == null || "".equals(post_status)) {
			post_status = "전체";
		}
		if(scrollY == null || "".equals(scrollY)) {
			scrollY = "0";
		}

		JobDAO dao = JobDAO.getJobInstance();

		// 1. 공고 삭제 처리
		dao.deleteJobPostByAdmin(post_num, delete_reason);

		// 2. 해당 신고 처리완료 처리
		dao.updateJobReportStatus(report_num, "처리완료");

		// 3. 신고 내역 페이지로 다시 이동
		return "redirect:/admin/adminJobReport.do?post_num=" + post_num
				+ "&pageNum=" + pageNum
				+ "&keyfield=" + URLEncoder.encode(keyfield, "UTF-8")
				+ "&keyword=" + URLEncoder.encode(keyword, "UTF-8")
				+ "&post_status=" + URLEncoder.encode(post_status, "UTF-8")
				+ "&scrollY=" + scrollY;
	}
}