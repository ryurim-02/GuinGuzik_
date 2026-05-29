package kr.company.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.apply.action.ApplyDAO;
import kr.apply.action.ApplyVO;
import kr.controller.Action;
import kr.notification.action.NotificationDAO;
import kr.notification.action.NotificationSocket;
import kr.notification.action.NotificationVO;

public class ApplyStatusChangeAction implements Action {

    @Override
    public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_num") == null) {
            return "redirect:/company/companyLoginForm.do";
        }

        long company_num = (Long) session.getAttribute("user_num");

        long apply_num = Long.parseLong(request.getParameter("apply_num"));
        String new_status = request.getParameter("apply_status");

        ApplyDAO dao = ApplyDAO.getInstance();

        String current = dao.getApplyStatus(apply_num);

        if (("PASSED".equals(new_status) || "FAILED".equals(new_status))
                && !"REVIEWING".equals(current)) {
            request.setAttribute("notice_msg", "검토중 상태일 때만 합격/불합격 처리가 가능합니다.");
            request.setAttribute("notice_url",
                    request.getContextPath() + "/apply/applyList.do");
            return "common/alert_view.jsp";
        }

        if ("APPLIED".equals(new_status)) {
            request.setAttribute("notice_msg", "지원완료 상태로는 변경할 수 없습니다.");
            request.setAttribute("notice_url",
                    request.getContextPath() + "/apply/applyList.do");
            return "common/alert_view.jsp";
        }

        dao.updateApplyStatus(apply_num, new_status);

        if ("PASSED".equals(new_status) || "FAILED".equals(new_status)) {
            ApplyVO apply = dao.getApplyInfoForNotification(apply_num);

            if (apply != null) {
                String statusText = "PASSED".equals(new_status) ? "합격" : "불합격";

                NotificationVO noti = new NotificationVO();
                noti.setReceiver_num((int) apply.getUser_num());
                noti.setReceiver_type("USER");
                noti.setSender_num((int) company_num);
                noti.setNoti_type("APPLY_RESULT");
                noti.setNoti_title("지원 결과가 변경되었습니다.");
                noti.setNoti_content("'" + apply.getPost_title() + "' 공고의 지원 결과가 [" + statusText + "] 처리되었습니다.");
                noti.setTarget_type("JOB_APPLY");
                noti.setTarget_num((int) apply.getApply_num());
                noti.setTarget_url("/jobseeker/applicationList.do");
                noti.setImportance("HIGH");

                NotificationDAO notiDAO = NotificationDAO.getInstance();
                notiDAO.insertNotification(noti);

                NotificationSocket.sendNotification((int) apply.getUser_num());
            }
        }

        return "redirect:/apply/applyList.do";
    }
}