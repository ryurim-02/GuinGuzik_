package kr.admin.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.company.action.CompanyDAO;
import kr.controller.Action;
import kr.inquiry.action.InquiryDAO;
import kr.job.action.JobDAO;
import kr.member.dao.MemberDAO;

public class AdminMainAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		CompanyDAO companyDAO = CompanyDAO.companyInstance();
		MemberDAO memberDAO = MemberDAO.getInstance();
		JobDAO jobDAO = JobDAO.getJobInstance();
		InquiryDAO inquiryDAO = InquiryDAO.getInstance();

		// 승인 완료 + 활성 기업 수
		int activeCompanyCount = companyDAO.getAdminCompanyCount(
				null, null, "승인", "활성");

		// 활성 구직자 수
		int activeMemberCount = memberDAO.getAdminMemberCount(
				null, null, "활성");

		// 가입 신청 대기 기업 수
		int pendingCompanyCount = companyDAO.getAdminCompanyCount(
				null, null, "대기", "전체");

		// 정지 회원 수
		int stoppedMemberCount = memberDAO.getAdminMemberCount(
				null, null, "정지");

		// 반려 기업 수
		int rejectedCompanyCount = companyDAO.getAdminCompanyCount(
				null, null, "반려", "전체");

		// 공고 관련 수
		int todayJobPostCount = jobDAO.getTodayJobPostCount();
		int totalJobPostCount = jobDAO.getTotalJobPostCount();
		int deletedJobPostCount = jobDAO.getDeletedJobPostCount();
		int pendingJobReportCount = jobDAO.getPendingJobReportCount();

		// 미답변 문의 수
		int unansweredInquiryCount = inquiryDAO.getUnansweredInquiryCount();

		// 최근 가입 회원/기업 목록
		List<AdminMainVO> recentJoinList = memberDAO.getRecentJoinList();

		request.setAttribute("activeCompanyCount", activeCompanyCount);
		request.setAttribute("activeMemberCount", activeMemberCount);
		request.setAttribute("pendingCompanyCount", pendingCompanyCount);
		request.setAttribute("stoppedMemberCount", stoppedMemberCount);
		request.setAttribute("rejectedCompanyCount", rejectedCompanyCount);

		request.setAttribute("todayJobPostCount", todayJobPostCount);
		request.setAttribute("totalJobPostCount", totalJobPostCount);
		request.setAttribute("deletedJobPostCount", deletedJobPostCount);
		request.setAttribute("pendingJobReportCount", pendingJobReportCount);

		request.setAttribute("unansweredInquiryCount", unansweredInquiryCount);
		request.setAttribute("recentJoinList", recentJoinList);

		request.setAttribute("activeMenu", "dashboard");

		return "admin/adminMain.jsp";
	}
}