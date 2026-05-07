package kr.company.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;

public class CompanyMypageAction implements Action{

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		HttpSession session = request.getSession();
		Long user_num = (Long)session.getAttribute("user_num"); //사용자의 넘버값
		
		if(user_num == null) {//로그인이 되어 있지 않으면
			return "redirect:/company/companyLoginForm.do";
		}
		
		//로그인이 된 경우
		Integer user_auth = (Integer)session.getAttribute("user_auth");
		if(user_auth != 3) {//사용자의 권한이 기업이 아니면
			return "common/accessDenied.jsp";
		}
		
		//기업으로 로그인 한 경우
		
		return "company/companyMypage.jsp";
	}

}
