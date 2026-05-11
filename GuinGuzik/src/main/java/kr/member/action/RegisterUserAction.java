package kr.member.action;

import org.mindrot.jbcrypt.BCrypt;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;
import kr.member.dao.MemberDAO;
import kr.member.dao.MemberVO;

public class RegisterUserAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		MemberVO member = new MemberVO();

		// ── registerUserForm.jsp의 name 속성과 정확히 일치 ──
		member.setUser_id(request.getParameter("user_id"));           // name="user_id"
		member.setUser_name(request.getParameter("user_name"));       // name="user_name"
		member.setUser_phone(request.getParameter("user_phone"));     // name="user_phone"
		member.setUser_email(request.getParameter("user_email"));     // name="user_email"
		member.setUser_zipcode(request.getParameter("user_zipcode")); // name="user_zipcode"
		member.setUser_addr1(request.getParameter("user_addr1"));     // name="user_addr1"
		member.setUser_addr2(request.getParameter("user_addr2"));     // name="user_addr2"
		member.setUser_birth_dt(request.getParameter("birth_dt"));    // name="birth_dt"

		// 비밀번호 BCrypt 해시
		String hashedPassword = BCrypt.hashpw(
				request.getParameter("user_passwd"),  // name="user_passwd"
				BCrypt.gensalt());
		member.setUser_passwd(hashedPassword);

		System.out.println("[RegisterUserAction] 아이디 : " + member.getUser_id());
		System.out.println("[RegisterUserAction] 이름   : " + member.getUser_name());
		System.out.println("[RegisterUserAction] 이메일 : " + member.getUser_email());

		MemberDAO dao = MemberDAO.getInstance();
		dao.insertMember(member);

		request.setAttribute("result_title", "회원 가입 완료");
		request.setAttribute("result_msg",   "회원 가입이 완료되었습니다.");
		request.setAttribute("result_url",
				request.getContextPath() + "/main/main.do");

		return "common/result_view.jsp";
	}
}
