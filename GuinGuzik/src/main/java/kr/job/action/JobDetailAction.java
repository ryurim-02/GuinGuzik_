package kr.job.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;

public class JobDetailAction implements Action{

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		// 채용공고 상세 페이지로 이동
		
		long post_num = Long.parseLong(
                request.getParameter("post_num"));

        JobDAO dao = JobDAO.getJobInstance();

        JobVO job = dao.jobdetail(post_num);

        request.setAttribute("job", job);
		
		return  "/WEB-INF/views/job/jobDetail.jsp";
	}

}
