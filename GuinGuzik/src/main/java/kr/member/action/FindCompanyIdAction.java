package kr.member.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;

public class FindCompanyIdAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		// 기업회원 아이디 찾기 처리 후 아이디/비밀번호 찾기 페이지로 이동
		return "/WEB-INF/views/member/findAccountForm.jsp";
	}

}