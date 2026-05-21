package kr.job.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.apply.action.ApplyDAO;
import kr.controller.Action;

public class JobDetailAction implements Action{

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		// 채용공고 상세 페이지로 이동
		HttpSession session = request.getSession();
		
		//사용자 번호와 사용자 권한을 읽어드림
		Long user_num = (Long)session.getAttribute("user_num");
		Integer user_auth = (Integer)session.getAttribute("user_auth");
		
		long post_num = Long.parseLong(
                request.getParameter("post_num"));

        JobDAO dao = JobDAO.getJobInstance();

        JobVO job = dao.jobdetail(post_num);

        ApplyDAO applyDAO = ApplyDAO.getInstance();

        boolean applied = false;

        if(user_num != null) {

        	applied = applyDAO.checkApply(user_num, post_num);
        }

        request.setAttribute("applied", applied);
        
        request.setAttribute("job", job);
		
		return  "job/jobDetail.jsp";
	}

}
