package kr.job.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.notification.action.NotificationDAO;
import kr.notification.action.NotificationVO;
import kr.notification.action.NotificationSocket;
import kr.util.AdminConstants;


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
		
		NotificationVO noti = new NotificationVO();

		noti.setReceiver_num(user_num.intValue());
		noti.setReceiver_type("USER");
		noti.setSender_num(0);
		noti.setNoti_type("REPORT_RECEIVED");
		noti.setNoti_title("신고가 접수되었습니다.");
		noti.setNoti_content("공고 신고가 정상적으로 접수되었습니다.");
		noti.setTarget_type("JOB_REPORT");
		noti.setTarget_num((int)post_num);
		noti.setTarget_url("/job/jobDetail.do?post_num=" + post_num);
		noti.setImportance("HIGH");

		NotificationDAO notiDAO = NotificationDAO.getInstance();
		notiDAO.insertNotification(noti);

		NotificationSocket.sendNotification(user_num.intValue());
		
		// 관리자들에게 공고 신고 접수 알림
		for(int adminNum : AdminConstants.ADMIN_USER_NUMS) {

			NotificationVO adminNoti = new NotificationVO();

			adminNoti.setReceiver_num(adminNum);
			adminNoti.setReceiver_type("ADMIN");
			adminNoti.setSender_num(user_num.intValue());
			adminNoti.setNoti_type("ADMIN_JOB_REPORT");
			adminNoti.setNoti_title("새 공고 신고가 접수되었습니다.");
			adminNoti.setNoti_content("공고번호 " + post_num + "번 신고가 접수되었습니다.");
			adminNoti.setTarget_type("JOB_REPORT");
			adminNoti.setTarget_num((int)post_num);
			adminNoti.setTarget_url("/admin/adminJobReport.do?post_num=" + post_num);
			adminNoti.setImportance("HIGH");

			
			notiDAO.insertNotification(adminNoti);

			NotificationSocket.sendNotification(adminNum);
		}

		request.setAttribute("notice_msg", "신고가 접수되었습니다.");
		request.setAttribute("notice_url", request.getContextPath() + "/job/jobDetail.do?post_num=" + post_num);

		return "common/alert_view.jsp";
	}
}