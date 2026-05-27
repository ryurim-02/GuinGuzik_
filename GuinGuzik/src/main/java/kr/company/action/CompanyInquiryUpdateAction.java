package kr.company.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.inquiry.action.InquiryDAO;
import kr.inquiry.action.InquiryVO;

public class CompanyInquiryUpdateAction implements Action {

    @Override
    public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_num") == null) {
            return "redirect:/company/companyLoginForm.do";
        }

        int user_num = ((Number) session.getAttribute("user_num")).intValue();

        int    inq_no      = Integer.parseInt(request.getParameter("inq_no"));
        String inq_title   = request.getParameter("inq_title");
        String inq_content = request.getParameter("inq_content");

        InquiryVO inquiry = new InquiryVO();
        inquiry.setInq_no(inq_no);
        inquiry.setUser_num(user_num);
        inquiry.setInq_title(inq_title);
        inquiry.setInq_content(inq_content);

        InquiryDAO dao = InquiryDAO.getInstance();
        dao.updateInquiry(inquiry);

        return "redirect:/inquiry/companyInquiryList.do";
    }
}
