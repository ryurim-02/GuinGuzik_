package kr.myPage.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.company.action.CompanyDAO;
import kr.company.action.CompanyVO;
import kr.controller.Action;

public class CompanyUpdateAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		HttpSession session = request.getSession(false);

		// 로그인 체크
		if (session == null || session.getAttribute("user_num") == null) {
			return "redirect:/member/loginForm.do";
		}

		long company_num = (long) session.getAttribute("user_num");

		// 폼에서 받은 데이터 세팅
		CompanyVO vo = new CompanyVO();
		vo.setUser_num(company_num);
		vo.setCompany_name(request.getParameter("company_name"));
		vo.setCeo_name(request.getParameter("ceo_name"));
		vo.setRep_name(request.getParameter("rep_name"));
		vo.setCompany_zipcode(request.getParameter("company_zipcode"));
		vo.setCompany_addr1(request.getParameter("company_addr1"));
		vo.setCompany_addr2(request.getParameter("company_addr2"));
		vo.setCompany_desc(request.getParameter("company_desc"));

		CompanyDAO dao = CompanyDAO.companyInstance();
		dao.updateCompany(vo);

		// 수정 완료 후 마이페이지로 리다이렉트
		return "redirect:/company/companyMyPage.do";
	}
}