package kr.job.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.apply.action.ApplyDAO;
import kr.controller.Action;
import java.util.List;
import java.util.Map;
import java.util.HashMap;

import kr.resume.dao.ResumeDAO;
import kr.resume.dao.ResumeVO;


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
        
        if(job == null) {
        	request.setAttribute("notice_msg", "존재하지 않거나 삭제된 공고입니다.");
        	request.setAttribute("notice_url", request.getContextPath() + "/job/jobList.do");
        	return "common/alert_view.jsp";
        }

        ApplyDAO applyDAO = ApplyDAO.getInstance();

        boolean applied = false;

        if(user_num != null) {

        	applied = applyDAO.checkApply(user_num, post_num);
        }

        request.setAttribute("applied", applied);
        
        request.setAttribute("job", job);
		
        
        if(user_auth != null && user_auth == 9) {
        	List<Map<String, Object>> applicantList =
        			dao.getAdminApplicantList(post_num);

        	ResumeDAO resumeDAO = ResumeDAO.getInstance();

        	Map<Long, ResumeVO> resumeMap =
        			new HashMap<Long, ResumeVO>();

        	for(Map<String, Object> applicant : applicantList) {
        		Object resumeNumObj = applicant.get("resume_num");

        		if(resumeNumObj != null) {
        			long resume_num = ((Number)resumeNumObj).longValue();

        			ResumeVO resume = resumeDAO.getResume(resume_num);

        			if(resume != null) {
        				resumeMap.put(resume_num, resume);
        			}
        		}
        	}

        	request.setAttribute("applicantList", applicantList);
        	request.setAttribute("resumeMap", resumeMap);

        	// 이 공고의 신고 내역
        	request.setAttribute(
        		"reportList",
        		dao.getAdminJobReportList(post_num)
        	);
        }
        
        
		return  "job/jobDetail.jsp";
	}

}
