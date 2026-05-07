package kr.myPage.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;

public class AdminMyPageAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		// 관리자 마이페이지로 이동
		return "/WEB-INF/views/myPage/adminMyPage.jsp";
	}

}