package kr.admin.action;

import java.net.URLEncoder;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import kr.company.action.CompanyDAO;
import kr.company.action.CompanyVO;
import kr.controller.Action;
import kr.notification.action.NotificationDAO;
import kr.notification.action.NotificationVO;
import kr.notification.action.NotificationSocket;

public class AdminCompanyApprovalAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		long company_num = Long.parseLong(request.getParameter("company_num"));
		String approval_status = request.getParameter("approval_status");

		String reject_reason = request.getParameter("reject_reason");
		if (reject_reason == null) {
			reject_reason = "";
		}

		String pageNum = request.getParameter("pageNum");
		if (pageNum == null || pageNum.equals("")) {
			pageNum = "1";
		}

		String keyfield = request.getParameter("keyfield");
		if (keyfield == null) {
			keyfield = "";
		}

		String keyword = request.getParameter("keyword");
		if (keyword == null) {
			keyword = "";
		}

		String scrollY = request.getParameter("scrollY");
		if (scrollY == null || scrollY.equals("")) {
			scrollY = "0";
		}

		CompanyDAO dao = CompanyDAO.companyInstance();

		CompanyVO company = dao.getCompany(company_num);
		String companyName = company != null ? company.getCompany_name() : "기업";

		int updateCount = dao.getPendingCompanyUpdateCount(company_num);

		if ("승인".equals(approval_status)) {
			if (updateCount > 0) {
				dao.approveCompanyUpdate(company_num);

				insertCompanyNotification(
					company_num,
					"COMPANY_UPDATE_APPROVED",
					"기업정보 수정이 승인되었습니다.",
					companyName + "의 기업정보 수정 요청이 승인되었습니다."
				);

			} else {
				dao.updateApprovalStatus(company_num, "승인");

				insertCompanyNotification(
					company_num,
					"COMPANY_APPROVED",
					"기업 승인이 완료되었습니다.",
					companyName + "의 기업 회원 가입 승인이 완료되었습니다."
				);
			}

		} else if ("반려".equals(approval_status)) {
			if (updateCount > 0) {
				dao.rejectCompanyUpdate(company_num, reject_reason);

				insertCompanyNotification(
					company_num,
					"COMPANY_UPDATE_REJECTED",
					"기업정보 수정이 반려되었습니다.",
					reject_reason.equals("") ? "기업정보 수정 요청이 반려되었습니다." : reject_reason
				);

			} else {
				dao.updateApprovalStatus(company_num, "반려");

				insertCompanyNotification(
					company_num,
					"COMPANY_REJECTED",
					"기업 승인이 반려되었습니다.",
					reject_reason.equals("") ? "기업 회원 가입 승인이 반려되었습니다." : reject_reason
				);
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

	private void insertCompanyNotification(long company_num, String notiType, String title, String content) throws Exception {
		NotificationVO noti = new NotificationVO();

		noti.setReceiver_num((int) company_num);
		noti.setReceiver_type("COMPANY");
		noti.setSender_num(0);
		noti.setNoti_type(notiType);
		noti.setNoti_title(title);
		noti.setNoti_content(content);
		noti.setTarget_type("COMPANY");
		noti.setTarget_num((int) company_num);
		noti.setTarget_url("/company/companyMypage.do");
		noti.setImportance("HIGH");

		NotificationDAO notiDAO = NotificationDAO.getInstance();
		notiDAO.insertNotification(noti);
		NotificationSocket.sendNotification((int) company_num);
	}
}