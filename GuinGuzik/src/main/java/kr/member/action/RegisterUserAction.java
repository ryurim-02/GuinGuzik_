package kr.member.action;

import org.mindrot.jbcrypt.BCrypt;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;
import kr.member.dao.MemberDAO;
import kr.member.dao.MemberVO;

public class RegisterUserAction implements Action{

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
		//자바빈(DTO) 생성
		MemberVO member = new MemberVO();
		member.setUser_id(request.getParameter("user_id"));
		member.setUser_name(request.getParameter("user_name"));
		
		System.out.println("아이디 : " + member.getUser_id());
		System.out.println("이름 : " + member.getUser_name());
		/*
		 * 단방향 해시(hash)를 사용한 것이 표준.
		 * 핵심은 복호화가 불가능한 방식
		 * 
		 * 단방향 예시 : 입력값 -> 고정된 길의 문자열로 변환,
		 *             되돌릴 수 없음(복호화 불가능)
		 * Salt(솔트) : 비밀번호에 랜덤 문자열을 추가해서 해시하는 것
		 * 솔트를 사용함으로써 같은 비밀번호라도 완전히 다른 해시값            
		 */
		String hashedPassword = 
				 BCrypt.hashpw(
						 request.getParameter("user_passwd"), 
						 BCrypt.gensalt());
		member.setUser_passwd(hashedPassword);
		
		member.setUser_phone(request.getParameter("user_phone"));
		member.setUser_email(request.getParameter("user_email"));
		member.setUser_zipcode(request.getParameter("user_zipcode"));
		member.setUser_addr1(request.getParameter("user_addr1"));
		member.setUser_addr2(request.getParameter("user_addr2"));
		
		
		System.out.println(member.getUser_id() + "dssd");
		
		MemberDAO dao = MemberDAO.getInstance();
		dao.insertMember(member);
		
		request.setAttribute("result_title", "회원 가입 완료");
		request.setAttribute("result_msg", "회원 가입이 완료되었습니다.");
		request.setAttribute("result_url", 
				         request.getContextPath()+"/main/main.do");
		
		return "common/result_view.jsp";
	}
	
}



