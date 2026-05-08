package kr.member.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;
import kr.member.dao.MemberDAO;
import kr.member.dao.MemberVO;

public class CheckIdAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		String id = request.getParameter("id");

		MemberDAO dao = MemberDAO.getInstance();
		MemberVO member = dao.checkMember(id);

		// JSON을 직접 response에 기록
		response.setContentType("application/json; charset=UTF-8");
		response.setCharacterEncoding("UTF-8");

		if (member != null) {
			// 중복된 아이디
			response.getWriter().print("{\"result\":\"duplicated\"}");
		} else {
			// 사용 가능한 아이디
			response.getWriter().print("{\"result\":\"notFound\"}");
		}

		// response에 직접 썼으므로 포워딩 불필요
		// DispatcherServlet이 null 체크를 하므로 빈 문자열 반환
		response.getWriter().flush();

		// "ajax:"로 시작하면 DispatcherServlet이 포워딩 안 함 (아래 DispatcherServlet 수정 필요)
		return "ajax:done";
	}
}
