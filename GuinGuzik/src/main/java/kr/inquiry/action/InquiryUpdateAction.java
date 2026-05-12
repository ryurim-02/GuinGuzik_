package kr.inquiry.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;

public class InquiryUpdateAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		request.setCharacterEncoding("UTF-8");

		HttpSession session = request.getSession();
		Number userNumObj = (Number)session.getAttribute("user_num");

		if(userNumObj == null) {
			request.setAttribute("notice_msg", "로그인 후 이용할 수 있습니다.");
			request.setAttribute("notice_url", request.getContextPath() + "/member/loginForm.do");
			return "common/alert_view.jsp";
		}

		int user_num = userNumObj.intValue();

		int inq_no = Integer.parseInt(request.getParameter("inq_no"));
		String inq_title = request.getParameter("inq_title");
		String inq_content = request.getParameter("inq_content");

		InquiryVO inquiry = new InquiryVO();
		inquiry.setInq_no(inq_no);
		inquiry.setUser_num(user_num);
		inquiry.setInq_title(inq_title);
		inquiry.setInq_content(inq_content);

		InquiryDAO dao = InquiryDAO.getInstance();
		dao.updateInquiry(inquiry);

		return "redirect:/inquiry/inquiryList.do";
	}
}