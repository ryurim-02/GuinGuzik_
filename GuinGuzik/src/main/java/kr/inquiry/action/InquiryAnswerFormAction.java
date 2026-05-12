package kr.inquiry.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;

public class InquiryAnswerFormAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		HttpSession session = request.getSession();
		Number userAuthObj = (Number)session.getAttribute("user_auth");

		if(userAuthObj == null || userAuthObj.intValue() != 9) {
			request.setAttribute("notice_msg", "관리자만 접근할 수 있습니다.");
			request.setAttribute("notice_url", request.getContextPath() + "/inquiry/inquiryList.do");
			return "common/alert_view.jsp";
		}

		int inq_no = Integer.parseInt(request.getParameter("inq_no"));

		InquiryDAO dao = InquiryDAO.getInstance();
		InquiryVO inquiry = dao.getInquiry(inq_no);

		request.setAttribute("inquiry", inquiry);

		return "inquiry/inquiryAnswer.jsp";
	}
}