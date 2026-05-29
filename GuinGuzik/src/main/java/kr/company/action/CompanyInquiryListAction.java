package kr.company.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.inquiry.action.InquiryDAO;
import kr.inquiry.action.InquiryVO;

public class CompanyInquiryListAction implements Action {

    @Override
    public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_num") == null) {
            return "redirect:/company/companyLoginForm.do";
        }

        // 승인/Y 또는 반려/Y 만 접근 가능
        if (!CompanyAuthUtil.canAccessGeneral(session)) {
            return CompanyAuthUtil.denyAccess(request);
        }

        int user_num = ((Number) session.getAttribute("user_num")).intValue();

        // 페이징
        int pageNum = 1;
        if (request.getParameter("pageNum") != null) {
            pageNum = Integer.parseInt(request.getParameter("pageNum"));
        }

        int rowCount = 10;
        int start    = (pageNum - 1) * rowCount + 1;
        int end      = pageNum * rowCount;

        InquiryDAO dao = InquiryDAO.getInstance();

        int count          = dao.getCountByUser(user_num);
        List<InquiryVO> list = dao.getListByUser(user_num, start, end);

        int pageCount = (int) Math.ceil((double) count / rowCount);
        if (pageCount < 1) pageCount = 1;

        request.setAttribute("list",      list);
        request.setAttribute("count",     count);
        request.setAttribute("pageNum",   pageNum);
        request.setAttribute("pageCount", pageCount);

        return "company/companyInquiryList.jsp";
    }
}