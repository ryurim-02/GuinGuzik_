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

		Number userNumObj = (Number)session.getAttribute("user_num");
		Number userAuthObj = (Number)session.getAttribute("user_auth");

		if(userNumObj == null || userAuthObj == null) {
			request.setAttribute("notice_msg", "로그인 후 문의 내역을 확인할 수 있습니다.");
			request.setAttribute("notice_url", request.getContextPath() + "/member/loginForm.do");
			return "common/alert_view.jsp";
		}

		int user_num = userNumObj.intValue();
		int user_auth = userAuthObj.intValue();

		// 현재 페이지 번호
		int pageNum = 1;

		if(request.getParameter("pageNum") != null) {
			pageNum = Integer.parseInt(request.getParameter("pageNum"));
		}

		// 기업/구직자: 5개, 관리자: 10개
		int rowCount = 5;

		if(user_auth == 9) {
			rowCount = 10;
		}

		int start = (pageNum - 1) * rowCount + 1;
		int end = pageNum * rowCount;

		InquiryDAO dao = InquiryDAO.getInstance();

		int count = 0;
		List<InquiryVO> list = null;

		if(user_auth == 9) {
			// 관리자 전체 문의 조회
			count = dao.getCountAll();
			list = dao.getListAll(start, end, "");
		} else {
			// 기업/구직자는 본인 문의만 조회
			count = dao.getCountByUser(user_num);
			list = dao.getListByUser(user_num, start, end);
		}

		int pageCount = (int)Math.ceil((double)count / rowCount);

		request.setAttribute("list", list);
		request.setAttribute("count", count);
		request.setAttribute("pageNum", pageNum);
		request.setAttribute("pageCount", pageCount);

		return "inquiry/inquiryList.jsp";
	}
}