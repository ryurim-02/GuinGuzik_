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

		System.out.println("=== ResumeSaveAction START (트랜잭션) ===");

		HttpSession session = request.getSession();
		Long user_num = (Long) session.getAttribute("user_num");
		if (user_num == null) {
			return "redirect:/member/loginForm.do";
		}

		// ── 기존 이력서 저장 로직 (그대로 유지) ──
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

		System.out.println(vo);

		ResumeDAO dao = ResumeDAO.getInstance();
		long resume_num = dao.insertResume(vo); // ← resume_num 반환값 사용

		// ── 경력 저장 (EXPERIENCE 테이블) ──
		String[] companies  = request.getParameterValues("company_name");
		String[] oldJobNums = request.getParameterValues("old_job_num");
		String[] startDates = request.getParameterValues("start_date");
		String[] endDates   = request.getParameterValues("end_date");
		String[] jobDescs   = request.getParameterValues("job_desc");

		if (companies != null) {
			for (int i = 0; i < companies.length; i++) {
				String company  = companies[i]  != null ? companies[i].trim()  : "";
				String startDt  = startDates != null && i < startDates.length ? startDates[i].trim() : "";
				String endDt    = endDates   != null && i < endDates.length   ? endDates[i].trim()   : "";
				String jobDesc  = jobDescs   != null && i < jobDescs.length   ? jobDescs[i].trim()   : "";

				// 전부 비어있으면 건너뜀
				if (company.isEmpty() && startDt.isEmpty() && endDt.isEmpty() && jobDesc.isEmpty()) {
					continue;
				}

				// 하나라도 채웠으면 전부 채워진 경우에만 저장
				if (!company.isEmpty() && !startDt.isEmpty() && !endDt.isEmpty() && !jobDesc.isEmpty()) {
					ExperienceVO exp = new ExperienceVO();
					exp.setUser_num(user_num);
					exp.setResume_num(resume_num);

					// 직무 번호 (old_job_num)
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
					System.out.println("[ResumeSaveAction] 경력 저장 완료: " + company);
				} else {
					System.out.println("[ResumeSaveAction] 경력 일부 미입력 - 건너뜀: " + company);
				}
			}
		}

		return "redirect:/resume/resumeList.do";
	}
}
