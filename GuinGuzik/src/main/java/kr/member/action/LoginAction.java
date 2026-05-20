package kr.member.action;

import org.mindrot.jbcrypt.BCrypt;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.member.dao.MemberDAO;
import kr.member.dao.MemberVO;
  
public class LoginAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		String id          = request.getParameter("id");
		String passwd      = request.getParameter("passwd");
		String member_type = request.getParameter("member_type");

		MemberDAO dao = MemberDAO.getInstance();

		MemberVO member = dao.checkMember(id);

		// 아이디 존재 여부 확인
		if (member == null || member.getUser_id() == null) {
			request.setAttribute("login_error", "존재하지 않는 아이디입니다.");
			return "member/login.jsp";
		}

		// 비밀번호 NULL 방어
		if (member.getUser_passwd() == null ||
				member.getUser_passwd().trim().equals("")) {

			request.setAttribute("login_error", "존재하지 않는 아이디입니다.");
			return "member/login.jsp";
		}

		// 탈퇴 회원 체크
		if (member.getUser_auth() == 0) {
			request.setAttribute("login_error", "탈퇴한 회원입니다.");
			return "member/login.jsp";
		}

		// 비밀번호 체크
		if (!BCrypt.checkpw(passwd, member.getUser_passwd())) {
			request.setAttribute("login_error", "아이디 또는 비밀번호가 올바르지 않습니다.");
			return "member/login.jsp";
		}

		// 정지 회원 로그인 차단
		if (member.getStop_type() == 1) {
			request.setAttribute("login_error",
				"30일 정지된 회원입니다. 정지 해제일: " + member.getStop_end_date());
			return "member/login.jsp";
		}

		if (member.getStop_type() == 2) {
			request.setAttribute("login_error",
				"영구 정지된 회원입니다. 관리자에게 문의하세요.");
			return "member/login.jsp";
		}

		HttpSession session = request.getSession();
		session.setAttribute("user_num",  member.getUser_num());
		session.setAttribute("user_auth", member.getUser_auth());
		session.setAttribute("user_name", member.getUser_name());
		session.setAttribute("user_id",   member.getUser_id());
		session.setAttribute("user_stop_type", member.getStop_type());

		int auth = member.getUser_auth();

		if (auth == 9) {
			return "redirect:/main/main.do";
		} else if (auth == 3) {
			return "redirect:/company/companyMyPage.do";
		} else if (auth == 2) {
			return "redirect:/main/main.do";
		} else {
			return "redirect:/main/main.do";
		}
	}
}