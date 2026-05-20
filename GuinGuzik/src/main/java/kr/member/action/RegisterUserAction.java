package kr.member.action;
 
import org.mindrot.jbcrypt.BCrypt;
 
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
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
 
		// 직무·지역 카테고리 (소분류 번호)
		String jobNum    = request.getParameter("job_num");
		String regionNum = request.getParameter("region_num");
		if (jobNum    != null && !jobNum.trim().isEmpty())    member.setJob_num(Integer.parseInt(jobNum));
		if (regionNum != null && !regionNum.trim().isEmpty()) member.setRegion_num(Integer.parseInt(regionNum));
 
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
		dao.insertMember(member);
 
		request.setAttribute("result_title", "회원 가입 완료");
		request.setAttribute("result_msg",   "회원 가입이 완료되었습니다.");
		request.setAttribute("result_url",   request.getContextPath() + "/main/main.do");
 
		return "common/result_view.jsp";
	}
}