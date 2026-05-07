package kr.member.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;

public class ResetCompanyPasswordAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		// 기업회원 비밀번호 재설정 페이지로 이동
		return "/WEB-INF/views/member/resetCompanyPassword.jsp";
	}
}