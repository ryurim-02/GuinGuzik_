package kr.admin.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;
import kr.resume.dao.ResumeDAO;
import kr.resume.dao.ResumeVO;

public class AdminResumeDetailAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		long resume_num = Long.parseLong(request.getParameter("resume_num"));

		String post_num = request.getParameter("post_num");
		String pageNum = request.getParameter("pageNum");
		String keyfield = request.getParameter("keyfield");
		String keyword = request.getParameter("keyword");
		String post_status = request.getParameter("post_status");

		if(post_num == null) {
			post_num = "";
		}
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

		ResumeDAO dao = ResumeDAO.getInstance();
		ResumeVO resume = dao.getResume(resume_num);

		request.setAttribute("resume", resume);
		request.setAttribute("resume_num", resume_num);
		request.setAttribute("post_num", post_num);

		request.setAttribute("pageNum", pageNum);
		request.setAttribute("keyfield", keyfield);
		request.setAttribute("keyword", keyword);
		request.setAttribute("post_status", post_status);

		return "admin/adminResumeDetail.jsp";
	}
}