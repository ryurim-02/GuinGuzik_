package kr.admin.action;

import java.net.URLEncoder;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import kr.company.action.CompanyDAO;
import kr.controller.Action;

public class AdminCompanyStatusAction implements Action{

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		long company_num = Long.parseLong(request.getParameter("company_num"));
		String status_type = request.getParameter("status_type");

		String company_status = request.getParameter("company_status");
		if(company_status == null || company_status.equals("")) {
			company_status = "전체";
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

		if("stop30".equals(status_type)) {
			dao.stopCompany30Days(company_num);

		}else if("stopPermanent".equals(status_type)) {
			dao.stopCompanyPermanent(company_num);

		}else if("releaseStop".equals(status_type)) {
			dao.releaseCompanyStop(company_num);

		}else if("withdraw".equals(status_type)) {
			dao.withdrawCompany(company_num);
		}

		String encodedApprovalStatus = URLEncoder.encode("승인", "UTF-8");
		String encodedCompanyStatus = URLEncoder.encode(company_status, "UTF-8");
		String encodedKeyfield = URLEncoder.encode(keyfield, "UTF-8");
		String encodedKeyword = URLEncoder.encode(keyword, "UTF-8");

		return "redirect:/admin/adminCompanyManage.do?approval_status="
				+ encodedApprovalStatus
				+ "&company_status="
				+ encodedCompanyStatus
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