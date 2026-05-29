package kr.admin.action;

import java.net.URLEncoder;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;
import kr.job.action.JobDAO;
import kr.job.action.JobReportVO;
import kr.notification.action.NotificationDAO;
import kr.notification.action.NotificationVO;
import kr.notification.action.NotificationSocket;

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

		// 공고 상세 페이지에서 처리했는지 구분
		String returnPage = request.getParameter("returnPage");
		String adminPanel = request.getParameter("adminPanel");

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
		if(adminPanel == null || "".equals(adminPanel)) {
			adminPanel = "report";
		}

		JobDAO dao = JobDAO.getJobInstance();

		// 상태 변경 전 신고 원본 조회
		JobReportVO report = dao.getJobReport(report_num);

		dao.updateJobReportStatus(report_num, report_status);

		// 신고자에게 처리 결과 알림
		if(report != null && !"대기".equals(report_status)) {
			NotificationVO noti = new NotificationVO();

			int receiver_num = (int)report.getUser_num();

			noti.setReceiver_num(receiver_num);
			noti.setReceiver_type("USER");
			noti.setSender_num(0);
			noti.setNoti_type("REPORT_RESULT");
			noti.setNoti_title("신고 처리 결과가 등록되었습니다.");
			noti.setNoti_content("'" + report.getPost_title() + "' 공고 신고가 [" + report_status + "] 상태로 변경되었습니다.");
			noti.setTarget_type("JOB_REPORT");
			noti.setTarget_num((int)report_num);
			noti.setTarget_url("/job/jobDetail.do?post_num=" + post_num);
			noti.setImportance("HIGH");

			NotificationDAO notiDAO = NotificationDAO.getInstance();
			notiDAO.insertNotification(noti);

			NotificationSocket.sendNotification(receiver_num);
		}

		// 공고 상세 페이지에서 신고 처리한 경우
		if("jobDetail".equals(returnPage)) {
			return "redirect:/job/jobDetail.do?post_num=" + post_num
					+ "&adminPanel=" + URLEncoder.encode(adminPanel, "UTF-8");
		}

		// 기존 사이드바 신고 내역 페이지에서 처리한 경우
		return "redirect:/admin/adminJobReport.do?post_num=" + post_num
				+ "&pageNum=" + pageNum
				+ "&keyfield=" + URLEncoder.encode(keyfield, "UTF-8")
				+ "&keyword=" + URLEncoder.encode(keyword, "UTF-8")
				+ "&post_status=" + URLEncoder.encode(post_status, "UTF-8")
				+ "&scrollY=" + scrollY;
	}
}