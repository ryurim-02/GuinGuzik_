package kr.company.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.job.action.JobDAO;

public class CompanyDeleteJobAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		HttpSession session = request.getSession();
		Long user_num  = (Long)session.getAttribute("user_num");
		Integer user_auth = (Integer)session.getAttribute("user_auth");

		if (user_num == null || user_auth != 3) {
			return "redirect:/company/companyLoginForm.do";
		}

		String postNumStr = request.getParameter("post_num");
		if (postNumStr == null || postNumStr.isEmpty()) {
			return "redirect:/company/companyMyJobList.do";
		}

		long post_num = Long.parseLong(postNumStr);

		JobDAO dao = JobDAO.getJobInstance();
		dao.deleteCompanyJob(post_num, user_num); // company_num 검증으로 타사 공고 삭제 방지

		return "redirect:/company/jobManageList.do";
	}
}
