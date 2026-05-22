package kr.company.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.job.action.JobDAO;
import kr.job.action.JobVO;

public class CompanyMyJobListAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		HttpSession session = request.getSession();
		Long user_num = (Long)session.getAttribute("user_num");

		if (user_num == null) {
			return "redirect:/company/companyLoginForm.do";
		}

		Integer user_auth = (Integer)session.getAttribute("user_auth");
		if (user_auth != 3) {
			return "common/accessDenied.jsp";
		}

		// 페이징
		String pageStr = request.getParameter("page");
		int page     = (pageStr != null && !pageStr.isEmpty()) ? Integer.parseInt(pageStr) : 1;
		int pageSize = 10;
		int start    = (page - 1) * pageSize + 1;
		int end      = page * pageSize;

		JobDAO dao = JobDAO.getJobInstance();

		int totalCount = dao.getCompanyJobCount(user_num);
		int totalPage  = (int) Math.ceil((double) totalCount / pageSize);
		if (totalPage < 1) totalPage = 1;

		List<JobVO> list = dao.getCompanyJobList(user_num, start, end);

		request.setAttribute("list",       list);
		request.setAttribute("page",       page);
		request.setAttribute("totalPage",  totalPage);
		request.setAttribute("totalCount", totalCount);

		return "company/companyMyJobList.jsp";
	}
}