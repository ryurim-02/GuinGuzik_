package kr.company.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

/**
 * 기업 마이페이지 접근 권한 체크 유틸
 *
 * approval_status / approved_once 조합별 접근 범위:
 *
 *  대기  / N  → 기업 홈만 접근 가능
 *  반려  / N  → 기업 홈 + 정보수정만 가능
 *  승인  / Y  → 모든 기능 가능
 *  반려  / Y  → 공고등록 제외 모든 기능 가능
 */
public class CompanyAuthUtil {

    /** 세션에서 approval_status 반환 (없으면 "") */
    public static String getApprovalStatus(HttpSession session) {
        Object v = session.getAttribute("approval_status");
        return v != null ? v.toString() : "";
    }

    /** 세션에서 approved_once 반환 (없으면 "N") */
    public static String getApprovedOnce(HttpSession session) {
        Object v = session.getAttribute("approved_once");
        return v != null ? v.toString() : "N";
    }

    /**
     * 승인/Y 또는 반려/Y 여부 (공고등록 제외 일반 기능 접근 가능 여부)
     * ApplicantList, UserSearch, InquiryList, UserDetail 등에 사용
     */
    public static boolean canAccessGeneral(HttpSession session) {
        String approval     = getApprovalStatus(session);
        String approvedOnce = getApprovedOnce(session);
        // 승인/Y  또는  반려/Y  또는  대기/Y (승인→수정요청 후 대기 상태)
        return ("승인".equals(approval) && "Y".equals(approvedOnce))
            || ("반려".equals(approval) && "Y".equals(approvedOnce))
            || ("대기".equals(approval) && "Y".equals(approvedOnce));
    }

    /**
     * 공고등록 접근 가능 여부 (승인/Y 만)
     */
    public static boolean canPostJob(HttpSession session) {
        String approval     = getApprovalStatus(session);
        String approvedOnce = getApprovedOnce(session);
        return "승인".equals(approval) && "Y".equals(approvedOnce);
    }

    /**
     * 정보수정 접근 가능 여부
     *  - 반려/N : 가능 (company_profile 직접 수정)
     *  - 승인/Y : 가능 (company_profile_update 경유)
     */
    public static boolean canModify(HttpSession session) {
        String approval     = getApprovalStatus(session);
        String approvedOnce = getApprovedOnce(session);
        // 반려/N: 최초 반려 → 직접 수정 가능
        // 승인/Y: 승인 상태 → 수정요청 가능
        // 대기/Y: 수정요청 검토 중 → 수정 불가
        return ("반려".equals(approval) && "N".equals(approvedOnce))
            || ("승인".equals(approval) && "Y".equals(approvedOnce));
    }

    /**
     * 접근 불가 시 공통 처리 — alert 후 기업홈으로 리다이렉트
     */
    public static String denyAccess(HttpServletRequest request) {
        request.setAttribute("notice_msg", "현재 접근할 수 없는 메뉴입니다.");
        request.setAttribute("notice_url", request.getContextPath() + "/company/companyMypage.do");
        return "common/alert_view.jsp";
    }
}