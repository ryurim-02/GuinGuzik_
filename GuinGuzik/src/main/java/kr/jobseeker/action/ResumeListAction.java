package kr.jobseeker.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;

public class ResumeListAction implements Action{

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		// 이력서 관리 페이지로 이동
		return "/WEB-INF/views/jobseeker/resumeList.jsp";
	}

}
