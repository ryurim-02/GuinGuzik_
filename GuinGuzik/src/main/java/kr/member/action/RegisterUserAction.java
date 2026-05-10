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

		// registerUserForm.jsp 의 name 속성과 일치
		member.setUser_id(request.getParameter("id"));
		member.setUser_name(request.getParameter("name"));
		member.setUser_phone(request.getParameter("phone"));
		member.setUser_email(request.getParameter("email"));
		member.setUser_zipcode(request.getParameter("zipcode"));
		member.setUser_addr1(request.getParameter("address1"));
		member.setUser_addr2(request.getParameter("address2"));
		// 생년월일은 폼에 없으면 null로 처리됨
		member.setUser_birth_dt(request.getParameter("birth_dt"));

		// 비밀번호 BCrypt 해시
		String hashedPassword = BCrypt.hashpw(
				request.getParameter("passwd"),
				BCrypt.gensalt());
		member.setUser_passwd(hashedPassword);

		System.out.println("[RegisterUserAction] 아이디: " + member.getUser_id());
		System.out.println("[RegisterUserAction] 이름: " + member.getUser_name());

		MemberDAO dao = MemberDAO.getInstance();
		dao.insertMember(member);

		request.setAttribute("result_title", "회원 가입 완료");
		request.setAttribute("result_msg",   "회원 가입이 완료되었습니다.");
		request.setAttribute("result_url",
				request.getContextPath() + "/main/main.do");

		return "common/result_view.jsp";
	}
}
