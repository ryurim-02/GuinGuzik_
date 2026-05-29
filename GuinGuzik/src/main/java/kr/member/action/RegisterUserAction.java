package kr.member.action;
 
import org.mindrot.jbcrypt.BCrypt;
 
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.category.action.JobAddDAO;
import kr.category.action.JobAddVO;
import kr.controller.Action;
import kr.member.dao.MemberDAO;
import kr.member.dao.MemberVO;
 
public class RegisterUserAction implements Action {
 
	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {
 
		MemberVO member = new MemberVO();
 
		member.setUser_id(request.getParameter("user_id"));
		member.setUser_name(request.getParameter("user_name"));
		member.setUser_phone(request.getParameter("user_phone"));
		member.setUser_email(request.getParameter("user_email"));
		member.setUser_zipcode(request.getParameter("user_zipcode"));
		member.setUser_addr1(request.getParameter("user_addr1"));
		member.setUser_addr2(request.getParameter("user_addr2"));
		member.setUser_birth_dt(request.getParameter("user_birth_dt"));
 
		// ── 직무 카테고리 처리 ──────────────────────────────────────
		// 기타 여부는 is_job_etc=Y 파라미터로 판별 (job_num=101이 전송되더라도 확실히 구분)
		boolean isJobEtc = "Y".equals(request.getParameter("is_job_etc"));
		String jobNumStr = request.getParameter("job_num");
		if (!isJobEtc && jobNumStr != null && !jobNumStr.trim().isEmpty()) {
			member.setJob_num(Integer.parseInt(jobNumStr));
		} else {
			member.setJob_num(101); // 기타 (job_category.job_num = 101)
		}

		// 지역 카테고리
		String regionNum = request.getParameter("region_num");
		if (regionNum != null && !regionNum.trim().isEmpty())
			member.setRegion_num(Integer.parseInt(regionNum));
 
		// 비밀번호 BCrypt 해시
		String hashedPassword = BCrypt.hashpw(
				request.getParameter("user_passwd"),
				BCrypt.gensalt());
		member.setUser_passwd(hashedPassword);
 
		System.out.println("[RegisterUserAction] 아이디  : " + member.getUser_id());
		System.out.println("[RegisterUserAction] 이름    : " + member.getUser_name());
		System.out.println("[RegisterUserAction] job_num : " + member.getJob_num());
		System.out.println("[RegisterUserAction] reg_num : " + member.getRegion_num());
 
		MemberDAO dao = MemberDAO.getInstance();
		long user_num = dao.insertMember(member); // ★ user_num 반환받기
 
		// ── 직무 추가 요청 처리 (기타 선택 시) ─────────────────────
		if (isJobEtc) {
			String jobAddName        = request.getParameter("job_add_name");        // 대분류
			String jobAddDetailsName = request.getParameter("job_add_details_name"); // 소분류 (null 가능)

			if (jobAddName != null && !jobAddName.trim().isEmpty()) {
				JobAddVO jobAddVO = new JobAddVO();
				jobAddVO.setUser_num(user_num);
				jobAddVO.setJob_add_name(jobAddName.trim());
				// 소분류: 입력했으면 저장, 없으면 null
				if (jobAddDetailsName != null && !jobAddDetailsName.trim().isEmpty()) {
					jobAddVO.setJob_add_details_name(jobAddDetailsName.trim());
				}
				JobAddDAO.getInstance().insertJobAdd(jobAddVO);
				System.out.println("[RegisterUserAction] 직무추가요청 - 대분류: " + jobAddName
						+ ", 소분류: " + jobAddDetailsName);
			}
		}

		request.setAttribute("result_title", "회원 가입 완료");
		request.setAttribute("result_msg",   "회원 가입이 완료되었습니다.");
		request.setAttribute("result_url",   request.getContextPath() + "/main/main.do");
 
		return "common/result_view.jsp";
	}
}
