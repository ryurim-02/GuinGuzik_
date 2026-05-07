package kr.member.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;

public class RegisterUserFormAction implements Action {

    @Override
    public String execute(HttpServletRequest request, 
                          HttpServletResponse response) throws Exception {
        return "member/registerUserForm.jsp"; // 회원가입 폼 JSP 경로
    }
}