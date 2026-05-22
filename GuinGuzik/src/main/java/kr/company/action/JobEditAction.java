package kr.company.action;

import java.sql.Date;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.job.action.JobDAO;
import kr.job.action.JobVO;
import kr.util.StringUtil;

public class JobEditAction implements Action{

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		HttpSession session = request.getSession();
        Long user_num     = (Long)    session.getAttribute("user_num");
        Integer user_auth = (Integer) session.getAttribute("user_auth");
 
        if (user_num == null) {
            return "redirect:/company/companyLoginForm.do";
        }
        if (user_auth != 3) {
            return "common/accessDenied.jsp";
        }

 
        JobVO job = new JobVO();
        job.setPost_num(Long.parseLong(request.getParameter("post_num")));
        job.setCompany_num(user_num);  // 세션값 사용 (폼 위조 방지)
        job.setPost_title(StringUtil.useBrNoHtml(request.getParameter("post_title")));
        job.setJob_num(Integer.parseInt(request.getParameter("job_num")));
        job.setRegion_num(Integer.parseInt(request.getParameter("region_num")));
        job.setContract(request.getParameter("contract"));
        job.setPost_salary(Long.parseLong(request.getParameter("post_salary")));
        job.setWork_start_time(Integer.parseInt(request.getParameter("work_start_time")));
        job.setWork_end_time(Integer.parseInt(request.getParameter("work_end_time")));
        job.setBenefit(request.getParameter("benefit"));
        job.setStart_date(Date.valueOf(request.getParameter("startdate")));
        job.setEnd_date(Date.valueOf(request.getParameter("enddate")));
        job.setPost_content(request.getParameter("post_content"));
 
        JobDAO dao = JobDAO.getJobInstance();
        dao.updateCompanyJob(job);
 
        request.setAttribute("notice_msg", "공고가 수정되었습니다.");
        request.setAttribute("notice_url", request.getContextPath() + "/company/jobManageList.do");
 
        return "common/alert_view.jsp";
	}

}
