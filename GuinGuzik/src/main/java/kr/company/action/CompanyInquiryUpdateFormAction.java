package kr.company.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.inquiry.action.InquiryDAO;
import kr.inquiry.action.InquiryVO;

public class CompanyInquiryUpdateFormAction implements Action {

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

        // 본인 문의 + PENDING 상태 검증
        if (inquiry == null || inquiry.getUser_num() != user_num
                || !"PENDING".equals(inquiry.getInq_status())) {
            request.setAttribute("notice_msg", "수정할 수 없는 문의입니다.");
            request.setAttribute("notice_url",
                request.getContextPath() + "/inquiry/companyInquiryList.do");
            return "common/alert_view.jsp";
        }

        request.setAttribute("inquiry", inquiry);
        return "company/companyInquiryUpdate.jsp";
    }
}
