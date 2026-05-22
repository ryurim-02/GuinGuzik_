package kr.company.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.job.action.JobDAO;

public class JobStatusChangeAction implements Action {

    @Override
    public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
        HttpSession session = request.getSession();
        Long user_num     = (Long)    session.getAttribute("user_num");
        Integer user_auth = (Integer) session.getAttribute("user_auth");

        if (user_num == null || user_auth != 3) {
            return "redirect:/company/companyLoginForm.do";
        }

        String postNumStr = request.getParameter("post_num");
        String action     = request.getParameter("action"); // "open" | "close"

        if (postNumStr == null || action == null) {
            return "redirect:/company/companyMyJobList.do";
        }

        long post_num = Long.parseLong(postNumStr);
        JobDAO dao = JobDAO.getJobInstance();

        if ("open".equals(action)) {
            String result = dao.openCompanyJob(post_num, user_num);

            if ("OUT_OF_PERIOD".equals(result)) {
                request.setAttribute("notice_msg", "모집 기간이 아닙니다.\n모집 시작일~종료일 사이에만 게시할 수 있습니다.");
                request.setAttribute("notice_url",
                        request.getContextPath() + "/company/companyMyJobList.do");
                return "common/alert_view.jsp";
            }

        } else if ("close".equals(action)) {
            dao.closeCompanyJob(post_num, user_num);
        }

        return "redirect:/company/jobManageList.do";
    }
}