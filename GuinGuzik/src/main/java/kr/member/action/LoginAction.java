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

		// login.jsp form의 name 속성과 일치
		String id          = request.getParameter("id");
		String passwd      = request.getParameter("passwd");
		String member_type = request.getParameter("member_type");

		MemberDAO dao = MemberDAO.getInstance();

		// 1. 아이디로 회원 조회 (USER_ACCOUNT + USER_DETAIL)
		MemberVO member = dao.checkMember(id);

		// 2. 아이디 없음
		if (member == null) {
			request.setAttribute("login_error", "아이디 또는 비밀번호가 올바르지 않습니다.");
			return "member/login.jsp";
		}

		// 3. 탈퇴 회원
		if (member.getUser_auth() == 0) {
			request.setAttribute("login_error", "탈퇴한 회원입니다.");
			return "member/login.jsp";
		}

		// 4. 비밀번호 검증 (BCrypt)
		if (!BCrypt.checkpw(passwd, member.getUser_passwd())) {
			request.setAttribute("login_error", "아이디 또는 비밀번호가 올바르지 않습니다.");
			return "member/login.jsp";
		}

		// 5. 세션 저장 (header.jsp의 EL 변수명과 반드시 일치해야 함)
		HttpSession session = request.getSession();
		session.setAttribute("user_num",  member.getUser_num());   // ${user_num}
		session.setAttribute("user_auth", member.getUser_auth());  // ${user_auth}
		session.setAttribute("user_name", member.getUser_name());  // ${user_name}
		session.setAttribute("user_id",   member.getUser_id());    // ${user_id}

		System.out.println(member.getUser_auth());
		
		// 6. 권한별 페이지 이동
		// 0=탈퇴, 1=구직자, 2=기업, 3=기업(company_profile), 9=관리자
		int auth = member.getUser_auth();
		if (auth == 9) {
		    return "redirect:/main/main.do";
		} else if (auth == 3) {
		    return "redirect:/company/companyMyPage.do";
		} else if (auth == 2) {
		    return "redirect:/main/main.do"; // 구직자
		} else {
		    return "redirect:/main/main.do";
		}
	}
}
