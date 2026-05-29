package kr.company.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.member.dao.UserSearchDAO;
import kr.member.dao.UserSearchVO;
import kr.resume.dao.ResumeDAO;
import kr.resume.dao.ResumeVO;
import kr.util.StringUtil;
import kr.resume.dao.CareerVO;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.ArrayList;

public class UserDetailAction implements Action {

    @Override
    public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

        HttpSession session = request.getSession(false);
        Map<String, Object> map = new HashMap<>();

        if (session == null || session.getAttribute("user_num") == null) {
            map.put("result", "ERROR");
            map.put("msg", "로그인이 필요합니다.");
            return StringUtil.parseJSON(request, map);
        }

        // 승인/Y 또는 반려/Y 만 접근 가능
        if (!CompanyAuthUtil.canAccessGeneral(session)) {
            map.put("result", "ERROR");
            map.put("msg", "접근 권한이 없습니다.");
            return StringUtil.parseJSON(request, map);
        }

        long user_num = Long.parseLong(request.getParameter("user_num"));

        ResumeDAO resumeDAO = ResumeDAO.getInstance();
        ResumeVO resume = resumeDAO.getPublicResume(user_num);

        if (resume == null) {
            map.put("result", "NO_RESUME");
            map.put("msg", "공개된 이력서가 없습니다.");
        } else {
            map.put("result", "OK");
            map.put("resume_title",     resume.getResume_title());
            map.put("resume_education", resume.getResume_education());
            map.put("resume_introduce", resume.getResume_introduce());
            map.put("resume_skill",     resume.getResume_skill());

            List<Map<String, String>> careerData = new ArrayList<>();
            if (resume.getCareerList() != null) {
                for (CareerVO c : resume.getCareerList()) {
                    Map<String, String> cm = new HashMap<>();
                    cm.put("company_name", c.getCompany_name());
                    cm.put("start_date",   c.getStart_date() != null ? c.getStart_date().toString() : "");
                    cm.put("end_date",     c.getEnd_date()   != null ? c.getEnd_date().toString()   : "");
                    cm.put("job_desc",     c.getJob_desc()   != null ? c.getJob_desc() : "");
                    careerData.add(cm);
                }
            }
            map.put("careerList", careerData);
        }

        return StringUtil.parseJSON(request, map);
    }
}