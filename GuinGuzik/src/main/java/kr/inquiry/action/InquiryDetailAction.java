package kr.inquiry.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;

public class InquiryDetailAction implements Action{

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		// 1:1문의 상세 페이지로 이동
		
		return "/WEB-INF/views/inquiry/inquiryDetail.jsp";
	}

}
