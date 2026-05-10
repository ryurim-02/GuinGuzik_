package kr.company.action;

import java.util.HashMap;
import java.util.Map;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.controller.Action;
import kr.util.StringUtil;

public class CompanyCheckIdAction implements Action{

	@Override
	public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

		String company_id = request.getParameter("company_id");

		CompanyDAO dao = CompanyDAO.companyInstance();

		CompanyVO company = dao.checkCompany(company_id);

		Map<String,String> mapAjax = new HashMap<String,String>();

		if(company == null) {
			mapAjax.put("result", "idNotFound");
		}else {
			mapAjax.put("result", "idDuplicated");
		}

		return StringUtil.parseJSON(request, mapAjax);
	}
}