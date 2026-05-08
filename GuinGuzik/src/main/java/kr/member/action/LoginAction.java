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
		String member_type = request.getParameter("member_type"); // jobseeker / company

		MemberDAO dao = MemberDAO.getInstance();

		// 1. 아이디로 회원 조회
		MemberVO member = dao.checkMember(id);

		// 2. 아이디 없음
		if (member == null) {
			request.setAttribute("login_error", "아이디 또는 비밀번호가 올바르지 않습니다.");
			return "member/login.jsp";
		}

		// 3. 탈퇴 회원 (auth=0)
		if (member.getUser_auth() == 0) {
			request.setAttribute("login_error", "탈퇴한 회원입니다.");
			return "member/login.jsp";
		}

		// 4. 비밀번호 검증 (BCrypt)
		if (!BCrypt.checkpw(passwd, member.getUser_passwd())) {
			request.setAttribute("login_error", "아이디 또는 비밀번호가 올바르지 않습니다.");
			return "member/login.jsp";
		}

		// 5. 세션에 회원 정보 저장
		HttpSession session = request.getSession();
		session.setAttribute("user_num",  member.getUser_num());
		session.setAttribute("user_auth", member.getUser_auth());
		session.setAttribute("user_name", member.getUser_id()); // 이름 없으면 id로

		// 6. 권한별 이동
		// auth: 1=구직자, 2=기업회원, 9=관리자 (프로젝트 설정에 맞게 수정)
		int auth = member.getUser_auth();

		if (auth == 9) {
			// 관리자
			return "redirect:/myPage/adminMyPage.do";
		} else if (auth == 2 || "company".equals(member_type)) {
			// 기업회원
			return "redirect:/company/companyMyPage.do";
		} else {
			// 구직자 → 메인으로
			return "redirect:/main/main.do";
		}
	}
}
