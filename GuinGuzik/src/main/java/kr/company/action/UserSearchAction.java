package kr.company.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.category.action.CategoryDAO;
import kr.controller.Action;
import kr.member.dao.UserSearchDAO;
import kr.member.dao.UserSearchVO;
import kr.util.PagingUtil;

import java.util.List;

public class UserSearchAction implements Action {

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

        // 검색 파라미터
        String jobStr    = request.getParameter("job_num");
        String regionStr = request.getParameter("region_num");
        String keyword   = request.getParameter("keyword");
        String pageStr   = request.getParameter("pageNum");

        int job_num    = (jobStr    != null && !jobStr.isEmpty())    ? Integer.parseInt(jobStr)    : 0;
        int region_num = (regionStr != null && !regionStr.isEmpty()) ? Integer.parseInt(regionStr) : 0;
        int currentPage = (pageStr  != null && !pageStr.isEmpty())   ? Integer.parseInt(pageStr)   : 1;
        if (currentPage < 1) currentPage = 1;
        if (keyword == null) keyword = "";

        UserSearchDAO searchDAO  = UserSearchDAO.getInstance();
        CategoryDAO   categoryDAO = CategoryDAO.getCategory();

        int totalCount = searchDAO.getUserSearchCount(job_num, region_num, keyword);

        PagingUtil paging = new PagingUtil(
            currentPage, totalCount, PAGE_SIZE, PAGE_COUNT,
            request.getContextPath() + "/company/userSearch.do",
            (job_num > 0    ? "&job_num="    + job_num    : "") +
            (region_num > 0 ? "&region_num=" + region_num : "") +
            (!keyword.isEmpty() ? "&keyword=" + keyword   : "")
        );

        List<UserSearchVO> list = searchDAO.getUserSearchList(
            paging.getStartRow(), paging.getEndRow(),
            job_num, region_num, keyword, company_num
        );

        request.setAttribute("list",        list);
        request.setAttribute("page",        paging.getPage());
        request.setAttribute("totalCount",  totalCount);
        request.setAttribute("currentPage", currentPage);
        request.setAttribute("job_num",     job_num);
        request.setAttribute("region_num",  region_num);
        request.setAttribute("keyword",     keyword);

        // 카테고리 (셀렉트박스용)
        request.setAttribute("jobMainList",    categoryDAO.getJobMainCategory());
        request.setAttribute("regionMainList", categoryDAO.getRegionMainCategory());
        request.setAttribute("jobList",    categoryDAO.getJobCategory());    // 전체 소분류
        request.setAttribute("regionList", categoryDAO.getRegionCategory()); // 전체 소분류

        return "company/userSearch.jsp";
    }
}