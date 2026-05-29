package kr.company.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.job.action.JobDAO;
import kr.job.action.JobVO;

public class CompanyMyJobJsonAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		response.setContentType("application/json; charset=UTF-8");

		HttpSession session = request.getSession();
		Long company_num = (Long)session.getAttribute("user_num");
		Integer user_auth = (Integer)session.getAttribute("user_auth");

		StringBuilder sb = new StringBuilder();

		if (company_num == null || user_auth == null) {
			sb.append("{\"result\":\"logout\"}");
			request.setAttribute("ajaxData", sb.toString());
			return "common/ajax_view.jsp";
		}

		if (user_auth != 3) {
			sb.append("{\"result\":\"denied\"}");
			request.setAttribute("ajaxData", sb.toString());
			return "common/ajax_view.jsp";
		}

		JobDAO dao = JobDAO.getJobInstance();

		int totalCount = dao.getCompanyJobCount(company_num);

		List<JobVO> list = dao.getCompanyJobList(company_num, 1, totalCount);

		sb.append("{");
		sb.append("\"result\":\"success\",");
		sb.append("\"posts\":[");

		for (int i = 0; i < list.size(); i++) {
			JobVO job = list.get(i);

			if (i > 0) sb.append(",");

			sb.append("{");
			sb.append("\"post_num\":").append(job.getPost_num()).append(",");
			sb.append("\"post_title\":\"").append(escapeJson(job.getPost_title())).append("\",");
			sb.append("\"contract\":\"").append(escapeJson(job.getContract())).append("\",");
			sb.append("\"post_status\":\"").append(escapeJson(job.getPost_status())).append("\",");
			sb.append("\"end_date\":\"").append(job.getEnd_date() == null ? "" : job.getEnd_date().toString()).append("\"");
			sb.append("}");
		}

		sb.append("]");
		sb.append("}");

		request.setAttribute("ajaxData", sb.toString());
		return "common/ajax_view.jsp";
	}

	private String escapeJson(String str) {
		if (str == null) return "";

		return str.replace("\\", "\\\\")
				  .replace("\"", "\\\"")
				  .replace("\r", "")
				  .replace("\n", "\\n");
	}
}