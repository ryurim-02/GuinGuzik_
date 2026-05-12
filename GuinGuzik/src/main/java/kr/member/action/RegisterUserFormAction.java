package kr.member.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.category.action.CategoryDAO;
import kr.category.action.CategoryVO;
import kr.controller.Action;

public class RegisterUserFormAction implements Action {

    @Override
    public String execute(HttpServletRequest request, 
                          HttpServletResponse response) throws Exception {
    	CategoryDAO dao = CategoryDAO.getCategory();

		List<CategoryVO> jobList = dao.getJobCategory();
		List<CategoryVO> regionList = dao.getRegionCategory();

		List<CategoryVO> jobMainList = dao.getJobMainCategory();
		List<CategoryVO> regionMainList = dao.getRegionMainCategory();


		request.setAttribute("jobList", jobList);
		request.setAttribute("regionList", regionList);

		request.setAttribute("jobMainList", jobMainList);
		request.setAttribute("regionMainList", regionMainList);

        return "member/registerUserForm.jsp"; // 회원가입 폼 JSP 경로
    }
}