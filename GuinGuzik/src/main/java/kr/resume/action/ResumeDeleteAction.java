package kr.resume.action;
 
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.resume.dao.ResumeDAO;
 
public class ResumeDeleteAction implements Action {
 
    @Override
    public String execute(HttpServletRequest request,
            HttpServletResponse response) throws Exception {
 
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_num") == null) {
            return "redirect:/member/loginForm.do";
        }
 
        long user_num   = (long) session.getAttribute("user_num");
        long resume_num = Long.parseLong(request.getParameter("resume_num"));
 
        ResumeDAO dao = ResumeDAO.getInstance();
        dao.deleteResume(resume_num, user_num);
 
        return "redirect:/resume/resumeList.do";
    }
}
 