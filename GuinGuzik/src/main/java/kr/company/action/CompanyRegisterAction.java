package kr.company.action;

import java.sql.Date;

import org.mindrot.jbcrypt.BCrypt;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.category.action.JobAddDAO;
import kr.category.action.JobAddVO;
import kr.controller.Action;
import kr.notification.action.NotificationDAO;
import kr.notification.action.NotificationVO;
import kr.notification.action.NotificationSocket;
import kr.util.AdminConstants;

public class CompanyRegisterAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		
		CompanyVO company = new CompanyVO();
		
		String hashedPassword = BCrypt.hashpw(request.getParameter("company_passwd"), BCrypt.gensalt());
		
		company.setCompany_id(request.getParameter("company_id"));
		company.setCompany_passwd(hashedPassword);
		company.setCompany_name(request.getParameter("company_name"));
		company.setBiz_reg_no(request.getParameter("company_biz_reg_no"));
		company.setRep_name(request.getParameter("company_rep_name"));
		company.setCeo_name(request.getParameter("company_ceo_name"));
		company.setCompany_zipcode(request.getParameter("company_zipcode"));
		company.setCompany_addr1(request.getParameter("company_addr1"));
		company.setCompany_addr2(request.getParameter("company_addr2"));
		company.setEmp_count(Integer.parseInt(request.getParameter("company_emp_count")));
		company.setNet_profit(Integer.parseInt(request.getParameter("company_net_profit")));
		company.setSales_profit(Integer.parseInt(request.getParameter("company_sales_profit")));
		
		String foundedDate = request.getParameter("company_founded_date");
		if (foundedDate != null && !foundedDate.isEmpty()) {
			company.setFounded_Date(Date.valueOf(foundedDate));
		}
		
		company.setCompany_desc(request.getParameter("company_desc"));
		
		// ── 직무 카테고리 처리 ──────────────────────────────────────
		boolean isJobEtc = "Y".equals(request.getParameter("is_job_etc"));
		String jobNumStr = request.getParameter("job_num");
		if (!isJobEtc && jobNumStr != null && !jobNumStr.trim().isEmpty()) {
			company.setJob_num(Integer.parseInt(jobNumStr));
		} else {
			company.setJob_num(101); // 기타 (job_category.job_num = 101)
		}

		// ── 지역 카테고리 처리 ──────────────────────────────────────
		String regionNumStr = request.getParameter("region_num");
		if (regionNumStr != null && !regionNumStr.trim().isEmpty()) {
			company.setRegion_num(Integer.parseInt(regionNumStr));
		}

		CompanyDAO dao = CompanyDAO.companyInstance();
		long user_num = dao.companyRegister(company); // ★ user_num 반환받기

		// ── 직무 추가 요청 처리 (기타 선택 시) ─────────────────────
		if (isJobEtc) {
			String jobAddName        = request.getParameter("job_add_name");
			String jobAddDetailsName = request.getParameter("job_add_details_name");

			if (jobAddName != null && !jobAddName.trim().isEmpty()) {
				JobAddVO jobAddVO = new JobAddVO();
				jobAddVO.setUser_num(user_num);
				jobAddVO.setJob_add_name(jobAddName.trim());
				if (jobAddDetailsName != null && !jobAddDetailsName.trim().isEmpty()) {
					jobAddVO.setJob_add_details_name(jobAddDetailsName.trim());
				}
				JobAddDAO.getInstance().insertJobAdd(jobAddVO);
				System.out.println("[CompanyRegisterAction] 직무추가요청 - 대분류: " + jobAddName
						+ ", 소분류: " + jobAddDetailsName);
			}
		}
		
		// 관리자들에게 새 기업 승인 요청 알림
		for (int adminNum : AdminConstants.ADMIN_USER_NUMS) {
			NotificationVO noti = new NotificationVO();
			noti.setReceiver_num(adminNum);
			noti.setReceiver_type("ADMIN");
			noti.setSender_num(0);
			noti.setNoti_type("ADMIN_COMPANY_APPROVAL_REQUEST");
			noti.setNoti_title("새 기업 승인 요청이 접수되었습니다.");
			noti.setNoti_content(company.getCompany_name() + " 기업의 가입 승인 요청이 접수되었습니다.");
			noti.setTarget_type("COMPANY_APPROVAL");
			noti.setTarget_num(0);
			noti.setTarget_url("/admin/adminCompanyManage.do?approval_status=대기");
			noti.setImportance("HIGH");

			NotificationDAO notiDAO = NotificationDAO.getInstance();
			notiDAO.insertNotification(noti);
			NotificationSocket.sendNotification(adminNum);
		}
		
		request.setAttribute("notice_msg", "회원 가입이 완료되었습니다.");
		request.setAttribute("notice_url", request.getContextPath() + "/company/companyMypage.do");
		
		return "common/alert_view.jsp";
	}
}