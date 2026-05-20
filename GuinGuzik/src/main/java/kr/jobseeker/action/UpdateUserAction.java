package kr.jobseeker.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.member.dao.MemberDAO;
import kr.member.dao.MemberVO;

public class UpdateUserAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		HttpSession session = request.getSession(false);
		if (session == null || session.getAttribute("user_num") == null) {
			return "redirect:/member/loginForm.do";
		}

		long user_num = (long) session.getAttribute("user_num");

		MemberVO vo = new MemberVO();
		vo.setUser_num(user_num);
		vo.setUser_email(request.getParameter("user_email"));
		vo.setUser_phone(request.getParameter("user_phone"));
		vo.setUser_birth_dt(request.getParameter("user_birth_dt"));
		vo.setUser_zipcode(request.getParameter("user_zipcode"));
		vo.setUser_addr1(request.getParameter("user_addr1"));
		vo.setUser_addr2(request.getParameter("user_addr2"));

		String gender = request.getParameter("user_gender_cd");
		if (gender != null && !gender.trim().isEmpty()) {
			vo.setUser_gender_cd(gender.charAt(0));
		}

		MemberDAO dao = MemberDAO.getInstance();
		int result = dao.updateUser(vo);

		if (result > 0) {
			// 세션 이름 갱신
			return "redirect:/myPage/JobSeekerMyPage.do";
		} else {
			request.setAttribute("member", vo);
			request.setAttribute("error_msg", "회원정보 수정에 실패했습니다. 다시 시도해주세요.");
			return "jobseeker/updateUserForm.jsp";
		}
	}
}
