package kr.inquiry.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;

public class InquiryUpdateFormAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		HttpSession session = request.getSession();
		Number userNumObj = (Number)session.getAttribute("user_num");

		if(userNumObj == null) {
			request.setAttribute("notice_msg", "로그인 후 이용할 수 있습니다.");
			request.setAttribute("notice_url", request.getContextPath() + "/member/loginForm.do");
			return "common/alert_view.jsp";
		}

		int user_num = userNumObj.intValue();
		int inq_no = Integer.parseInt(request.getParameter("inq_no"));

		InquiryDAO dao = InquiryDAO.getInstance();
		InquiryVO inquiry = dao.getInquiry(inq_no);

		if(inquiry == null || inquiry.getUser_num() != user_num || !"PENDING".equals(inquiry.getInq_status())) {
			request.setAttribute("notice_msg", "수정할 수 없는 문의입니다.");
			request.setAttribute("notice_url", request.getContextPath() + "/inquiry/inquiryList.do");
			return "common/alert_view.jsp";
		}

		request.setAttribute("inquiry", inquiry);

		return "inquiry/inquiryUpdate.jsp";
	}
}