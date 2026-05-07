package kr.member.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import kr.controller.Action;

public class LoginAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {
		// 로그인 처리 후 개인회원/기업회원 메인 페이지로 이동
		
		String member_type =
				request.getParameter("member_type");

		if ("company".equals(member_type)) {
			return "redirect:/company/companyMain.do";
		}

		return "redirect:/jobseeker/jobseekerMain.do";
	}
}