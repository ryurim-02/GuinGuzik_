package kr.jobseeker.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.member.dao.MemberDAO;
import kr.member.dao.MemberVO;

public class UpdateUserFormAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		HttpSession session = request.getSession(false);
		if (session == null || session.getAttribute("user_num") == null) {
			return "redirect:/member/loginForm.do";
		}

		long user_num = (long) session.getAttribute("user_num");

		// DB에서 현재 회원 정보 조회 후 request에 담기
		MemberDAO dao = MemberDAO.getInstance();
		MemberVO member = dao.getUser(user_num);
		request.setAttribute("member", member);

		return "jobseeker/updateUserForm.jsp";
	}
}
