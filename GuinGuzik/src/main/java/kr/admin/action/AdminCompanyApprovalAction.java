package kr.admin.action;

import java.net.URLEncoder;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import kr.company.action.CompanyDAO;
import kr.controller.Action;

public class AdminCompanyApprovalAction implements Action{

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		long company_num = Long.parseLong(request.getParameter("company_num"));
		String approval_status = request.getParameter("approval_status");

		String reject_reason = request.getParameter("reject_reason");
		if(reject_reason == null) {
			reject_reason = "";
		}

		String pageNum = request.getParameter("pageNum");
		if(pageNum == null || pageNum.equals("")) {
			pageNum = "1";
		}

		String keyfield = request.getParameter("keyfield");
		if(keyfield == null) {
			keyfield = "";
		}

		String keyword = request.getParameter("keyword");
		if(keyword == null) {
			keyword = "";
		}

		String scrollY = request.getParameter("scrollY");
		if(scrollY == null || scrollY.equals("")) {
			scrollY = "0";
		}

		CompanyDAO dao = CompanyDAO.companyInstance();

		int updateCount = dao.getPendingCompanyUpdateCount(company_num);

		if("승인".equals(approval_status)) {
			if(updateCount > 0) {
				dao.approveCompanyUpdate(company_num);
			}else {
				dao.updateApprovalStatus(company_num, "승인");
			}
		}else if("반려".equals(approval_status)) {
			if(updateCount > 0) {
				dao.rejectCompanyUpdate(company_num, reject_reason);
			}else {
				dao.updateApprovalStatus(company_num, "반려");
			}
		}

		String encodedApprovalStatus = URLEncoder.encode("대기", "UTF-8");
		String encodedKeyfield = URLEncoder.encode(keyfield, "UTF-8");
		String encodedKeyword = URLEncoder.encode(keyword, "UTF-8");

		return "redirect:/admin/adminCompanyManage.do?approval_status="
				+ encodedApprovalStatus
				+ "&pageNum="
				+ pageNum
				+ "&keyfield="
				+ encodedKeyfield
				+ "&keyword="
				+ encodedKeyword
				+ "&scrollY="
				+ scrollY;
	}
}