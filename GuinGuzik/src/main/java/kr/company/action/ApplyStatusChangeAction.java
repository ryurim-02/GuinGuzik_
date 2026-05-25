package kr.company.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.apply.action.ApplyDAO;
import kr.controller.Action;

public class ApplyStatusChangeAction implements Action {

    @Override
    public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_num") == null) {
            return "redirect:/company/companyLoginForm.do";
        }

        long apply_num    = Long.parseLong(request.getParameter("apply_num"));
        String new_status = request.getParameter("apply_status");

        ApplyDAO dao = ApplyDAO.getInstance();

        // 현재 상태 조회
        String current = dao.getApplyStatus(apply_num);

        // 규칙 검증: PASSED/FAILED는 REVIEWING일 때만 가능
        if (("PASSED".equals(new_status) || "FAILED".equals(new_status))
                && !"REVIEWING".equals(current)) {
            request.setAttribute("notice_msg", "검토중 상태일 때만 합격/불합격 처리가 가능합니다.");
            request.setAttribute("notice_url",
                request.getContextPath() + "/apply/applyList.do");
            return "common/alert_view.jsp";
        }

        // APPLIED로 되돌리기는 막기
        if ("APPLIED".equals(new_status)) {
            request.setAttribute("notice_msg", "지원완료 상태로는 변경할 수 없습니다.");
            request.setAttribute("notice_url",
                request.getContextPath() + "/apply/applyList.do");
            return "common/alert_view.jsp";
        }

        dao.updateApplyStatus(apply_num, new_status);

        return "redirect:/apply/applyList.do";
    }
}