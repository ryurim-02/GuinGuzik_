package kr.company.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.category.action.CategoryDAO;
import kr.controller.Action;

public class CompanyModifyFormAction implements Action {

    @Override
    public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_num") == null) {
            return "redirect:/company/companyLoginForm.do";
        }

        long company_num = (Long) session.getAttribute("user_num");

        CompanyDAO dao = CompanyDAO.companyInstance();
        CompanyVO company = dao.getCompany(company_num);

        if (company == null) {
            return "redirect:/company/companyLoginForm.do";
        }

        // 케이스1: 반려 상태 (최초 반려, approved_once = N)
        // 케이스2: 승인 상태 (approved_once = Y)
        // 그 외 (대기 중) : 수정 불가
        String approval = company.getApproval_status();
        String approvedOnce = company.getApproved_once();

        boolean canModify = "반려".equals(approval) && "N".equals(approvedOnce)
                         || "승인".equals(approval) && "Y".equals(approvedOnce);

        if (!canModify) {
            request.setAttribute("notice_msg", "현재 수정이 불가능한 상태입니다. (승인 대기 중이거나 처리 중)");
            request.setAttribute("notice_url", request.getContextPath() + "/company/companyMypage.do");
            return "common/alert_view.jsp";
        }

        // 카테고리
        CategoryDAO categoryDAO = CategoryDAO.getCategory();
        request.setAttribute("company",       company);
        request.setAttribute("jobMainList",   categoryDAO.getJobMainCategory());
        request.setAttribute("jobList",       categoryDAO.getJobCategory());
        request.setAttribute("regionMainList",categoryDAO.getRegionMainCategory());
        request.setAttribute("regionList",    categoryDAO.getRegionCategory());

        return "company/companyModifyForm.jsp";
    }
}
