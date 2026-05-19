package kr.company.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;

public class CompanyLoginAction implements Action{

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		
		String company_id = request.getParameter("company_id");
		String company_passwd = request.getParameter("company_passwd");
		
		CompanyDAO dao = CompanyDAO.companyInstance();
		CompanyVO company = dao.checkCompany(company_id);
		boolean check = false;
		
		if(company != null) {
			check = company.isCheckedPassword(company_passwd);
			request.setAttribute("auth", company.getUser_auth());
		}
		
		if(check) {
			if(company.getUser_auth() == 0 && company.getStop_type() == 1) {
				request.setAttribute("notice_msg", "귀하는 운영정책 위반으로 인하여 제재를 받았습니다. 정지일 : " + company.getStop_end_time());
				request.setAttribute("notice_url", request.getContextPath()+"/company/companyLoginForm.do");
				return "common/alert_view.jsp";
			}else if(company.getUser_auth() == 0 && company.getStop_type() == 2) {
				request.setAttribute("notice_msg", "귀하는 운영정책 위반으로 인하여 제재를 받았습니다. 정지일 : " + company.getStop_end_time());
				request.setAttribute("notice_url", request.getContextPath()+"/company/companyLoginForm.do");
				return "common/alert_view.jsp";
			}
			
			if("정지".equals(company.getCompany_status())) {
				request.setAttribute("login_error_msg", "정지된 기업 계정입니다. 관리자에게 문의하세요.");
				return "company/companyLoginForm.jsp";
			}

			if("탈퇴".equals(company.getCompany_status())) {
				request.setAttribute("login_error_msg", "탈퇴 처리된 기업 계정입니다.");
				return "company/companyLoginForm.jsp";
			}
			
			HttpSession session = request.getSession();
			session.setAttribute("user_num", company.getUser_num());
			session.setAttribute("user_auth", company.getUser_auth());
			session.setAttribute("user_name", company.getRep_name());
			session.setAttribute("user_id", company.getCompany_id());
			session.setAttribute("user_stop_type", company.getStop_type());
			
			session.setAttribute("approval_status", company.getApproval_status());
			session.setAttribute("company_status", company.getCompany_status());
			session.setAttribute("approved_once", company.getApproved_once());

			return "redirect:/main/main.do";
		}
		
		return "company/companyLogin.jsp";
	}

}