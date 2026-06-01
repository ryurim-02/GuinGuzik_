package kr.admin.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.category.action.CategoryDAO;
import kr.category.action.CategoryVO;
import kr.controller.Action;

public class AdminCategoryManageAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		request.setAttribute("activeMenu", "category");

		String category_type = request.getParameter("category_type");

		if(category_type == null || "".equals(category_type)) {
			category_type = "job";
		}

		CategoryDAO dao = CategoryDAO.getCategory();

		List<CategoryVO> jobList = dao.getJobCategory();
		List<CategoryVO> regionList = dao.getRegionCategory();

		request.setAttribute("category_type", category_type);
		request.setAttribute("jobList", jobList);
		request.setAttribute("regionList", regionList);

		return "admin/adminCategoryManage.jsp";
	}
}