package kr.apply.action;

import java.sql.Date;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.job.action.JobDAO;
import kr.job.action.JobVO;
import kr.resume.dao.ResumeDAO;

public class ApplyInsertAction implements Action{

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		HttpSession session = request.getSession();
		Long user_num = 
				(Long)session.getAttribute("user_num");
		if(user_num==null) {//로그인이 되지 않은 경우
			return "redirect:/member/loginForm.do";
		}

		long post_num = Long.parseLong(request.getParameter("post_num"));
		long resume_num = Long.parseLong(request.getParameter("resume_num"));


		//로그인 된 경우
		ResumeDAO resumeDAO = ResumeDAO.getInstance();
		boolean check = resumeDAO.checkResumeOwner(resume_num, user_num);
		if(!check) {
			request.setAttribute("notice_msg", "비정상적 접근");
			request.setAttribute("notice_url", request.getContextPath()+"/job/jobDetail.do?post_num="+post_num);
			return "common/alert_view.jsp";
		}

		ApplyDAO applyDAO = ApplyDAO.getInstance();

		boolean applyCheck =
				applyDAO.checkApply(user_num, post_num);

		if(applyCheck) {
			request.setAttribute("notice_msg", "이미 지원한 공고입니다.");
			request.setAttribute("notice_url",
					request.getContextPath()
					+ "/job/jobDetail.do?post_num=" + post_num);

			return "common/alert_view.jsp";
		}

		//공고가 마감인지 체크
		JobDAO jobDAO = JobDAO.getJobInstance();
		JobVO jobVO = jobDAO.jobdetail(post_num);

		if(jobVO == null) {
			request.setAttribute("notice_msg", "존재하지 않은 공고 입니다.");
			request.setAttribute("notice_url", request.getContextPath()+"/job/jobDetail.do?post_num="+post_num);
			return "common/alert_view.jsp";
		}

		//공고 스테이터스가 "APPROVED" 게시중 이 아닌것은 예외로 보냄
		if(!"APPROVED".equals(jobVO.getPost_status())) {
			request.setAttribute("notice_msg", "모집 마감된 공고 입니다.");
			request.setAttribute("notice_url", request.getContextPath()+"/job/jobDetail.do?post_num="+post_num);
			return "common/alert_view.jsp";
		}
		//공고의 모집 종료일이 오늘 날짜보다 이전인경우
		Date today = new Date(System.currentTimeMillis());
		if(today.after(jobVO.getEnd_date())) {
			request.setAttribute("notice_msg", "모집 마감된 공고 입니다.");
			request.setAttribute("notice_url", request.getContextPath()+"/job/jobDetail.do?post_num="+post_num);
			return "common/alert_view.jsp";
		}
		ApplyVO applyVO = new ApplyVO();
		applyVO.setPost_num(post_num);
		applyVO.setUser_num(user_num);
		applyVO.setResume_num(resume_num);

		applyDAO.insertApply(applyVO);
		request.setAttribute("notice_msg", "지원 접수 완료");
		request.setAttribute("notice_url", request.getContextPath()+"/company/jobList.do");
		return "common/alert_view.jsp";
	}

}
