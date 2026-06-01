package kr.admin.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.category.action.CategoryDAO;
import kr.controller.Action;

public class AdminCategoryDeleteAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		String category_type = request.getParameter("category_type");
		String targetNumStr = request.getParameter("target_num");

		if(category_type == null || "".equals(category_type)) {
			category_type = "job";
		}

		int target_num = Integer.parseInt(targetNumStr);

		CategoryDAO dao = CategoryDAO.getCategory();

		try {
			if("job".equals(category_type)) {
				dao.deleteJobCategory(target_num);
			} else if("region".equals(category_type)) {
				dao.deleteRegionCategory(target_num);
			}
		} catch(Exception e) {
			request.setAttribute("notice_msg", "이미 공고에서 사용 중인 카테고리는 삭제할 수 없습니다.");
			request.setAttribute("notice_url", request.getContextPath()
					+ "/admin/adminCategoryManage.do?category_type=" + category_type);

			return "common/alert_view.jsp";
		}

		return "redirect:/admin/adminCategoryManage.do?category_type=" + category_type;
	}
}