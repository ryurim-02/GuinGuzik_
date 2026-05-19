package kr.jobseeker.action;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import kr.controller.Action;
import kr.member.dao.MemberDAO;
import kr.member.dao.MemberVO;

public class UpdateUserAction implements Action {

    @Override
    public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
        
        HttpSession session = request.getSession();
        Long user_num = (Long) session.getAttribute("user_num");
        
        // 로그인 체크
        if (user_num == null) {
            return "redirect:/member/loginForm.do";
        }
        
        // 파라미터 받기
        String user_email = request.getParameter("user_email");
        String user_phone = request.getParameter("user_phone");
        String user_birth_dt = request.getParameter("user_birth_dt");
        String user_gender_str = request.getParameter("user_gender_cd");
        String user_zipcode = request.getParameter("user_zipcode");
        String user_addr1 = request.getParameter("user_addr1");
        String user_addr2 = request.getParameter("user_addr2");

        // VO에 값 설정
        MemberVO vo = new MemberVO();
        vo.setUser_num(user_num);
        vo.setUser_email(user_email);
        vo.setUser_phone(user_phone);
        vo.setUser_birth_dt(user_birth_dt);
        
        if (user_gender_str != null && !user_gender_str.trim().isEmpty()) {
            vo.setUser_gender_cd(user_gender_str.charAt(0));
        }
        
        vo.setUser_zipcode(user_zipcode);
        vo.setUser_addr1(user_addr1);
        vo.setUser_addr2(user_addr2);

        MemberDAO dao = MemberDAO.getInstance();
        int result = 0;
        
        try {
            result = dao.updateUser(vo);
            
            if (result > 0) {
                request.setAttribute("notice_msg", "회원정보가 성공적으로 수정되었습니다.");
                request.setAttribute("notice_url", "/myPage/JobSeekerMyPage.do");
            } else {
                request.setAttribute("notice_msg", "회원정보 수정에 실패했습니다.");
                request.setAttribute("notice_url", "/jobseeker/updateUserForm.do");
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("notice_msg", "수정 처리 중 오류가 발생했습니다.");
            request.setAttribute("notice_url", "/jobseeker/updateUserForm.do");
        }
        
        return "/WEB-INF/views/common/notice.jsp";
    }
}