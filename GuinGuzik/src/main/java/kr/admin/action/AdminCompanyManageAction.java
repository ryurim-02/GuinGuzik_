package kr.admin.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import kr.company.action.CompanyDAO;
import kr.company.action.CompanyVO;
import kr.controller.Action;
import kr.util.PagingUtil;


public class AdminCompanyManageAction implements Action{

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		String pageNum = request.getParameter("pageNum");
		if(pageNum == null) pageNum = "1";

		String keyfield = request.getParameter("keyfield");
		String keyword = request.getParameter("keyword");

		String approval_status = request.getParameter("approval_status");

		if(approval_status == null || approval_status.equals("")) {
			approval_status = "대기";
		}

		String company_status = request.getParameter("company_status");

		if(company_status == null || company_status.equals("")) {
			company_status = "전체";
		}

		CompanyDAO dao = CompanyDAO.companyInstance();

		int count = dao.getAdminCompanyCount(
				keyfield,
				keyword,
				approval_status,
				company_status);
		
		int pageNumInt = Integer.parseInt(pageNum);
		int rowCount = 10;
		int totalPage = (int)Math.ceil((double)count / rowCount);

		request.setAttribute("pageNum", pageNumInt);
		request.setAttribute("totalPage", totalPage);
		request.setAttribute("keyfield", keyfield);
		request.setAttribute("keyword", keyword);

		PagingUtil page = new PagingUtil(
				keyfield,
				keyword,
				Integer.parseInt(pageNum),
				count,
				10,
				10,
				"adminCompanyManage.do");

		List<CompanyVO> list = null;

		if(count > 0) {
			list = dao.getAdminCompanyList(
					page.getStartRow(),
					page.getEndRow(),
					keyfield,
					keyword,
					approval_status,
					company_status);
		}

		request.setAttribute("count", count);
		request.setAttribute("list", list);
		request.setAttribute("page", page.getPage());

		request.setAttribute("approval_status", approval_status);
		request.setAttribute("company_status", company_status);

		return "admin/companyManage.jsp";
	}
}