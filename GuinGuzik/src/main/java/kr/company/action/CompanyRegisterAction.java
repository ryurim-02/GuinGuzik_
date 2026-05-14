package kr.company.action;

import java.sql.Date;

import org.mindrot.jbcrypt.BCrypt;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;

public class CompanyRegisterAction implements Action{

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		
		//자바빈 생성
		CompanyVO company = new CompanyVO();
		
		//회원가입 폼에서 데이터 받아 오기
		String hashedPassword = BCrypt.hashpw(request.getParameter("company_passwd"), BCrypt.gensalt());
		
		company.setCompany_id(request.getParameter("company_id"));
		company.setCompany_passwd(hashedPassword);
		company.setCompany_name(request.getParameter("company_name"));
		company.setBiz_reg_no(request.getParameter("company_biz_reg_no"));
		company.setRep_name(request.getParameter("company_rep_name"));
		company.setCeo_name(request.getParameter("company_ceo_name"));
		company.setCompany_zipcode(request.getParameter("company_zipcode"));
		company.setCompany_addr1(request.getParameter("company_addr1"));
		company.setCompany_addr2(request.getParameter("company_addr2"));
		company.setEmp_count(Integer.parseInt(request.getParameter("company_emp_count")));
		company.setNet_profit(Integer.parseInt(request.getParameter("company_net_profit")));
		company.setSales_profit(Integer.parseInt(request.getParameter("company_sales_profit")));
		//설립일을 담기 위한 준비 작업
		String foundedDate = request.getParameter("company_founded_date");
		if(foundedDate != null && !foundedDate.isEmpty()) {
			Date date = Date.valueOf(foundedDate);
			company.setFounded_Date(date);
		}
		company.setCompany_desc(request.getParameter("company_desc"));
		
		//회원가입을 진행
		CompanyDAO dao = CompanyDAO.companyInstance();
		dao.companyRegister(company);
		
		request.setAttribute("notice_msg", "회원 가입이 완료되었습니다.");
		request.setAttribute("notice_url",request.getContextPath() + "/company/companyMypage.do");
		
		return "common/alert_view.jsp";
	}

}
