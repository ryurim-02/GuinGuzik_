package kr.resume.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.category.action.CategoryDAO;
import kr.category.action.CategoryVO;
import kr.controller.Action;
import kr.resume.dao.ResumeDAO;
import kr.resume.dao.ResumeVO;
import kr.resume.dao.ExperienceVO;
import kr.util.DBUtil;

import java.sql.Connection;
import java.sql.Date;
import java.util.List;

public class ResumeSaveAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		System.out.println("=== ResumeSaveAction START (트랜잭션) ===");

		HttpSession session = request.getSession();
		Long user_num = (Long) session.getAttribute("user_num");
		if (user_num == null) {
			return "redirect:/member/loginForm.do";
		}

		ResumeVO vo = new ResumeVO();
		vo.setResume_title(request.getParameter("resume_title"));
		vo.setResume_introduce(request.getParameter("resume_introduce"));
		vo.setResume_education(request.getParameter("resume_education"));
		vo.setResume_skill(request.getParameter("resume_skill"));
		vo.setJob_num(Integer.parseInt(request.getParameter("job_num")));
		vo.setIs_opened(request.getParameter("is_opened"));
		vo.setUser_num(user_num);
		
		System.out.println(vo);
		
		ResumeDAO dao = ResumeDAO.getInstance();
		dao.insertResume(vo);
		

		return "redirect:/resume/resumeList.do";
	}
}