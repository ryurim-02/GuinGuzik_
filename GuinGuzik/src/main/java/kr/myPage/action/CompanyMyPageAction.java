package kr.myPage.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.company.action.CompanyDAO;
import kr.company.action.CompanyVO;
import kr.controller.Action;

public class CompanyMyPageAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		HttpSession session = request.getSession(false);

		// 로그인 체크
		if (session == null || session.getAttribute("user_num") == null) {
			return "redirect:/member/loginForm.do";
		}

		// 세션에서 기업 번호 가져오기
		long company_num = (long) session.getAttribute("user_num");

		CompanyDAO dao = CompanyDAO.companyInstance();

		// 1. 기업 상세 정보 조회
		CompanyVO company = dao.getCompany(company_num);

		// 2. 통계 카드 - 등록 공고 수
		int postCount = dao.getPostCount(company_num);

		// 3. 통계 카드 - 총 지원자 수
		int applicantCount = dao.getApplicantCount(company_num);

		// request에 데이터 담기
		request.setAttribute("company", company);
		request.setAttribute("postCount", postCount);
		request.setAttribute("applicantCount", applicantCount);
		// 미확인 알림은 알림 기능 구현 시 추가
		request.setAttribute("unreadAlarm", 0);

		return "myPage/companyMyPage.jsp";
	}
}