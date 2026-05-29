package kr.company.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;

import java.sql.Date;

public class CompanyModifyAction implements Action {

    @Override
    public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_num") == null) {
            return "redirect:/company/companyLoginForm.do";
        }

        long company_num = (Long) session.getAttribute("user_num");

        // 정보수정 접근 가능 여부 체크 (반려/N 또는 승인/Y 만)
        if (!CompanyAuthUtil.canModify(session)) {
            return CompanyAuthUtil.denyAccess(request);
        }

        CompanyDAO dao = CompanyDAO.companyInstance();
        CompanyVO current = dao.getCompany(company_num);

        if (current == null) {
            return "redirect:/company/companyLoginForm.do";
        }

        // 파라미터 수집
        CompanyVO vo = new CompanyVO();
        vo.setUser_num(company_num);
        vo.setCompany_name(request.getParameter("company_name"));
        vo.setBiz_reg_no(request.getParameter("biz_reg_no"));
        vo.setCeo_name(request.getParameter("ceo_name"));
        vo.setRep_name(request.getParameter("rep_name"));
        vo.setCompany_zipcode(request.getParameter("company_zipcode"));
        vo.setCompany_addr1(request.getParameter("company_addr1"));
        vo.setCompany_addr2(request.getParameter("company_addr2"));
        vo.setCompany_desc(request.getParameter("company_desc"));

        String empStr = request.getParameter("emp_count");
        vo.setEmp_count(empStr != null && !empStr.isEmpty() ? Integer.parseInt(empStr) : 0);

        String netStr = request.getParameter("net_profit");
        vo.setNet_profit(netStr != null && !netStr.isEmpty() ? Long.parseLong(netStr) : 0L);

        String salesStr = request.getParameter("sales_profit");
        vo.setSales_profit(salesStr != null && !salesStr.isEmpty() ? Long.parseLong(salesStr) : 0L);

        String foundedStr = request.getParameter("founded_date");
        vo.setFounded_Date(foundedStr != null && !foundedStr.isEmpty() ? Date.valueOf(foundedStr) : null);

        String jobStr = request.getParameter("job_num");
        vo.setJob_num(jobStr != null && !jobStr.isEmpty() ? Integer.parseInt(jobStr) : 0);

        String regionStr = request.getParameter("region_num");
        vo.setRegion_num(regionStr != null && !regionStr.isEmpty() ? Integer.parseInt(regionStr) : 0);

        String approval   = current.getApproval_status();
        String approvedOnce = current.getApproved_once();

        // ── 케이스 1: 최초 반려 상태 → 바로 company_profile 수정 + 대기로 변경
        if ("반려".equals(approval) && "N".equals(approvedOnce)) {
            dao.updateCompany(vo);
            request.setAttribute("notice_msg", "정보가 수정되었습니다. 관리자 승인 후 이용 가능합니다.");
            request.setAttribute("notice_url", request.getContextPath() + "/company/companyMypage.do");
            return "common/alert_view.jsp";
        }

        // ── 케이스 2: 승인된 기업 → company_profile_update에 저장 + 대기로 변경
        if ("승인".equals(approval) && "Y".equals(approvedOnce)) {
            dao.requestCompanyUpdate(vo);
            request.setAttribute("notice_msg", "수정 요청이 접수되었습니다. 관리자 검토 후 반영됩니다.");
            request.setAttribute("notice_url", request.getContextPath() + "/company/companyMypage.do");
            return "common/alert_view.jsp";
        }

        // 그 외 (대기 중 등) 수정 불가
        request.setAttribute("notice_msg", "현재 수정이 불가능한 상태입니다.");
        request.setAttribute("notice_url", request.getContextPath() + "/company/companyMypage.do");
        return "common/alert_view.jsp";
    }
}