package kr.resume.action;
 
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.resume.dao.ResumeDAO;
import kr.resume.dao.ResumeVO;
 
public class ResumeFormAction implements Action {
 
    @Override
    public String execute(HttpServletRequest request,
            HttpServletResponse response) throws Exception {
 
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_num") == null) {
            return "redirect:/member/loginForm.do";
        }
 
        // resume_num 있으면 수정, 없으면 신규 작성
        String resumeNumStr = request.getParameter("resume_num");
        if (resumeNumStr != null && !resumeNumStr.isEmpty()) {
            long resume_num = Long.parseLong(resumeNumStr);
            ResumeDAO dao = ResumeDAO.getInstance();
            ResumeVO resume = dao.getResume(resume_num);
            request.setAttribute("resume", resume);
        }
 
        return "resume/resumeForm.jsp";
    }
}
 