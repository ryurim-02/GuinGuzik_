package kr.job.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.apply.action.ApplyDAO;
import kr.category.action.CategoryDAO;
import kr.category.action.CategoryVO;
import kr.controller.Action;
import kr.util.PagingUtil;

public class JobSearchAction implements Action{

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		HttpSession session = request.getSession();

		Long user_num =
			(Long)session.getAttribute("user_num");
		
		
		String pageNum = request.getParameter("pageNum");

		if(pageNum == null) pageNum = "1";

		String keyfield = request.getParameter("keyfield");
		System.out.println("keyfield : " + keyfield);
		String keyword = request.getParameter("keyword");
		String contract = request.getParameter("contract");
		String sort = request.getParameter("sort");
		
		String jobNumStr = request.getParameter("job_detail_num");
		String regionNumStr = request.getParameter("region_detail_num");

		// null 방지
		int job_num = 0;
		int region_num = 0;

		// 직무 소분류
		if(jobNumStr != null &&
			!jobNumStr.equals("0") &&
			!jobNumStr.equals("")) {

			job_num = Integer.parseInt(jobNumStr);
		}

		// 지역 소분류
		if(regionNumStr != null &&
			!regionNumStr.equals("0") &&
			!regionNumStr.equals("")) {

			region_num = Integer.parseInt(regionNumStr);
		}

		// 기본값
		if(contract == null || contract.equals("")) {
			contract = "ALL";
		}

		if(sort == null || sort.equals("")) {
			sort = "latest";
		}

		// 상세검색 여부
		boolean detailSearch =
				(job_num != 0) ||
				(region_num != 0) ||
				(contract != null && !contract.equals("ALL"));

		CategoryDAO categoryDAO = CategoryDAO.getCategory();

		List<CategoryVO> job_category = categoryDAO.getJobCategory();
		List<CategoryVO> job_MainCategory = categoryDAO.getJobMainCategory();

		List<CategoryVO> region_category = categoryDAO.getRegionCategory();
		List<CategoryVO> region_MainCategory = categoryDAO.getRegionMainCategory();

		JobDAO dao = JobDAO.getJobInstance();

		int count = dao.getJobSearchCount(
				keyfield,
				keyword,
				job_num,
				region_num,
				contract
		);

		PagingUtil page = new PagingUtil(
				keyfield,
				keyword,
				Integer.parseInt(pageNum),
				count,
				9,
				10,
				"jobList.do"
		);

		List<JobVO> list = null;

		// 검색 리스트 조회
		if(count > 0) {

			list = dao.getJobSearchList(
					page.getStartRow(),
					page.getEndRow(),
					keyfield,
					keyword,
					job_num,
					region_num,
					contract,
					sort
			);
		}

		// 직무/지역 세팅
		request.setAttribute("jobList", job_category);
		request.setAttribute("jobMainList", job_MainCategory);

		request.setAttribute("regionList", region_category);
		request.setAttribute("regionMainList", region_MainCategory);

		// 검색값 유지
		request.setAttribute("keyword", keyword);
		request.setAttribute("contract", contract);
		request.setAttribute("sort", sort);
		request.setAttribute("job_num", job_num);
		request.setAttribute("region_num", region_num);

		request.setAttribute("count", count);
		request.setAttribute("list", list);
		if(user_num != null) {

			ApplyDAO applyDAO = ApplyDAO.getInstance();

			List<Long> appliedList =
					applyDAO.getAppliedPostList(user_num);

			request.setAttribute("appliedList", appliedList);
		}
		request.setAttribute("page", page.getPage());

		return "job/jobList.jsp";
	}
}