package kr.myPage.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;

public class CompanyMyPageAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		// 기업회원 마이페이지로 이동
		return "/WEB-INF/views/myPage/companyMyPage.jsp";
	}

}