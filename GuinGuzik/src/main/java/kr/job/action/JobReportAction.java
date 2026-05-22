package kr.job.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;

public class JobReportAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		HttpSession session = request.getSession();
		Long user_num = (Long)session.getAttribute("user_num");

		if(user_num == null) {
			return "redirect:/member/loginForm.do";
		}

		long post_num = Long.parseLong(request.getParameter("post_num"));
		String report_reason = request.getParameter("report_reason");
		String report_content = request.getParameter("report_content");

		if(report_content == null) {
			report_content = "";
		}

		JobDAO dao = JobDAO.getJobInstance();

		int count = dao.getJobReportCountByUser(post_num, user_num);

		if(count > 0) {
			request.setAttribute("notice_msg", "이미 신고한 공고입니다.");
			request.setAttribute("notice_url", request.getContextPath() + "/job/jobDetail.do?post_num=" + post_num);
			return "common/alert_view.jsp";
		}

		JobReportVO report = new JobReportVO();
		report.setPost_num(post_num);
		report.setUser_num(user_num);
		report.setReport_reason(report_reason);
		report.setReport_content(report_content);

		dao.insertJobReport(report);

		request.setAttribute("notice_msg", "신고가 접수되었습니다.");
		request.setAttribute("notice_url", request.getContextPath() + "/job/jobDetail.do?post_num=" + post_num);

		return "common/alert_view.jsp";
	}
}