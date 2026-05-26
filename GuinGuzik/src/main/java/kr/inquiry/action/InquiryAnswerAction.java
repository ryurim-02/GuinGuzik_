package kr.inquiry.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import kr.controller.Action;
import kr.notification.action.NotificationDAO;
import kr.notification.action.NotificationVO;
import kr.notification.action.NotificationSocket;

public class InquiryAnswerAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		request.setCharacterEncoding("UTF-8");

		HttpSession session = request.getSession();

		Number userAuthObj = (Number)session.getAttribute("user_auth");
		Number adminNumObj = (Number)session.getAttribute("user_num");

		if(userAuthObj == null || userAuthObj.intValue() != 9) {
			request.setAttribute("notice_msg", "관리자만 답변할 수 있습니다.");
			request.setAttribute("notice_url", request.getContextPath() + "/inquiry/inquiryList.do");
			return "common/alert_view.jsp";
		}

		int admin_num = adminNumObj.intValue();
		int inq_no = Integer.parseInt(request.getParameter("inq_no"));
		String ans_content = request.getParameter("ans_content");

		InquiryDAO dao = InquiryDAO.getInstance();

		// 답변 전 원본 문의 조회
		InquiryVO origin = dao.getInquiry(inq_no);

		InquiryVO inquiry = new InquiryVO();
		inquiry.setInq_no(inq_no);
		inquiry.setAns_admin_num(admin_num);
		inquiry.setAns_content(ans_content);

		dao.answerInquiry(inquiry);

		// 문의 작성자에게 알림 생성
		if(origin != null) {
			NotificationVO noti = new NotificationVO();

			noti.setReceiver_num(origin.getUser_num());
			noti.setReceiver_type("USER");
			noti.setSender_num(admin_num);
			noti.setNoti_type("INQUIRY_ANSWER");
			noti.setNoti_title("문의 답변이 등록되었습니다.");
			noti.setNoti_content("'" + origin.getInq_title() + "' 문의에 대한 답변이 등록되었습니다.");
			noti.setTarget_type("INQUIRY");
			noti.setTarget_num(inq_no);
			noti.setTarget_url("/inquiry/inquiryDetail.do?inq_no=" + inq_no);
			noti.setImportance("HIGH");

			NotificationDAO notiDAO = NotificationDAO.getInstance();
			notiDAO.insertNotification(noti);
			NotificationSocket.sendNotification(origin.getUser_num());
		}

		return "redirect:/inquiry/inquiryList.do";
	}
}