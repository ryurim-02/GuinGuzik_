package kr.admin.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import kr.controller.Action;
import kr.inquiry.action.InquiryDAO;
import kr.inquiry.action.InquiryVO;

public class AdminInquiryManageAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		String pageNum = request.getParameter("pageNum");

		if (pageNum == null || pageNum.equals("")) {
			pageNum = "1";
		}

		String statusSort = request.getParameter("statusSort");

		if (statusSort == null) {
			statusSort = "";
		}

		String nextStatusSort = "pending";

		if ("pending".equals(statusSort)) {
			nextStatusSort = "complete";
		}

		int currentPage = Integer.parseInt(pageNum);
		int pageSize = 10;

		InquiryDAO dao = InquiryDAO.getInstance();

		int count = dao.getCountAll();

		int pageCount = (int)Math.ceil(count / (double)pageSize);

		int start = (currentPage - 1) * pageSize + 1;
		int end = currentPage * pageSize;

		List<InquiryVO> list = null;

		if (count > 0) {
			list = dao.getListAll(start, end, statusSort);
		}

		request.setAttribute("list", list);
		request.setAttribute("count", count);
		request.setAttribute("pageNum", currentPage);
		request.setAttribute("pageCount", pageCount);
		request.setAttribute("statusSort", statusSort);
		request.setAttribute("nextStatusSort", nextStatusSort);

		request.setAttribute("activeMenu", "inquiry");

		return "admin/adminInquiryManage.jsp";
	}
}