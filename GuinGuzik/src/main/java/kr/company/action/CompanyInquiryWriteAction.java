package kr.company.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.inquiry.action.InquiryDAO;
import kr.inquiry.action.InquiryVO;

import kr.notification.action.NotificationDAO;
import kr.notification.action.NotificationVO;
import kr.notification.action.NotificationSocket;
import kr.util.AdminConstants;

public class CompanyInquiryWriteAction implements Action {

    @Override
    public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_num") == null) {
            return "redirect:/company/companyLoginForm.do";
        }

        // GET: 작성 폼 표시
        if ("GET".equalsIgnoreCase(request.getMethod())) {
            return "company/companyInquiryWrite.jsp";
        }

        // POST: 저장
        int user_num = ((Number) session.getAttribute("user_num")).intValue();

        String inq_title   = request.getParameter("inq_title");
        String inq_content = request.getParameter("inq_content");

        InquiryVO inquiry = new InquiryVO();
        inquiry.setUser_num(user_num);
        inquiry.setInq_title(inq_title);
        inquiry.setInq_content(inq_content);

        InquiryDAO dao = InquiryDAO.getInstance();
        dao.insertInquiry(inquiry);

        return "redirect:/company/companyInquiryList.do";
    }
}
