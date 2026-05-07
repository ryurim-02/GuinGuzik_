package kr.member.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import kr.controller.Action;

public class LoginAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		String member_type =
				request.getParameter("member_type");

		if ("company".equals(member_type)) {
			return "redirect:/company/companyMain.do";
		}

		return "redirect:/member/jobseekerMain.do";
	}
}