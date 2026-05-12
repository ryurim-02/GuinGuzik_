package kr.inquiry.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;

public class InquiryListAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		// 헤더에서 1:1 문의 메뉴 파란색 표시
		request.setAttribute("activeMenu", "inquiry");

		HttpSession session = request.getSession();

		// user_num, user_auth가 Long/Integer 어떤 타입이어도 처리 가능하게 Number로 받음
		Number userNumObj = (Number)session.getAttribute("user_num");
		Number userAuthObj = (Number)session.getAttribute("user_auth");

		if(userNumObj == null || userAuthObj == null) {
			request.setAttribute("notice_msg", "로그인 후 문의 내역을 확인할 수 있습니다.");
			request.setAttribute("notice_url", request.getContextPath() + "/member/loginForm.do");
			return "common/alert_view.jsp";
		}

		int user_num = userNumObj.intValue();
		int user_auth = userAuthObj.intValue();

		InquiryDAO dao = InquiryDAO.getInstance();
		List<InquiryVO> list = null;

		// 관리자면 전체 문의 조회
		if(user_auth == 9) {
			list = dao.getListAll();
		} else {
			// 기업/구직자는 본인 문의만 조회
			list = dao.getListByUser(user_num);
		}

		request.setAttribute("list", list);

		return "inquiry/inquiryList.jsp";
	}
}