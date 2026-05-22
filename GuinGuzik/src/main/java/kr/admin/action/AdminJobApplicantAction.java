package kr.admin.action;

import java.util.List;
import java.util.Map;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;
import kr.job.action.JobDAO;
import kr.job.action.JobVO;

public class AdminJobApplicantAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		long post_num = Long.parseLong(request.getParameter("post_num"));

		String pageNum = request.getParameter("pageNum");
		String keyfield = request.getParameter("keyfield");
		String keyword = request.getParameter("keyword");
		String post_status = request.getParameter("post_status");

		if(pageNum == null || "".equals(pageNum)) {
			pageNum = "1";
		}
		if(keyfield == null) {
			keyfield = "";
		}
		if(keyword == null) {
			keyword = "";
		}
		if(post_status == null || "".equals(post_status)) {
			post_status = "전체";
		}

		JobDAO dao = JobDAO.getJobInstance();

		JobVO job = dao.jobdetail(post_num);
		List<Map<String, Object>> applicantList = dao.getAdminApplicantList(post_num);

		request.setAttribute("job", job);
		request.setAttribute("applicantList", applicantList);
		request.setAttribute("post_num", post_num);

		request.setAttribute("pageNum", pageNum);
		request.setAttribute("keyfield", keyfield);
		request.setAttribute("keyword", keyword);
		request.setAttribute("post_status", post_status);

		return "admin/adminJobApplicant.jsp";
	}
}