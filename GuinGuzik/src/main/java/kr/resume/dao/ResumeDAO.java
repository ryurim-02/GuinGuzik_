package kr.resume.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import kr.util.DBUtil;

public class ResumeDAO {

    private static ResumeDAO instance = new ResumeDAO();
    public static ResumeDAO getInstance() { return instance; }
    private ResumeDAO() {}

    // ══════════════════════════════
    // 이력서 목록 조회
    // ══════════════════════════════
    public List<ResumeVO> getResumeList(long user_num) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<ResumeVO> list = new ArrayList<>();

        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement("""
                SELECT resume_num, resume_title, desired_job,
                       is_public, created_at, updated_at
                FROM resume
                WHERE user_num = ?
                ORDER BY created_at DESC
                """);
            pstmt.setLong(1, user_num);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                ResumeVO vo = new ResumeVO();
                vo.setResume_num(rs.getLong("resume_num"));
                vo.setResume_title(rs.getString("resume_title"));
                vo.setDesired_job(rs.getString("desired_job"));
                vo.setIs_public(rs.getString("is_public"));
                vo.setCreated_at(rs.getDate("created_at"));
                vo.setUpdated_at(rs.getDate("updated_at"));
                list.add(vo);
            }
        } catch (Exception e) {
            throw new Exception(e);
        } finally {
            DBUtil.executeClose(rs, pstmt, conn);
        }
        return list;
    }

    // ══════════════════════════════
    // 이력서 상세 조회
    // ══════════════════════════════
    public ResumeVO getResume(long resume_num) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        ResumeVO vo = null;

        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(
                "SELECT * FROM resume WHERE resume_num = ?");
            pstmt.setLong(1, resume_num);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                vo = new ResumeVO();
                vo.setResume_num(rs.getLong("resume_num"));
                vo.setUser_num(rs.getLong("user_num"));
                vo.setResume_title(rs.getString("resume_title"));
                vo.setDesired_job(rs.getString("desired_job"));
                vo.setEducation(rs.getString("education"));
                vo.setSkills(rs.getString("skills"));
                vo.setSelf_intro(rs.getString("self_intro"));
                vo.setIs_public(rs.getString("is_public"));
                vo.setCreated_at(rs.getDate("created_at"));
                vo.setUpdated_at(rs.getDate("updated_at"));
                // 경력 목록 함께 조회
                vo.setCareerList(getCareerList(resume_num));
            }
        } catch (Exception e) {
            throw new Exception(e);
        } finally {
            DBUtil.executeClose(rs, pstmt, conn);
        }
        return vo;
    }

    // ══════════════════════════════
    // 이력서 등록
    // ══════════════════════════════
    public long insertResume(ResumeVO vo) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        long resume_num = 0;
        int cnt = 0;

        try {
            conn = DBUtil.getConnection();

            // 시퀀스 채번
            pstmt = conn.prepareStatement("SELECT resume_seq.NEXTVAL FROM dual");
            rs = pstmt.executeQuery();
            if (rs.next()) resume_num = rs.getLong(1);

            pstmt = conn.prepareStatement("""
                INSERT INTO resume
                (resume_num, user_num, resume_title, desired_job,
                 education, skills, self_intro, is_public, created_at)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?, SYSDATE)
                """);
            pstmt.setLong(++cnt, resume_num);
            pstmt.setLong(++cnt, vo.getUser_num());
            pstmt.setString(++cnt, vo.getResume_title());
            pstmt.setString(++cnt, vo.getDesired_job());
            pstmt.setString(++cnt, vo.getEducation());
            pstmt.setString(++cnt, vo.getSkills());
            pstmt.setString(++cnt, vo.getSelf_intro());
            pstmt.setString(++cnt, vo.getIs_public() != null ? vo.getIs_public() : "N");
            pstmt.executeUpdate();

        } catch (Exception e) {
            throw new Exception(e);
        } finally {
            DBUtil.executeClose(rs, pstmt, conn);
        }
        return resume_num;
    }

    // ══════════════════════════════
    // 이력서 수정
    // ══════════════════════════════
    public void updateResume(ResumeVO vo) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        int cnt = 0;

        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement("""
                UPDATE resume
                SET resume_title = ?, desired_job = ?,
                    education = ?, skills = ?,
                    self_intro = ?, is_public = ?,
                    updated_at = SYSDATE
                WHERE resume_num = ? AND user_num = ?
                """);
            pstmt.setString(++cnt, vo.getResume_title());
            pstmt.setString(++cnt, vo.getDesired_job());
            pstmt.setString(++cnt, vo.getEducation());
            pstmt.setString(++cnt, vo.getSkills());
            pstmt.setString(++cnt, vo.getSelf_intro());
            pstmt.setString(++cnt, vo.getIs_public());
            pstmt.setLong(++cnt, vo.getResume_num());
            pstmt.setLong(++cnt, vo.getUser_num());
            pstmt.executeUpdate();
        } catch (Exception e) {
            throw new Exception(e);
        } finally {
            DBUtil.executeClose(null, pstmt, conn);
        }
    }

    // ══════════════════════════════
    // 이력서 삭제 (경력도 CASCADE)
    // ══════════════════════════════
    public void deleteResume(long resume_num, long user_num) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            conn = DBUtil.getConnection();
            // ON DELETE CASCADE 설정으로 resume_career도 자동 삭제
            pstmt = conn.prepareStatement(
                "DELETE FROM resume WHERE resume_num = ? AND user_num = ?");
            pstmt.setLong(1, resume_num);
            pstmt.setLong(2, user_num);
            pstmt.executeUpdate();
        } catch (Exception e) {
            throw new Exception(e);
        } finally {
            DBUtil.executeClose(null, pstmt, conn);
        }
    }

    // ══════════════════════════════
    // 경력 목록 조회
    // ══════════════════════════════
    public List<CareerVO> getCareerList(long resume_num) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<CareerVO> list = new ArrayList<>();

        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(
                "SELECT * FROM resume_career WHERE resume_num = ? ORDER BY start_date");
            pstmt.setLong(1, resume_num);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                CareerVO c = new CareerVO();
                c.setCareer_num(rs.getLong("career_num"));
                c.setResume_num(rs.getLong("resume_num"));
                c.setCompany_name(rs.getString("company_name"));
                c.setJob_title(rs.getString("job_title"));
                c.setStart_date(rs.getDate("start_date"));
                c.setEnd_date(rs.getDate("end_date"));
                c.setJob_desc(rs.getString("job_desc"));
                list.add(c);
            }
        } catch (Exception e) {
            throw new Exception(e);
        } finally {
            DBUtil.executeClose(rs, pstmt, conn);
        }
        return list;
    }

    // ══════════════════════════════
    // 경력 등록
    // ══════════════════════════════
    public void insertCareer(CareerVO vo) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        long career_num = 0;
        int cnt = 0;

        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement("SELECT career_seq.NEXTVAL FROM dual");
            rs = pstmt.executeQuery();
            if (rs.next()) career_num = rs.getLong(1);

            pstmt = conn.prepareStatement("""
                INSERT INTO resume_career
                (career_num, resume_num, company_name, job_title,
                 start_date, end_date, job_desc)
                VALUES (?, ?, ?, ?, ?, ?, ?)
                """);
            pstmt.setLong(++cnt, career_num);
            pstmt.setLong(++cnt, vo.getResume_num());
            pstmt.setString(++cnt, vo.getCompany_name());
            pstmt.setString(++cnt, vo.getJob_title());
            pstmt.setDate(++cnt, vo.getStart_date());
            pstmt.setDate(++cnt, vo.getEnd_date());
            pstmt.setString(++cnt, vo.getJob_desc());
            pstmt.executeUpdate();
        } catch (Exception e) {
            throw new Exception(e);
        } finally {
            DBUtil.executeClose(rs, pstmt, conn);
        }
    }

    // ══════════════════════════════
    // 이력서의 경력 전체 삭제 후 재등록 (수정 시)
    // ══════════════════════════════
    public void deleteCareerByResume(long resume_num) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(
                "DELETE FROM resume_career WHERE resume_num = ?");
            pstmt.setLong(1, resume_num);
            pstmt.executeUpdate();
        } catch (Exception e) {
            throw new Exception(e);
        } finally {
            DBUtil.executeClose(null, pstmt, conn);
        }
    }

    // ══════════════════════════════
    // 이력서 수 조회 (마이페이지 통계)
    // ══════════════════════════════
    public int getResumeCount(long user_num) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        int count = 0;

        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(
                "SELECT COUNT(*) FROM resume WHERE user_num = ?");
            pstmt.setLong(1, user_num);
            rs = pstmt.executeQuery();
            if (rs.next()) count = rs.getInt(1);
        } catch (Exception e) {
            throw new Exception(e);
        } finally {
            DBUtil.executeClose(rs, pstmt, conn);
        }
        return count;
    }
}
