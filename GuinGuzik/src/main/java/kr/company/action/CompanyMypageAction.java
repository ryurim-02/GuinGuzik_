package kr.company.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.apply.action.ApplyDAO;
import kr.controller.Action;
import kr.job.action.JobDAO;
import kr.notification.action.NotificationDAO;

public class CompanyMypageAction implements Action {

    @Override
    public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_num") == null) {
            return "redirect:/company/companyLoginForm.do";
        }

        long company_num = (Long) session.getAttribute("user_num");

        CompanyDAO  companyDAO  = CompanyDAO.companyInstance();
        JobDAO      jobDAO      = JobDAO.getJobInstance();
        ApplyDAO    applyDAO    = ApplyDAO.getInstance();
        NotificationDAO notiDAO = NotificationDAO.getInstance();

        // 기업 정보
        CompanyVO company = companyDAO.getCompany(company_num);

        // 등록 공고 수
        int postCount = jobDAO.getCompanyJobCount(company_num);

        // 총 지원자 수
        int applicantCount = applyDAO.getApplicantCountByCompany(company_num);

        // 미확인 알림 수
        int alarmCount = notiDAO.getUnreadCount((int) company_num);

        // ── 세션 동기화 (DB 최신값으로 항상 갱신) ───────────────────
        if (company != null) {
            session.setAttribute("approval_status", company.getApproval_status());
            session.setAttribute("approved_once",   company.getApproved_once());
        }

        request.setAttribute("company",        company);
        request.setAttribute("postCount",      postCount);
        request.setAttribute("applicantCount", applicantCount);
        request.setAttribute("alarmCount",     alarmCount);

        return "company/companyMypage.jsp";
    }
}