package kr.admin.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.category.action.CategoryDAO;
import kr.controller.Action;

public class AdminCategoryUpdateAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		request.setCharacterEncoding("UTF-8");

		String category_type = request.getParameter("category_type");
		String main_name = request.getParameter("main_name");
		String detail_name = request.getParameter("detail_name");
		String sortStr = request.getParameter("sort");
		String targetNumStr = request.getParameter("target_num");

		if(category_type == null || "".equals(category_type)) {
			category_type = "job";
		}

		if(main_name == null || "".equals(main_name.trim())
				|| detail_name == null || "".equals(detail_name.trim())
				|| sortStr == null || "".equals(sortStr.trim())
				|| targetNumStr == null || "".equals(targetNumStr.trim())) {

			request.setAttribute("notice_msg", "수정할 값을 모두 입력하세요.");
			request.setAttribute("notice_url", request.getContextPath()
					+ "/admin/adminCategoryManage.do?category_type=" + category_type);

			return "common/alert_view.jsp";
		}

		int target_num = Integer.parseInt(targetNumStr);
		int sort = Integer.parseInt(sortStr);

		CategoryDAO dao = CategoryDAO.getCategory();

		if("job".equals(category_type)) {
			dao.updateJobCategory(target_num, main_name.trim(), detail_name.trim(), sort);
		} else if("region".equals(category_type)) {
			dao.updateRegionCategory(target_num, main_name.trim(), detail_name.trim(), sort);
		}

		return "redirect:/admin/adminCategoryManage.do?category_type=" + category_type;
	}
}