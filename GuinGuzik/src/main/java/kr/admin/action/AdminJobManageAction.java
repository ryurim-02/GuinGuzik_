package kr.admin.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;
import kr.job.action.JobDAO;
import kr.job.action.JobVO;

public class AdminJobManageAction implements Action {

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		String keyfield = request.getParameter("keyfield");
		String keyword = request.getParameter("keyword");
		String post_status = request.getParameter("post_status");

		if(post_status == null || "".equals(post_status)) {
			post_status = "전체";
		}

		int pageNum = 1;
		if(request.getParameter("pageNum") != null) {
			pageNum = Integer.parseInt(request.getParameter("pageNum"));
		}

		int rowCount = 10;
		int start = (pageNum - 1) * rowCount + 1;
		int end = pageNum * rowCount;

		JobDAO dao = JobDAO.getJobInstance();

		int count = dao.getAdminJobCount(keyfield, keyword, post_status);
		List<JobVO> list = null;

		if(count > 0) {
			list = dao.getAdminJobList(start, end, keyfield, keyword, post_status);
		}

		int totalPage = (int)Math.ceil((double)count / rowCount);

		request.setAttribute("list", list);
		request.setAttribute("count", count);
		request.setAttribute("pageNum", pageNum);
		request.setAttribute("totalPage", totalPage);
		request.setAttribute("keyfield", keyfield);
		request.setAttribute("keyword", keyword);
		request.setAttribute("post_status", post_status);

		return "admin/adminJobManage.jsp";
	}
}