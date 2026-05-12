package kr.resume.action;
 
import java.util.List;
 
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.resume.dao.ResumeDAO;
import kr.resume.dao.ResumeVO;
 
public class ResumeListAction implements Action {
 
    @Override
    public String execute(HttpServletRequest request,
            HttpServletResponse response) throws Exception {
 
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_num") == null) {
            return "redirect:/member/loginForm.do";
        }
 
        long user_num = (long) session.getAttribute("user_num");
        ResumeDAO dao = ResumeDAO.getInstance();
 
        List<ResumeVO> resumeList = dao.getResumeList(user_num);
        request.setAttribute("resumeList", resumeList);
 
        return "resume/resumeList.jsp";
    }
}
 