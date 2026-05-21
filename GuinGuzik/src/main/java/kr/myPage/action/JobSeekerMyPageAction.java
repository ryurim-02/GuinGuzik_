package kr.myPage.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.apply.action.ApplyDAO;
import kr.apply.action.ApplyVO;
import kr.bookmark.action.UserBookmarkDAO; // 1. UserBookmarkDAO 임포트 추가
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
		UserBookmarkDAO bookmarkDao = UserBookmarkDAO.getInstance(); // 2. 싱글톤 인스턴스 가져오기

		// 통계 카드
		int resumeCount = resumeDao.getResumeCount(user_num);
		int applyCount  = applyDao.getApplyCount(user_num);
		int wishCount   = bookmarkDao.selectBookmarkCount(user_num); // 3. 관심 공고 개수 조회 로직 추가

		// 최근 지원 5건
		List<ApplyVO> recentApplies = applyDao.getRecentApplyList(user_num, 5);

		request.setAttribute("resumeCount",   resumeCount);
		request.setAttribute("applyCount",    applyCount);
		request.setAttribute("wishCount",     wishCount); // 4. 하드코딩된 0 대신 조회한 변수 바인딩
		request.setAttribute("recentApplies", recentApplies);

		return "myPage/JobSeekerMyPage.jsp";
	}
}