package kr.apply.action;

import java.sql.Date;
import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.job.action.JobDAO;
import kr.job.action.JobVO;
import kr.resume.dao.ResumeDAO;
import kr.resume.dao.ResumeVO;

public class ApplyInsertFormAction implements Action{

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		HttpSession session = request.getSession();
		Long user_num = (Long)session.getAttribute("user_num");
		Integer user_auth = (Integer)session.getAttribute("user_auth");
		Integer user_stop_type = (Integer)session.getAttribute("user_stop_type");
		long post_num = Long.parseLong(request.getParameter("post_num"));
		
		if(user_num == null) {//로그인이 되지 않은 경우
			return "redirect:/member/loginForm.do";
		}
		
		
		
		//권한이 2가 아니면
		if(user_auth == null || user_auth != 2) {
			request.setAttribute("notice_msg", "구직자만 지원할 수 있습니다.");
			request.setAttribute("notice_url", request.getContextPath()+"/job/jobDetail.do?post_num="+post_num);
			return "common/alert_view.jsp";
		}
		System.out.println("정지타입의 값은 : "+user_stop_type);
		//정지 타입이 1 이상이거나 null(즉 정지 상태라는 것)
		if(user_stop_type == null || user_stop_type > 1) {
			request.setAttribute("notice_msg", "현재 회원 정지 상태로 지원할 수 없습니다.");
			request.setAttribute("notice_url", request.getContextPath()+"/job/jobDetail.do?post_num="+post_num);
			return "common/alert_view.jsp";
		}
		
		
		//이미 해당 공고를 지원했는지 처리
		ApplyDAO applyDAO = ApplyDAO.getInstance();
		boolean check = applyDAO.checkApply(user_num, post_num);
		
		//check가 true이면 이미 해당 값이 있다 = 이미 지원한 것임
		if(check) {
			request.setAttribute("notice_msg", "동일한 공고를 다시 신청할 수 없습니다.");
			request.setAttribute("notice_url", request.getContextPath()+"/job/jobDetail.do?post_num="+post_num);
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
		
		//이제 이력서가 존재하는지 검사
		ResumeDAO resumeDAO = ResumeDAO.getInstance();
		List<ResumeVO> resumeList = resumeDAO.getResumeList(user_num);
		
		
		//등록된 이력서가 있는지 검사
		if(resumeList.isEmpty()) {
			//등록된 이력서가 없으면
			request.setAttribute("notice_msg","등록된 이력서가 없습니다.");
			request.setAttribute("notice_url",request.getContextPath()+ "/resume/resumeForm.do");

			return "common/alert_view.jsp";
		}
		
		request.setAttribute("resumeList", resumeList);
		request.setAttribute("jobVO", jobVO);
		request.setAttribute("post_num", post_num);
		
		
		//정상적으로 로그인이 된 경우
		return "apply/applyInsertForm.jsp";
	}

}
