package kr.admin.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;

public class InquiryManageAction implements Action{

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		// 문의 관리 페이지로 이동
		
		return "/WEB-INF/views/admin/inquiryManage.jsp";
	}

}
