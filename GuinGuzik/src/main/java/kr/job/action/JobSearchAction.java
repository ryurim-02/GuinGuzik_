package kr.job.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.category.action.CategoryDAO;
import kr.category.action.CategoryVO;
import kr.controller.Action;
import kr.util.PagingUtil;

public class JobSearchAction implements Action{

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		
		String pageNum = request.getParameter("pageNum");
		
		if (pageNum == null) pageNum = "1";
		
		String keyfield = request.getParameter("keyfield");
		String keyword = request.getParameter("keyword");
		String contract = request.getParameter("contract");
		String sort = request.getParameter("sort");
		
		String jobNumStr = request.getParameter("job_num");
		String regionNumStr = request.getParameter("region_num");
		
		//아래 boolean 값은 메인페이지에서 검색과, 채용공고 페이지의 검색을 구분 시키기 위한 변수로
		//메인페이지에서는 keyword, keyfield만 넘어 오지만
		//채용공고 페이지는 contract,sort,jobNumStr, regionNumStr을 추가로 사용하기에
		//해당 값이 null이면 메인페이지에서 검색으로 간주 시킨다.
		boolean detailSearch = jobNumStr !=null || regionNumStr !=null || contract != null || sort != null;
		
		CategoryDAO categoryDAO = CategoryDAO.getCategory();
		List<CategoryVO> job_category = categoryDAO.getJobCategory();
		List<CategoryVO> job_MainCategory = categoryDAO.getJobMainCategory();
		List<CategoryVO> region_category = categoryDAO.getRegionCategory();
		List<CategoryVO> region_MainCategory = categoryDAO.getRegionMainCategory();

		
		JobDAO dao = JobDAO.getJobInstance();
		
		int count = dao.getJobSearchCount(keyword, Integer.parseInt(jobNumStr), Integer.parseInt(regionNumStr), contract);
		
		PagingUtil page = new PagingUtil(keyfield, keyword, Integer.parseInt(pageNum), count, 9, 10, "jobList.do");
		
		List<JobVO> list = null;
		
		
		if(detailSearch) {
			
		}else {
			int job_num = 0;
			int region_num = 0;
			
			contract = "ALL";
			sort = "latest";
			
			list = dao.getJobSearchList(page.getStartRow(),page.getEndRow(),keyword,job_num,region_num,contract,sort);
		}
		
		if(count > 0) {
			list = dao.getJobList(page.getStartRow(), page.getEndRow(), keyfield, keyword);
		}
		
		//직무,지역 세팅
		request.setAttribute("jobList", job_category);
		request.setAttribute("jobMainList", job_MainCategory);
		request.setAttribute("regionList", region_category);
		request.setAttribute("regionMainList", region_MainCategory);
		
		request.setAttribute("count", count);
		request.setAttribute("list", list);
		request.setAttribute("page", page.getPage());
		
		return "job/jobList.jsp";
	}

}
