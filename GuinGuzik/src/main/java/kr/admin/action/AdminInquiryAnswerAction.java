package kr.admin.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import kr.controller.Action;
import kr.inquiry.action.InquiryDAO;
import kr.inquiry.action.InquiryVO;

public class AdminInquiryAnswerAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		request.setCharacterEncoding("utf-8");

		int inq_no =
				Integer.parseInt(request.getParameter("inq_no"));

		String ans_content =
				request.getParameter("ans_content");

		String pageNum =
				request.getParameter("pageNum");

		String scrollY =
				request.getParameter("scrollY");

		if (pageNum == null || pageNum.equals("")) {
			pageNum = "1";
		}

		if (scrollY == null || scrollY.equals("")) {
			scrollY = "0";
		}

		InquiryVO inquiry = new InquiryVO();

		inquiry.setInq_no(inq_no);
		inquiry.setAns_content(ans_content);

		// 임시 관리자 번호
		inquiry.setAns_admin_num(1);

		InquiryDAO dao = InquiryDAO.getInstance();

		dao.answerInquiry(inquiry);

		return "redirect:/admin/adminInquiryDetail.do?inq_no="
				+ inq_no
				+ "&pageNum=" + pageNum
				+ "&scrollY=" + scrollY;
	}
}