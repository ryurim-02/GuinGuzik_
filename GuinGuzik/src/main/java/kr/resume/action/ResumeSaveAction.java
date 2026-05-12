package kr.resume.action;
 
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.resume.dao.CareerVO;
import kr.resume.dao.ResumeDAO;
import kr.resume.dao.ResumeVO;
 
import java.sql.Date;
 
public class ResumeSaveAction implements Action {
 
    @Override
    public String execute(HttpServletRequest request,
            HttpServletResponse response) throws Exception {
 
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_num") == null) {
            return "redirect:/member/loginForm.do";
        }
 
        long user_num = (long) session.getAttribute("user_num");
        ResumeDAO dao = ResumeDAO.getInstance();
 
        // 이력서 기본 정보 세팅
        ResumeVO vo = new ResumeVO();
        vo.setUser_num(user_num);
        vo.setResume_title(request.getParameter("resume_title"));
        vo.setDesired_job(request.getParameter("desired_job"));
        vo.setEducation(request.getParameter("education"));
        vo.setSkills(request.getParameter("skills"));
        vo.setSelf_intro(request.getParameter("self_intro"));
        vo.setIs_public(request.getParameter("is_public") != null
                ? request.getParameter("is_public") : "N");
 
        String resumeNumStr = request.getParameter("resume_num");
        long resume_num;
 
        if (resumeNumStr != null && !resumeNumStr.isEmpty()) {
            // ── 수정
            resume_num = Long.parseLong(resumeNumStr);
            vo.setResume_num(resume_num);
            dao.updateResume(vo);
            // 기존 경력 삭제 후 재등록
            dao.deleteCareerByResume(resume_num);
        } else {
            // ── 신규 등록
            resume_num = dao.insertResume(vo);
        }
 
        // 경력 정보 저장 (company_0, company_1 ... 형식)
        String[] companies  = request.getParameterValues("company_name");
        String[] jobTitles  = request.getParameterValues("job_title");
        String[] startDates = request.getParameterValues("start_date");
        String[] endDates   = request.getParameterValues("end_date");
        String[] jobDescs   = request.getParameterValues("job_desc");
 
        if (companies != null) {
            for (int i = 0; i < companies.length; i++) {
                if (companies[i] == null || companies[i].trim().isEmpty()) continue;
 
                CareerVO career = new CareerVO();
                career.setResume_num(resume_num);
                career.setCompany_name(companies[i]);
                career.setJob_title(jobTitles != null && i < jobTitles.length ? jobTitles[i] : "");
                career.setJob_desc(jobDescs != null && i < jobDescs.length ? jobDescs[i] : "");
 
                // 날짜 파싱 (YYYY-MM-DD 형식)
                try {
                    if (startDates != null && i < startDates.length
                            && !startDates[i].isEmpty()) {
                        career.setStart_date(Date.valueOf(startDates[i]));
                    }
                    if (endDates != null && i < endDates.length
                            && !endDates[i].isEmpty()) {
                        career.setEnd_date(Date.valueOf(endDates[i]));
                    }
                } catch (Exception ignored) {}
 
                dao.insertCareer(career);
            }
        }
 
        return "redirect:/resume/resumeList.do";
    }
}