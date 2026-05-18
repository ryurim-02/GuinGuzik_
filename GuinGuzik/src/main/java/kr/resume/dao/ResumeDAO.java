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
                SELECT *
                FROM user_resume
                WHERE user_num = ?
                ORDER BY resume_created_at DESC
                """);
            pstmt.setLong(1, user_num);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                ResumeVO vo = new ResumeVO();
                vo.setResume_num(rs.getLong("resume_num"));
                vo.setResume_title(rs.getString("resume_title"));
                vo.setJob_num(rs.getInt("job_num"));
                vo.setIs_opened(rs.getString("is_opened"));
                vo.setResume_created_at(rs.getDate("resume_created_at"));
                //vo.setUpdated_at(rs.getDate("updated_at"));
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
                vo.setJob_num(rs.getInt("job_num"));
               //vo.setEducation(rs.getString("education"));
                //vo.setSelf_intro(rs.getString("self_intro"));
                //vo.setIs_public(rs.getString("is_public"));
                //vo.setCreated_at(rs.getDate("created_at"));
                //vo.setUpdated_at(rs.getDate("updated_at"));
                // EXPERIENCE 테이블에서 경력 목록 조회
                //vo.setCareerList(getCareerListFromExperience(vo.getUser_num(), resume_num));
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
        PreparedStatement pstmt2 = null;
        PreparedStatement pstmt3 = null;
        ResultSet rs = null;
        long resume_num = 0;
        int cnt = 0;

        try {
            conn = DBUtil.getConnection();
            conn.setAutoCommit(false);

            // 시퀀스 채번
            pstmt = conn.prepareStatement("SELECT resume_seq.NEXTVAL FROM dual");
            rs = pstmt.executeQuery();
            if (rs.next()) {
                resume_num = rs.getLong(1);
                System.out.println("[DAO] resume_seq.NEXTVAL = " + resume_num);
            }

            pstmt2 = conn.prepareStatement("""
                INSERT INTO user_resume
                (resume_num, user_num, resume_title, resume_education,resume_introduce,resume_skill,
                 job_num, is_opened)
                VALUES (? ,?, ?, ?, ?, ?, ?, ?)
                """);
            pstmt2.setLong(++cnt, resume_num);
            pstmt2.setLong(++cnt, vo.getUser_num());
            pstmt2.setString(++cnt, vo.getResume_title());
            pstmt2.setString(++cnt, vo.getResume_education());
            pstmt2.setString(++cnt, vo.getResume_introduce());
            pstmt2.setString(++cnt, vo.getResume_skill());
            pstmt2.setLong(++cnt, vo.getJob_num());
            pstmt2.setString(++cnt, vo.getIs_opened());
            
            int result = pstmt2.executeUpdate();
            System.out.println("[DAO] insertResume 실행 결과: " + result + "건, resume_num=" + resume_num);
            
            
            conn.commit();
        } catch (Exception e) {
        	conn.rollback();
            System.out.println("[DAO] insertResume 에러: " + e.getMessage());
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
                SET resume_title = ?, job_num = ?,
                    education = ?, self_intro = ?,
                    is_public = ?, updated_at = SYSDATE
                WHERE resume_num = ? AND user_num = ?
                """);
            pstmt.setString(++cnt, vo.getResume_title());
           pstmt.setLong(++cnt, vo.getJob_num());
           //pstmt.setString(++cnt, vo.Education());
           // pstmt.setString(++cnt, vo.getSelf_intro());
           // pstmt.setString(++cnt, vo.getIs_public());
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
    // 이력서 삭제 (EXPERIENCE도 함께 삭제)
    // ══════════════════════════════
    public void deleteResume(long resume_num, long user_num) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt  = null;
        PreparedStatement pstmt2 = null;

        try {
            conn = DBUtil.getConnection();
            conn.setAutoCommit(false);

            // EXPERIENCE 먼저 삭제
            pstmt = conn.prepareStatement(
                "DELETE FROM experience WHERE user_num = ? AND resume_num = ?");
            pstmt.setLong(1, user_num);
            pstmt.setLong(2, resume_num);
            pstmt.executeUpdate();

            // resume 삭제
            pstmt2 = conn.prepareStatement(
                "DELETE FROM resume WHERE resume_num = ? AND user_num = ?");
            pstmt2.setLong(1, resume_num);
            pstmt2.setLong(2, user_num);
            pstmt2.executeUpdate();

            conn.commit();
        } catch (Exception e) {
            if (conn != null) conn.rollback();
            throw new Exception(e);
        } finally {
            DBUtil.executeClose(null, pstmt2, null);
            DBUtil.executeClose(null, pstmt,  conn);
        }
    }

    // ══════════════════════════════
    // EXPERIENCE 테이블에서 경력 목록 조회 (이력서 수정 시 불러오기)
    // ══════════════════════════════
    public List<CareerVO> getCareerListFromExperience(long user_num, long resume_num) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<CareerVO> list = new ArrayList<>();

        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement("""
                SELECT exp_num, exp_company_name, exp_start_date,
                       exp_end_date, exp_desc
                FROM experience
                WHERE user_num = ? AND resume_num = ?
                ORDER BY exp_start_date
                """);
            pstmt.setLong(1, user_num);
            pstmt.setLong(2, resume_num);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                CareerVO c = new CareerVO();
                c.setCareer_num(rs.getLong("exp_num"));
                c.setResume_num(resume_num);
                c.setCompany_name(rs.getString("exp_company_name"));
                c.setStart_date(rs.getDate("exp_start_date"));
                c.setEnd_date(rs.getDate("exp_end_date"));
                c.setJob_desc(rs.getString("exp_desc"));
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
    // EXPERIENCE 테이블에 경력 저장
    // ══════════════════════════════
    public void insertExperience(ExperienceVO vo) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        long exp_num = 0;
        int cnt = 0;

        try {
            conn = DBUtil.getConnection();

            System.out.println("[DAO insertExperience] 받은 resume_num = " + vo.getResume_num() 
                             + ", user_num = " + vo.getUser_num());

            if (vo.getResume_num() <= 0) {
                throw new Exception("resume_num이 0입니다! 부모 테이블에 없는 키입니다.");
            }

            pstmt = conn.prepareStatement("SELECT exp_seq.NEXTVAL FROM dual");
            rs = pstmt.executeQuery();
            if (rs.next()) exp_num = rs.getLong(1);

            pstmt = conn.prepareStatement("""
                INSERT INTO experience
                (exp_num, user_num, resume_num, job_num,
                 exp_company_name, exp_start_date, exp_end_date, exp_desc)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?)
                """);
            pstmt.setLong(++cnt, exp_num);
            pstmt.setLong(++cnt, vo.getUser_num());
            pstmt.setLong(++cnt, vo.getResume_num());
            pstmt.setInt(++cnt, vo.getJob_num());
            pstmt.setString(++cnt, vo.getExp_company_name());
            pstmt.setDate(++cnt, vo.getExp_start_date());
            pstmt.setDate(++cnt, vo.getExp_end_date());
            pstmt.setString(++cnt, vo.getExp_desc());
            
            pstmt.executeUpdate();
            System.out.println("[DAO] experience 저장 성공! exp_num=" + exp_num);

        } catch (Exception e) {
            System.out.println("[DAO insertExperience] 실패: " + e.getMessage());
            throw new Exception(e);
        } finally {
            DBUtil.executeClose(rs, pstmt, conn);
        }
    }

    // ══════════════════════════════
    // 수정 시 기존 EXPERIENCE 삭제
    // ══════════════════════════════
    public void deleteExperienceByUser(long user_num, long resume_num) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(
                "DELETE FROM experience WHERE user_num = ? AND resume_num = ?");
            pstmt.setLong(1, user_num);
            pstmt.setLong(2, resume_num);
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
    public long insertResumeWithConn(ResumeVO vo) throws Exception {
    	Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        long resume_num = 0;
        int cnt = 0;

        try {
        	conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement("SELECT resume_seq.NEXTVAL FROM dual");
            rs = pstmt.executeQuery();
            if (rs.next()) resume_num = rs.getLong(1);

            pstmt = conn.prepareStatement("""
                INSERT INTO resume 
                (resume_num, user_num, resume_title, job_num,
                 education, self_intro, is_public, created_at)
                VALUES (?, ?, ?, ?, ?, ?, ?, SYSDATE)
                """);

            pstmt.setLong(++cnt, resume_num);
            pstmt.setLong(++cnt, vo.getUser_num());
            pstmt.setString(++cnt, vo.getResume_title());
           // pstmt.setInt(++cnt, vo.getJob_num());
           // pstmt.setString(++cnt, vo.getEducation());
           // pstmt.setString(++cnt, vo.getSelf_intro());
           // pstmt.setString(++cnt, vo.getIs_public() != null ? vo.getIs_public() : "N");

            pstmt.executeUpdate();
            System.out.println("[DAO] insertResumeWithConn 성공 → resume_num = " + resume_num);

        } finally {
            DBUtil.executeClose(rs, pstmt, null);
        }
        return resume_num;
    }

 // Connection을 공유하는 버전
    public void insertExperienceWithConn(ExperienceVO vo, Connection conn) throws Exception {
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        long exp_num = 0;
        int cnt = 0;

        try {
            System.out.println("[DAO insertExperienceWithConn] 받은 값 → resume_num=" 
                             + vo.getResume_num() + ", user_num=" + vo.getUser_num());

            if (vo.getResume_num() <= 0) {
                throw new Exception("resume_num이 0입니다! FK 에러 발생 예정");
            }

            // exp_num 시퀀스
            pstmt = conn.prepareStatement("SELECT exp_seq.NEXTVAL FROM dual");
            rs = pstmt.executeQuery();
            if (rs.next()) exp_num = rs.getLong(1);

            pstmt = conn.prepareStatement("""
                INSERT INTO experience
                (exp_num, user_num, resume_num, job_num,
                 exp_company_name, exp_start_date, exp_end_date, exp_desc)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?)
                """);

            pstmt.setLong(++cnt, exp_num);
            pstmt.setLong(++cnt, vo.getUser_num());
            pstmt.setLong(++cnt, vo.getResume_num());     // ← 가장 중요
            pstmt.setInt(++cnt, vo.getJob_num() > 0 ? vo.getJob_num() : 0);
            pstmt.setString(++cnt, vo.getExp_company_name());
            pstmt.setDate(++cnt, vo.getExp_start_date());
            pstmt.setDate(++cnt, vo.getExp_end_date());
            pstmt.setString(++cnt, vo.getExp_desc());

            int result = pstmt.executeUpdate();
            System.out.println("[DAO] experience 저장 성공! exp_num=" + exp_num + ", rows=" + result);

        } catch (Exception e) {
            System.out.println("[DAO insertExperienceWithConn] 실패: " + e.getMessage());
            throw new Exception(e);
        } finally {
            DBUtil.executeClose(rs, pstmt, null);  // conn은 닫지 않음
        }
    }
    // ========== 신규 추가: Connection 공유 버전 (user_resume 테이블용) ==========
    public long insertResumeWithConn(ResumeVO vo, Connection conn) throws Exception {
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        long resume_num = 0;
        int cnt = 0;

        try {
            // 시퀀스 채번
            pstmt = conn.prepareStatement("SELECT resume_seq.NEXTVAL FROM dual");
            rs = pstmt.executeQuery();
            if (rs.next()) resume_num = rs.getLong(1);

            pstmt = conn.prepareStatement("""
                INSERT INTO user_resume
                (resume_num, user_num, resume_title, resume_education, 
                 resume_introduce, resume_skill, job_num, is_opened)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?)
                """);

            pstmt.setLong(++cnt, resume_num);
            pstmt.setLong(++cnt, vo.getUser_num());
            pstmt.setString(++cnt, vo.getResume_title());
            pstmt.setString(++cnt, vo.getResume_education());
            pstmt.setString(++cnt, vo.getResume_introduce());
            pstmt.setString(++cnt, vo.getResume_skill());
            pstmt.setLong(++cnt, vo.getJob_num());
            pstmt.setString(++cnt, vo.getIs_opened() != null ? vo.getIs_opened() : "N");

            pstmt.executeUpdate();
            System.out.println("[DAO] insertResumeWithConn 성공 → resume_num = " + resume_num);

        } finally {
            DBUtil.executeClose(rs, pstmt, null); // conn은 닫지 않음
        }
        return resume_num;
    }

    // ========== Connection 공유 버전 (experience 테이블용) ==========
    public void insertExperienceWithConn(ExperienceVO vo, Connection conn) throws Exception {
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        long exp_num = 0;
        int cnt = 0;

        try {
            System.out.println("[DAO insertExperienceWithConn] resume_num=" + vo.getResume_num() 
                             + ", user_num=" + vo.getUser_num());

            if (vo.getResume_num() <= 0) {
                throw new Exception("resume_num이 0입니다!");
            }

            // exp_num 시퀀스 채번
            pstmt = conn.prepareStatement("SELECT exp_seq.NEXTVAL FROM dual");
            rs = pstmt.executeQuery();
            if (rs.next()) exp_num = rs.getLong(1);

            // INSERT 문
            pstmt = conn.prepareStatement("""
                INSERT INTO experience
                (exp_num, user_num, resume_num, job_num,
                 exp_company_name, exp_start_date, exp_end_date, exp_desc)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?)
                """);

            pstmt.setLong(++cnt, exp_num);
            pstmt.setLong(++cnt, vo.getUser_num());
            pstmt.setLong(++cnt, vo.getResume_num());
            pstmt.setInt(++cnt, vo.getJob_num());
            pstmt.setString(++cnt, vo.getExp_company_name());
            pstmt.setDate(++cnt, vo.getExp_start_date());
            pstmt.setDate(++cnt, vo.getExp_end_date());
            pstmt.setString(++cnt, vo.getExp_desc());

            pstmt.executeUpdate();
            System.out.println("[DAO] experience 저장 성공! exp_num = " + exp_num);

        } catch (Exception e) {
            System.out.println("[DAO insertExperienceWithConn] 실패: " + e.getMessage());
            throw new Exception(e);
        } finally {
            DBUtil.executeClose(rs, pstmt, null);
        }
    }
}
