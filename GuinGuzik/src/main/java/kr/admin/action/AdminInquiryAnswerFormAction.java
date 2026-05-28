package kr.admin.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import kr.controller.Action;
import kr.inquiry.action.InquiryDAO;
import kr.inquiry.action.InquiryVO;

public class AdminInquiryAnswerFormAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		int inq_no =
				Integer.parseInt(request.getParameter("inq_no"));

		String pageNum = request.getParameter("pageNum");

		if (pageNum == null || pageNum.equals("")) {
			pageNum = "1";
		}
		
		String scrollY = request.getParameter("scrollY");

		if (scrollY == null || scrollY.equals("")) {
			scrollY = "0";
		}

		InquiryDAO dao = InquiryDAO.getInstance();

		InquiryVO inquiry = dao.getInquiry(inq_no);

		request.setAttribute("inquiry", inquiry);
		request.setAttribute("pageNum", pageNum);
		request.setAttribute("scrollY", scrollY);
		request.setAttribute("activeMenu", "inquiry");

		return "admin/adminInquiryAnswerForm.jsp";
	}
}