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
		
		if(company != null) {//해당 계정이 존재 하면
			check = company.isCheckedPassword(company_passwd);
			request.setAttribute("auth", company.getUser_auth());//정지 회원인 경우 표시
		}
		if(check) {//비밀번호 일치 하면
			HttpSession session = request.getSession();
			session.setAttribute("user_num", company.getUser_num());//사용자 고유 번호
			session.setAttribute("user_auth", company.getUser_auth());//사용자 권한 번호
			session.setAttribute("user_name", company.getRep_name());//사용자 이름
			session.setAttribute("user_id", company.getCompany_id());//사용자 아이디
			
			return "redirect:/main/main.do";//메인페이지로 귀환
		}
		
		
		return "company/companyLogin.jsp";
	}

}
