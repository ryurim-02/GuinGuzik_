package kr.company.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import kr.apply.action.ApplyDAO;
import kr.controller.Action;
import kr.notification.action.NotificationDAO;
import kr.notification.action.NotificationSocket;
import kr.notification.action.NotificationVO;
import kr.resume.dao.ResumeDAO;
import kr.resume.dao.ResumeVO;

public class CompanyResumeViewAction implements Action {

    @Override
    public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_num") == null) {
            return "redirect:/company/companyLoginForm.do";
        }

        long company_num = ((Number)session.getAttribute("user_num")).longValue();

        long resume_num = Long.parseLong(request.getParameter("resume_num"));
        long apply_num  = Long.parseLong(request.getParameter("apply_num"));

        ResumeDAO resumeDAO = ResumeDAO.getInstance();
        ApplyDAO applyDAO = ApplyDAO.getInstance();
        CompanyDAO companyDAO = CompanyDAO.companyInstance();

        ResumeVO resume = resumeDAO.getResume(resume_num);
        if (resume == null) {
            request.setAttribute("notice_msg", "존재하지 않는 이력서입니다.");
            request.setAttribute("notice_url", request.getContextPath() + "/apply/applyList.do");
            return "common/alert_view.jsp";
        }

        applyDAO.markAsReviewing(apply_num);

        CompanyVO company = companyDAO.getCompany(company_num);
        String companyName = "기업";

        if (company != null && company.getCompany_name() != null) {
            companyName = company.getCompany_name();
        }

        int receiver_num = (int)resume.getUser_num();

        NotificationVO noti = new NotificationVO();

        noti.setReceiver_num(receiver_num);
        noti.setReceiver_type("USER");
        noti.setSender_num((int)company_num);
        noti.setNoti_type("RESUME_VIEW");
        noti.setNoti_title(companyName + "에서 회원님의 이력서를 열람했습니다.");
        noti.setNoti_content("'" + resume.getResume_title() + "' 이력서가 열람되었습니다.");
        noti.setTarget_type("RESUME");
        noti.setTarget_num((int)resume_num);
        noti.setTarget_url("/resume/resumeForm.do?resume_num=" + resume_num);
        noti.setImportance("HIGH");

        NotificationDAO notiDAO = NotificationDAO.getInstance();
        notiDAO.insertNotification(noti);

        NotificationSocket.sendNotification(receiver_num);

        request.setAttribute("resume", resume);
        request.setAttribute("apply_num", apply_num);

        return "company/companyResumeView.jsp";
    }
}