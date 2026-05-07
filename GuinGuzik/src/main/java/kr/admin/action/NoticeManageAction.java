package kr.admin.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;

public class NoticeManageAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		// 관리자 공지사항 목록 페이지로 이동
		return "/WEB-INF/views/admin/noticeManage.jsp";
	}

}