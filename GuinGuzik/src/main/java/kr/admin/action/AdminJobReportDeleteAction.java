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

		// 알림을 보내려면 삭제/상태변경 전에 신고 원본 정보를 먼저 조회해야 함
		JobReportVO report = dao.getJobReport(report_num);

		// 1. 공고 삭제 처리
		dao.deleteJobPostByAdmin(post_num, delete_reason);

		// 2. 해당 신고 처리완료 처리
		dao.updateJobReportStatus(report_num, "처리완료");

		// 3. 신고자에게 처리 결과 알림
		if(report != null) {
			int receiver_num = (int)report.getUser_num();

			NotificationVO noti = new NotificationVO();

			noti.setReceiver_num(receiver_num);
			noti.setReceiver_type("USER");
			noti.setSender_num(0);
			noti.setNoti_type("REPORT_RESULT");
			noti.setNoti_title("신고 처리 결과가 등록되었습니다.");

			String postTitle = report.getPost_title();
			if(postTitle == null || postTitle.equals("")) {
				postTitle = "신고하신 공고";
			}

			if(delete_reason.equals("")) {
				noti.setNoti_content("'" + postTitle + "' 공고 신고가 처리완료되었습니다.");
			} else {
				noti.setNoti_content("'" + postTitle + "' 공고 신고가 처리완료되었습니다. 사유: " + delete_reason);
			}

			noti.setTarget_type("JOB_REPORT");
			noti.setTarget_num((int)report_num);
			noti.setTarget_url("/job/jobDetail.do?post_num=" + post_num);
			noti.setImportance("HIGH");

			NotificationDAO notiDAO = NotificationDAO.getInstance();
			notiDAO.insertNotification(noti);

			// 실시간 알림 push
			NotificationSocket.sendNotification(receiver_num);
		}

		// 4. 신고 내역 페이지로 다시 이동
		return "redirect:/admin/adminJobReport.do?post_num=" + post_num
				+ "&pageNum=" + pageNum
				+ "&keyfield=" + URLEncoder.encode(keyfield, "UTF-8")
				+ "&keyword=" + URLEncoder.encode(keyword, "UTF-8")
				+ "&post_status=" + URLEncoder.encode(post_status, "UTF-8")
				+ "&scrollY=" + scrollY;
	}
}