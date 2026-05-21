package kr.jobseeker.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.category.action.CategoryDAO;
import kr.category.action.CategoryVO;
import kr.controller.Action;
import kr.member.dao.MemberDAO;
import kr.member.dao.MemberVO;

public class UpdateUserFormAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		HttpSession session = request.getSession(false);
		if (session == null || session.getAttribute("user_num") == null) {
			return "redirect:/member/loginForm.do";
		}

		long user_num = (long) session.getAttribute("user_num");

		// 회원 정보 조회
		MemberDAO memberDao = MemberDAO.getInstance();
		MemberVO member = memberDao.getUser(user_num);
		request.setAttribute("member", member);

		// 직무·지역 카테고리 조회
		CategoryDAO categoryDao = CategoryDAO.getCategory();
		List<CategoryVO> jobMainList    = categoryDao.getJobMainCategory();
		List<CategoryVO> jobList        = categoryDao.getJobCategory();
		List<CategoryVO> regionMainList = categoryDao.getRegionMainCategory();
		List<CategoryVO> regionList     = categoryDao.getRegionCategory();

		request.setAttribute("jobMainList",    jobMainList);
		request.setAttribute("jobList",        jobList);
		request.setAttribute("regionMainList", regionMainList);
		request.setAttribute("regionList",     regionList);

		return "jobseeker/updateUserForm.jsp";
	}
}
