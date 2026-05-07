// ✅ 올바른 상태
package kr.admin.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;  // import 추가

public class NoticeManageAction implements Action {  // implements Action 추가!

    @Override
    public String execute(HttpServletRequest request, 
                          HttpServletResponse response) throws Exception {
        
        // 기존 로직 그대로 유지
        
        return "admin/noticeList";  // 이동할 JSP 경로
    }
}