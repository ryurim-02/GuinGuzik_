package kr.company.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.category.action.CategoryDAO;
import kr.category.action.CategoryVO;
import kr.controller.Action;

public class CompanyRegisterFormAction implements Action{

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		System.out.println("CompanyRegisterFormAction 실행");

		CategoryDAO dao = CategoryDAO.getCategory();

		List<CategoryVO> jobList = dao.getJobCategory();
		List<CategoryVO> regionList = dao.getRegionCategory();

		List<CategoryVO> jobMainList = dao.getJobMainCategory();
		List<CategoryVO> regionMainList = dao.getRegionMainCategory();


		request.setAttribute("jobList", jobList);
		request.setAttribute("regionList", regionList);

		request.setAttribute("jobMainList", jobMainList);
		request.setAttribute("regionMainList", regionMainList);

		return "company/companyRegisterForm.jsp";
	}

}
