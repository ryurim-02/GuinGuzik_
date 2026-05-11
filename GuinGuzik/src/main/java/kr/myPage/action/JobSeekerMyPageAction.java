package kr.myPage.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.member.dao.MemberDAO;
import kr.member.dao.MemberVO;

public class JobSeekerMyPageAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		HttpSession session = request.getSession(false);

		// 로그인 체크
		if (session == null || session.getAttribute("user_num") == null) {
			return "redirect:/member/loginForm.do";
		}

		long user_num = (long) session.getAttribute("user_num");

		MemberDAO dao = MemberDAO.getInstance();

		// 회원 상세 정보 조회
		MemberVO member = dao.getMember(user_num);

		// 통계 카드 (지원 관련 DAO는 추후 추가, 지금은 0으로)
		int resumeCount  = 0; // dao.getResumeCount(user_num);
		int applyCount   = 0; // dao.getApplyCount(user_num);
		int wishCount    = 0; // dao.getWishCount(user_num);

		request.setAttribute("member",      member);
		request.setAttribute("resumeCount", resumeCount);
		request.setAttribute("applyCount",  applyCount);
		request.setAttribute("wishCount",   wishCount);
		// 최근 지원 현황 (지원 DAO 완성 후 연결)
		// request.setAttribute("recentApplies", dao.getRecentApplies(user_num));

		return "myPage/JobSeekerMyPage.jsp";
	}
}
