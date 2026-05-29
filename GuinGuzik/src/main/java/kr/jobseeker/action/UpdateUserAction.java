package kr.jobseeker.action;

import org.mindrot.jbcrypt.BCrypt;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.category.action.JobAddDAO;
import kr.category.action.JobAddVO;
import kr.controller.Action;
import kr.member.dao.MemberDAO;
import kr.member.dao.MemberVO;

public class UpdateUserAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		HttpSession session = request.getSession(false);
		if (session == null || session.getAttribute("user_num") == null) {
			return "redirect:/member/loginForm.do";
		}

		long user_num = (long) session.getAttribute("user_num");
		MemberDAO dao = MemberDAO.getInstance();

		// ── 기본 정보 수정
		MemberVO vo = new MemberVO();
		vo.setUser_num(user_num);
		vo.setUser_name(request.getParameter("user_name"));
		vo.setUser_email(request.getParameter("user_email"));
		vo.setUser_phone(request.getParameter("user_phone"));
		// 생년월일: input type=date → yyyy-MM-dd, DB는 YYYYMMDD(8자리)로 변환
		String birthDt = request.getParameter("user_birth_dt");
		if (birthDt != null && birthDt.contains("-")) {
			birthDt = birthDt.replace("-", ""); // 2000-05-20 → 20000520
		}
		vo.setUser_birth_dt(birthDt);
		vo.setUser_zipcode(request.getParameter("user_zipcode"));
		vo.setUser_addr1(request.getParameter("user_addr1"));
		vo.setUser_addr2(request.getParameter("user_addr2"));

		String gender = request.getParameter("user_gender_cd");
		if (gender != null && !gender.trim().isEmpty()) {
			vo.setUser_gender_cd(gender.charAt(0));
		}

		// ── 직무 카테고리 처리 ──────────────────────────────────────
		boolean isJobEtc = "Y".equals(request.getParameter("is_job_etc"));
		String jobNum = request.getParameter("job_num");
		if (!isJobEtc && jobNum != null && !jobNum.trim().isEmpty()) {
			vo.setJob_num(Integer.parseInt(jobNum));
		} else {
			vo.setJob_num(101); // 기타 (job_category.job_num = 101)
		}

		// 지역 카테고리
		String regionNum = request.getParameter("region_num");
		if (regionNum != null && !regionNum.trim().isEmpty()) vo.setRegion_num(Integer.parseInt(regionNum));

		int result = dao.updateUser(vo);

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
			}
		}

		// ── 비밀번호 변경 (입력한 경우만)
		String newPw  = request.getParameter("new_passwd");
		String newPw2 = request.getParameter("new_passwd_confirm");

		if (newPw != null && !newPw.trim().isEmpty()) {
			if (newPw.equals(newPw2)) {
				String hashed = BCrypt.hashpw(newPw, BCrypt.gensalt());
				dao.updatePassword(hashed, user_num);
			}
		}

		if (result > 0) {
			session.setAttribute("user_name", vo.getUser_name());
			return "redirect:/myPage/JobSeekerMyPage.do";
		} else {
			request.setAttribute("error_msg", "회원정보 수정에 실패했습니다.");
			return "redirect:/jobseeker/updateUserForm.do";
		}
	}
}