package kr.company.action;

import java.sql.Date;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.job.action.JobDAO;
import kr.job.action.JobVO;
import kr.util.StringUtil;

public class JobPostAction implements Action{

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		HttpSession session = request.getSession();
		Long user_num = (Long)session.getAttribute("user_num"); //사용자의 넘버값
		
		if(user_num == null) {//로그인이 되어 있지 않으면
			return "redirect:/company/companyLoginForm.do";
		}
		
		//로그인이 된 경우
		Integer user_auth = (Integer)session.getAttribute("user_auth");
		if(user_auth != 3) {//사용자의 권한이 기업이 아니면
			return "common/accessDenied.jsp";
		}
		//기업으로 로그인 된 경우
		JobDAO dao = JobDAO.getJobInstance();
		JobVO job = new JobVO();
		//공고등록폼에서 가져온 값을 자바빈에 배정
		job.setCompany_num(user_num);
		job.setPost_title(StringUtil.useBrNoHtml(request.getParameter("post_title")));
		job.setJob_num(Integer.parseInt(request.getParameter("job_num")));
		job.setRegion_num(Integer.parseInt(request.getParameter("region_num")));
		job.setContract(request.getParameter("contract"));
		job.setPost_salary(Integer.parseInt(request.getParameter("post_salary")));
		job.setWork_start_time(Integer.parseInt(request.getParameter("work_start_time")));
		job.setWork_end_time(Integer.parseInt(request.getParameter("work_end_time")));
		job.setBenefit(request.getParameter("benefit"));
		
		//모집 시작일 종료일 값 지정
		String start = request.getParameter("startdate");
		job.setStart_date(Date.valueOf(start));
		String end = request.getParameter("enddate");
		job.setEnd_date(Date.valueOf(end));
		
		job.setPost_content(request.getParameter("post_content"));
		
		dao.insertJobPost(job);
		
		request.setAttribute("result_title", "공고 등록 완료");
		request.setAttribute("result_msg", "공고 등록이 완료되었습니다.");
		request.setAttribute("result_url", request.getContextPath()+"/main/main.do");
		
		return "common/result_view.jsp";
	}

}
