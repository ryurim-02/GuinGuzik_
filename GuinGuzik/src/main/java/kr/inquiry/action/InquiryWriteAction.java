package kr.inquiry.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.notification.action.NotificationDAO;
import kr.notification.action.NotificationVO;
import kr.notification.action.NotificationSocket;
import kr.util.AdminConstants;

public class InquiryWriteAction implements Action {

    @Override
    public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

        request.setCharacterEncoding("UTF-8");

        if ("GET".equalsIgnoreCase(request.getMethod())) {
            return "inquiry/inquiryWrite.jsp";
        }

        HttpSession session = request.getSession();
        
        Number userNumObj = (Number)session.getAttribute("user_num");

        if(userNumObj == null) {
        	request.setAttribute("notice_msg", "로그인 후 문의를 등록할 수 있습니다.");
        	request.setAttribute("notice_url", request.getContextPath() + "/member/loginForm.do");
        	return "common/alert_view.jsp";
        }

        int user_num = userNumObj.intValue();

        String inq_title = request.getParameter("inq_title");
        String inq_content = request.getParameter("inq_content");

        InquiryVO inquiry = new InquiryVO();
        inquiry.setUser_num(user_num);
        inquiry.setInq_title(inq_title);
        inquiry.setInq_content(inq_content);

        InquiryDAO dao = InquiryDAO.getInstance();
        dao.insertInquiry(inquiry);
        
     // 관리자들에게 새 문의 접수 알림
        for(int adminNum : AdminConstants.ADMIN_USER_NUMS) {

        	NotificationVO noti = new NotificationVO();

        	noti.setReceiver_num(adminNum);
        	noti.setReceiver_type("ADMIN");
        	noti.setSender_num(user_num);

        	noti.setNoti_type("ADMIN_INQUIRY");

        	noti.setNoti_title("새 1:1 문의가 접수되었습니다.");

        	noti.setNoti_content(
        		inquiry.getInq_title() + " 문의가 새로 등록되었습니다."
        	);

        	noti.setTarget_type("INQUIRY");

        	noti.setTarget_num(inquiry.getInq_no());

        	noti.setTarget_url("/inquiry/inquiryList.do");

        	noti.setImportance("HIGH");

        	NotificationDAO notiDAO = NotificationDAO.getInstance();
        	notiDAO.insertNotification(noti);

        	// 관리자 실시간 알림
        	NotificationSocket.sendNotification(adminNum);
        }

        return "redirect:/inquiry/inquiryList.do";
    }
}