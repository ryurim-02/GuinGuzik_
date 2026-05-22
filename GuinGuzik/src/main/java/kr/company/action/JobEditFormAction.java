package kr.company.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.category.action.CategoryDAO;
import kr.category.action.CategoryVO;
import kr.controller.Action;
import kr.job.action.JobDAO;
import kr.job.action.JobVO;

public class JobEditFormAction implements Action{

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		 HttpSession session = request.getSession();
	        Long user_num  = (Long)    session.getAttribute("user_num");
	        Integer user_auth = (Integer) session.getAttribute("user_auth");
	 
	        if (user_num == null) {
	            return "redirect:/company/companyLoginForm.do";
	        }
	        if (user_auth != 3) {
	            return "common/accessDenied.jsp";
	        }
	
	 
	        String postNumStr = request.getParameter("post_num");
	        if (postNumStr == null || postNumStr.isEmpty()) {
	            return "redirect:/company/companyMyJobList.do";
	        }
	 
	        long post_num = Long.parseLong(postNumStr);
	 
	        // 공고 단건 조회 (본인 공고 검증 포함)
	        JobDAO jobDAO = JobDAO.getJobInstance();
	        JobVO job = jobDAO.getCompanyJobDetail(post_num, user_num);
	 
	        if (job == null) {
	            // 없거나 타사 공고면 목록으로
	            return "redirect:/company/companyMyJobList.do";
	        }
	 
	        // 카테고리 목록
	        CategoryDAO categoryDAO = CategoryDAO.getCategory();
	        List<CategoryVO> jobList        = categoryDAO.getJobCategory();
	        List<CategoryVO> jobMainList    = categoryDAO.getJobMainCategory();
	        List<CategoryVO> regionList     = categoryDAO.getRegionCategory();
	        List<CategoryVO> regionMainList = categoryDAO.getRegionMainCategory();
	 
	        request.setAttribute("job",            job);
	        request.setAttribute("jobList",        jobList);
	        request.setAttribute("jobMainList",    jobMainList);
	        request.setAttribute("regionList",     regionList);
	        request.setAttribute("regionMainList", regionMainList);
	 
	        return "company/jobEditForm.jsp";
	}

}
