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
		
		CategoryDAO dao = CategoryDAO.getCategory();
		
		//직무, 지역을 각각 arrayList에 담음
		List<CategoryVO> jobList = dao.getJobCategory();
		List<CategoryVO> regionList = dao.getRegionCategory();
		
		request.setAttribute("jobList", jobList);
		request.setAttribute("regionList", regionList);
		
		// 기업회원 가입 페이지로 이동
		return "company/companyRegisterForm.jsp";
	}

}
