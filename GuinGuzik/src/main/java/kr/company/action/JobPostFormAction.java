package kr.company.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;

public class JobPostFormAction implements Action{

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		// 공고 등록 페이지로 이동
		
		return "/WEB-INF/views/company/jobPostList.jsp";
	}

}
