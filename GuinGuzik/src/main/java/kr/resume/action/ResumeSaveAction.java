package kr.resume.action;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import kr.controller.Action;
import kr.resume.dao.ExperienceVO;
import kr.resume.dao.ResumeDAO;
import kr.resume.dao.ResumeVO;

import java.sql.Date;

public class ResumeSaveAction implements Action {

    @Override
    public String execute(HttpServletRequest request, HttpServletResponse response) throws Exception {

        System.out.println("=== ResumeSaveAction START ===");

        HttpSession session = request.getSession();
        Long user_num = (Long) session.getAttribute("user_num");
        if (user_num == null) {
            return "redirect:/member/loginForm.do";
        }

        ResumeVO vo = new ResumeVO();
        vo.setResume_title(request.getParameter("resume_title"));
        vo.setResume_introduce(request.getParameter("resume_introduce"));
        vo.setResume_education(request.getParameter("resume_education"));
        vo.setResume_skill(request.getParameter("resume_skill"));
        String jobNum = request.getParameter("job_num");
        if (jobNum != null && !jobNum.trim().isEmpty()) {
            vo.setJob_num(Long.parseLong(jobNum));
        }
        String isOpened = request.getParameter("is_opened");
        vo.setIs_opened(isOpened != null ? isOpened : "N");
        vo.setUser_num(user_num);

        ResumeDAO dao = ResumeDAO.getInstance();

        // ── resume_num 있으면 수정, 없으면 신규 등록
        String resumeNumStr = request.getParameter("resume_num");
        long resume_num;

        if (resumeNumStr != null && !resumeNumStr.trim().isEmpty()) {
            // ── 수정
            resume_num = Long.parseLong(resumeNumStr);
            vo.setResume_num(resume_num);
            dao.updateResume(vo);
            // 기존 경력 삭제 후 다시 저장
            dao.deleteExperienceByUser(user_num, resume_num);
            System.out.println("[ResumeSaveAction] 수정 모드 resume_num=" + resume_num);
        } else {
            // ── 신규 등록
            resume_num = dao.insertResume(vo);
            System.out.println("[ResumeSaveAction] 신규 등록 resume_num=" + resume_num);
        }

        // ── 경력 저장
        String[] companies  = request.getParameterValues("company_name");
        String[] oldJobNums = request.getParameterValues("old_job_num");
        String[] startDates = request.getParameterValues("start_date");
        String[] endDates   = request.getParameterValues("end_date");
        String[] jobDescs   = request.getParameterValues("job_desc");

        if (companies != null) {
            for (int i = 0; i < companies.length; i++) {
                String company = companies[i] != null ? companies[i].trim() : "";
                String startDt = startDates != null && i < startDates.length ? startDates[i].trim() : "";
                String endDt   = endDates   != null && i < endDates.length   ? endDates[i].trim()   : "";
                String jobDesc = jobDescs   != null && i < jobDescs.length   ? jobDescs[i].trim()   : "";

                if (company.isEmpty() && startDt.isEmpty() && endDt.isEmpty() && jobDesc.isEmpty()) continue;

                if (!company.isEmpty() && !startDt.isEmpty() && !endDt.isEmpty() && !jobDesc.isEmpty()) {
                    ExperienceVO exp = new ExperienceVO();
                    exp.setUser_num(user_num);
                    exp.setResume_num(resume_num);
                    try {
                        if (oldJobNums != null && i < oldJobNums.length && !oldJobNums[i].isEmpty()) {
                            exp.setJob_num(Integer.parseInt(oldJobNums[i]));
                        }
                    } catch (NumberFormatException ignored) {}
                    exp.setExp_company_name(company);
                    exp.setExp_desc(jobDesc);
                    try { exp.setExp_start_date(Date.valueOf(startDt)); } catch (Exception ignored) {}
                    try { exp.setExp_end_date(Date.valueOf(endDt));     } catch (Exception ignored) {}
                    dao.insertExperience(exp);
                }
            }
        }

        return "redirect:/resume/resumeList.do";
    }
}