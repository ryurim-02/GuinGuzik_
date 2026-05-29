package kr.company.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.apply.action.ApplyDAO;
import kr.apply.action.ApplyVO;
import kr.controller.Action;
import kr.util.PagingUtil;

import java.util.List;

public class ApplicantListAction implements Action {

    private static final int PAGE_SIZE  = 10;
    private static final int PAGE_COUNT = 5;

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

        long company_num = (Long) session.getAttribute("user_num");

        String pageStr = request.getParameter("pageNum");
        int currentPage = (pageStr != null && !pageStr.isEmpty()) ? Integer.parseInt(pageStr) : 1;
        if (currentPage < 1) currentPage = 1;

        ApplyDAO applyDAO = ApplyDAO.getInstance();

        int totalCount = applyDAO.getApplicantCountByCompany(company_num);

        PagingUtil paging = new PagingUtil(
            currentPage,
            totalCount,
            PAGE_SIZE,
            PAGE_COUNT,
            request.getContextPath() + "/company/applicantList.do"
        );

        List<ApplyVO> list = applyDAO.getApplicantListByCompany(
            company_num,
            paging.getStartRow(),
            paging.getEndRow()
        );

        request.setAttribute("list",        list);
        request.setAttribute("page",        paging.getPage());
        request.setAttribute("totalCount",  totalCount);
        request.setAttribute("currentPage", currentPage);

        return "company/applicantList.jsp";
    }
}