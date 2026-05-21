package kr.jobseeker.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.apply.action.ApplyDAO;
import kr.apply.action.ApplyVO;
import kr.controller.Action;

public class ApplicationListAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		HttpSession session = request.getSession(false);
		if (session == null || session.getAttribute("user_num") == null) {
			return "redirect:/member/loginForm.do";
		}

		long user_num = (long) session.getAttribute("user_num");
		ApplyDAO dao = ApplyDAO.getInstance();

		List<ApplyVO> applyList = dao.getApplyList(user_num);
		request.setAttribute("applyList", applyList);

		return "jobseeker/applicationList.jsp";
	}
}
