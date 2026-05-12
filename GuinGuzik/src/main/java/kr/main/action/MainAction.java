package kr.main.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;
import kr.job.action.JobDAO;
import kr.job.action.JobVO;

public class MainAction implements Action{

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		JobVO job = new JobVO();
		JobDAO dao = JobDAO.getJobInstance();
		List<JobVO> list = dao.getJobList(1, 2, null, null);	//최신 공고 2개만 가져옴
		
		request.setAttribute("list", list);
		
		
		//JSP 경로 반환
		return "main/main.jsp";
	}

}
