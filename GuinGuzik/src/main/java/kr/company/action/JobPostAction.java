package kr.company.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;

public class JobPostAction implements Action{

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		HttpSession session = request.getSession();
		Long user_num = (Long)session.getAttribute("user_num"); //사용자의 넘버값
		Integer user_auth = (Integer)session.getAttribute("user_auth"); //사용자의 권한
		
		
		if(user_num == null) {//로그인이 되어 있지 않으면
			return "redirect:/company/companyLoginForm.do";
		}
		
		if(user_auth != 3) {//만약 권한이 기업이 아닌 경우
			request.setAttribute("notice_msg", "기업 회원만 공고를 삽입 할 수 있습니다.");
			request.setAttribute("notice_url", request.getContextPath()+"/main/main.do");
		}
		
		//로그인 및 기업 권한의 회원인 경우
		
		return null;
	}

}
