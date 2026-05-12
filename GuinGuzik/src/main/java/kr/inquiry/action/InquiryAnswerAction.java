package kr.inquiry.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;

public class InquiryAnswerAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		request.setCharacterEncoding("UTF-8");

		HttpSession session = request.getSession();

		Number userAuthObj = (Number)session.getAttribute("user_auth");
		Number adminNumObj = (Number)session.getAttribute("user_num");

		if(userAuthObj == null || userAuthObj.intValue() != 9) {
			request.setAttribute("notice_msg", "관리자만 답변할 수 있습니다.");
			request.setAttribute("notice_url", request.getContextPath() + "/inquiry/inquiryList.do");
			return "common/alert_view.jsp";
		}

		int admin_num = adminNumObj.intValue();
		int inq_no = Integer.parseInt(request.getParameter("inq_no"));
		String ans_content = request.getParameter("ans_content");

		InquiryVO inquiry = new InquiryVO();
		inquiry.setInq_no(inq_no);
		inquiry.setAns_admin_num(admin_num);
		inquiry.setAns_content(ans_content);

		InquiryDAO dao = InquiryDAO.getInstance();
		dao.answerInquiry(inquiry);

		return "redirect:/inquiry/inquiryList.do";
	}
}