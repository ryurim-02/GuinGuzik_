package kr.company.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.inquiry.action.InquiryDAO;
import kr.inquiry.action.InquiryVO;

public class CompanyInquiryDetailAction implements Action {

    @Override
    public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_num") == null) {
            return "redirect:/company/companyLoginForm.do";
        }

        int user_num = ((Number) session.getAttribute("user_num")).intValue();
        int inq_no   = Integer.parseInt(request.getParameter("inq_no"));

        InquiryDAO dao     = InquiryDAO.getInstance();
        InquiryVO  inquiry = dao.getInquiry(inq_no);

        // 본인 문의인지 검증
        if (inquiry == null || inquiry.getUser_num() != user_num) {
            request.setAttribute("notice_msg", "잘못된 접근입니다.");
            request.setAttribute("notice_url",
                request.getContextPath() + "/company/companyInquiryList.do");
            return "common/alert_view.jsp";
        }

        request.setAttribute("inquiry", inquiry);
        return "company/companyInquiryDetail.jsp";
    }
}
