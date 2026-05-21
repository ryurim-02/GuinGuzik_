package kr.myPage.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.apply.action.ApplyDAO;
import kr.apply.action.ApplyVO;
import kr.controller.Action;
import kr.resume.dao.ResumeDAO;

public class JobSeekerMyPageAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		HttpSession session = request.getSession(false);
		if (session == null || session.getAttribute("user_num") == null) {
			return "redirect:/member/loginForm.do";
		}

		long user_num = (long) session.getAttribute("user_num");

		ResumeDAO resumeDao = ResumeDAO.getInstance();
		ApplyDAO  applyDao  = ApplyDAO.getInstance();

		// 통계 카드
		int resumeCount = resumeDao.getResumeCount(user_num);
		int applyCount  = applyDao.getApplyCount(user_num);

		// 최근 지원 5건
		List<ApplyVO> recentApplies = applyDao.getRecentApplyList(user_num, 5);

		request.setAttribute("resumeCount",   resumeCount);
		request.setAttribute("applyCount",    applyCount);
		request.setAttribute("wishCount",     0); // 관심공고 추후 연동
		request.setAttribute("recentApplies", recentApplies);

		return "myPage/JobSeekerMyPage.jsp";
	}
}
