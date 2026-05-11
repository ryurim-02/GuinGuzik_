package kr.company.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.category.action.CategoryDAO;
import kr.category.action.CategoryVO;
import kr.controller.Action;

public class JobPostFormAction implements Action{

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		HttpSession session = request.getSession();
		Long user_num = (Long)session.getAttribute("user_num"); //사용자의 넘버값
		
		if(user_num == null) {//로그인이 되어 있지 않으면
			return "redirect:/company/companyLoginForm.do";
		}
		
		//로그인이 된 경우
		Integer user_auth = (Integer)session.getAttribute("user_auth");
		if(user_auth != 3) {//사용자의 권한이 기업이 아니면
			return "common/accessDenied.jsp";
		}
		
		//기업으로 로그인 한 경우
		CategoryDAO category = CategoryDAO.getCategory();
		
		//지역,직무의 값을 array리스트에 담아서 가져옴
		List<CategoryVO> regionList = category.getRegionCategory();
		List<CategoryVO> regionMainList = category.getRegionMainCategory();
		
		List<CategoryVO> jobList = category.getJobCategory();
		List<CategoryVO> jobMainList = category.getJobMainCategory();
		
		//리퀘스트로 지역,직무를 공고등록에 보냄
		request.setAttribute("regionList", regionList);
		request.setAttribute("regionMainList", regionMainList);
		request.setAttribute("jobList", jobList);
		request.setAttribute("jobMainList", jobMainList);
		
		return "company/jobPostForm.jsp";
	}

}
