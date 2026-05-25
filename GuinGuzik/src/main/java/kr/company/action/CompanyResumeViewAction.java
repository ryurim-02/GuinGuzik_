package kr.company.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.apply.action.ApplyDAO;
import kr.controller.Action;
import kr.resume.dao.ResumeDAO;
import kr.resume.dao.ResumeVO;

public class CompanyResumeViewAction implements Action {

    @Override
    public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_num") == null) {
            return "redirect:/company/companyLoginForm.do";
        }

        long resume_num = Long.parseLong(request.getParameter("resume_num"));
        long apply_num  = Long.parseLong(request.getParameter("apply_num"));

        ResumeDAO resumeDAO = ResumeDAO.getInstance();
        ApplyDAO  applyDAO  = ApplyDAO.getInstance();

        // 이력서 조회
        ResumeVO resume = resumeDAO.getResume(resume_num);
        if (resume == null) {
            request.setAttribute("notice_msg", "존재하지 않는 이력서입니다.");
            request.setAttribute("notice_url",
                request.getContextPath() + "/apply/applyList.do");
            return "common/alert_view.jsp";
        }

        // 열람 시 APPLIED → REVIEWING + is_read = Y 자동 변경
        applyDAO.markAsReviewing(apply_num);

        request.setAttribute("resume", resume);
        request.setAttribute("apply_num", apply_num);

        return "company/companyResumeView.jsp";
    }
}