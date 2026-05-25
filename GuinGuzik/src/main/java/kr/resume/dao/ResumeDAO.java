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
                vo.setUser_num(rs.getLong("user_num"));

                vo.setResume_title(rs.getString("resume_title"));
                vo.setResume_education(rs.getString("resume_education"));
                vo.setResume_introduce(rs.getString("resume_introduce"));
                vo.setResume_skill(rs.getString("resume_skill"));

                vo.setJob_num(rs.getLong("job_num"));

                vo.setIs_opened(rs.getString("is_opened"));
                vo.setIs_deleted(rs.getString("is_deleted"));

                vo.setResume_created_at(rs.getDate("resume_created_at"));
                vo.setResume_modify_at(rs.getDate("resume_modify_dt"));

                // ★ 경력 목록까지 추가
                vo.setCareerList(
                    getCareerListFromExperience(
                        vo.getUser_num(),
                        vo.getResume_num()
                    )
                );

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
    // 이력서 상세 조회 (수정 폼용 - 모든 필드 + 경력 목록 로딩)
    // ══════════════════════════════
    public ResumeVO getResume(long resume_num) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        ResumeVO vo = null;

        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement(
                "SELECT * FROM user_resume WHERE resume_num = ?");
            pstmt.setLong(1, resume_num);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                vo = new ResumeVO();
                vo.setResume_num(rs.getLong("resume_num"));
                vo.setUser_num(rs.getLong("user_num"));
                vo.setResume_title(rs.getString("resume_title"));
                vo.setResume_education(rs.getString("resume_education"));
                vo.setResume_introduce(rs.getString("resume_introduce"));
                vo.setResume_skill(rs.getString("resume_skill"));
                vo.setJob_num(rs.getLong("job_num"));
                vo.setIs_opened(rs.getString("is_opened"));
                vo.setResume_created_at(rs.getDate("resume_created_at"));

                // ★ 경력 목록 로딩 (EXPERIENCE 테이블)
                vo.setCareerList(getCareerListFromExperience(vo.getUser_num(), resume_num));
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

            pstmt = conn.prepareStatement("SELECT resume_seq.NEXTVAL FROM dual");
            rs = pstmt.executeQuery();
            if (rs.next()) {
                resume_num = rs.getLong(1);
                System.out.println("[DAO] resume_seq.NEXTVAL = " + resume_num);
            }

            pstmt2 = conn.prepareStatement("""
                INSERT INTO user_resume
                (resume_num, user_num, resume_title, resume_education, resume_introduce, resume_skill,
                 job_num, is_opened)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?)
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
            DBUtil.executeClose(rs, pstmt, null);
            DBUtil.executeClose(null, pstmt2, null);
            DBUtil.executeClose(null, pstmt3, conn);
        }
        return resume_num;
    }
    
    //이력서를 통한 지원하기에서 가져온 이력서가 세션에 저장된 사용자 번호의 것인지 검사하는 메서드
    public boolean checkResumeOwner(long resume_num, long user_num) throws Exception {
    	Connection conn = null;
    	PreparedStatement pstmt = null;
    	ResultSet rs = null;
    	String sql = null;
    	int cnt = 0;
    	boolean check = false;
    	
    	try {
    		conn = DBUtil.getConnection();
    		sql = "SELECT COUNT(*) FROM user_resume WHERE resume_num=? AND user_num = ?";
    		pstmt = conn.prepareStatement(sql);
    		
    		pstmt.setLong(++cnt, resume_num);
    		pstmt.setLong(++cnt, user_num);
    		rs = pstmt.executeQuery();
    		if(rs.next()) {
    			if(rs.getInt(1) > 0) {
    				check = true;
    			}
    		}
    		
    	}catch(Exception e) {
    		throw new Exception(e);
    	}finally {
    		DBUtil.executeClose(rs, pstmt, conn);
    	}
    	
    	return check;
    }

    // ══════════════════════════════
    // 이력서 수정 (user_resume 테이블 전체 필드 업데이트)
    // ══════════════════════════════
    public void updateResume(ResumeVO vo) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        int cnt = 0;

        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement("""
                UPDATE user_resume
                SET resume_title    = ?,
                    resume_education = ?,
                    resume_introduce = ?,
                    resume_skill     = ?,
                    job_num          = ?,
                    is_opened        = ?,
                    resume_modify_dt = SYSDATE
                WHERE resume_num = ? AND user_num = ?
                """);
            pstmt.setString(++cnt, vo.getResume_title());
            pstmt.setString(++cnt, vo.getResume_education());
            pstmt.setString(++cnt, vo.getResume_introduce());
            pstmt.setString(++cnt, vo.getResume_skill());
            pstmt.setLong(++cnt,   vo.getJob_num());
            pstmt.setString(++cnt, vo.getIs_opened() != null ? vo.getIs_opened() : "N");
            pstmt.setLong(++cnt,   vo.getResume_num());
            pstmt.setLong(++cnt,   vo.getUser_num());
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

            pstmt = conn.prepareStatement(
                "DELETE FROM experience WHERE user_num = ? AND resume_num = ?");
            pstmt.setLong(1, user_num);
            pstmt.setLong(2, resume_num);
            pstmt.executeUpdate();

            pstmt2 = conn.prepareStatement(
                "DELETE FROM user_resume WHERE resume_num = ? AND user_num = ?");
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
    // EXPERIENCE 테이블에서 경력 목록 조회
    // ══════════════════════════════
    public List<CareerVO> getCareerListFromExperience(long user_num, long resume_num) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<CareerVO> list = new ArrayList<>();

        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement("""
                SELECT exp_num, job_num, exp_company_name,
                       exp_start_date, exp_end_date, exp_desc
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
                c.setJob_num(rs.getInt("job_num"));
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
            pstmt.setInt(++cnt,  vo.getJob_num());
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
                "SELECT COUNT(*) FROM user_resume WHERE user_num = ?");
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

    // ══════════════════════════════
    // Connection 공유 버전 (insertExperienceWithConn)
    // ══════════════════════════════
    public void insertExperienceWithConn(ExperienceVO vo, Connection conn) throws Exception {
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        long exp_num = 0;
        int cnt = 0;

        try {
            System.out.println("[DAO insertExperienceWithConn] resume_num="
                             + vo.getResume_num() + ", user_num=" + vo.getUser_num());

            if (vo.getResume_num() <= 0) {
                throw new Exception("resume_num이 0입니다! FK 에러 발생 예정");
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
            pstmt.setInt(++cnt,  vo.getJob_num() > 0 ? vo.getJob_num() : 0);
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
            DBUtil.executeClose(rs, pstmt, null);
        }
    }

    // ══════════════════════════════
    // Connection 공유 버전 (insertResumeWithConn)
    // ══════════════════════════════
    public long insertResumeWithConn(ResumeVO vo, Connection conn) throws Exception {
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        long resume_num = 0;
        int cnt = 0;

        try {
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
            DBUtil.executeClose(rs, pstmt, null);
        }
        return resume_num;
    }
    
 // ── 기업용 - 구직자의 공개된 최근 이력서 1개 조회
    public ResumeVO getPublicResume(long user_num) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        ResumeVO vo = null;

        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement("""
                SELECT *
                FROM user_resume
                WHERE user_num = ?
                AND is_opened = 'Y'
                AND NVL(is_deleted, 'N') = 'N'
                ORDER BY resume_created_at DESC
                FETCH FIRST 1 ROWS ONLY
                """);
            pstmt.setLong(1, user_num);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                vo = new ResumeVO();
                vo.setResume_num(rs.getLong("resume_num"));
                vo.setUser_num(rs.getLong("user_num"));
                vo.setResume_title(rs.getString("resume_title"));
                vo.setResume_education(rs.getString("resume_education"));
                vo.setResume_introduce(rs.getString("resume_introduce"));
                vo.setResume_skill(rs.getString("resume_skill"));
                vo.setJob_num(rs.getLong("job_num"));
                vo.setIs_opened(rs.getString("is_opened"));
                vo.setResume_created_at(rs.getDate("resume_created_at"));
                vo.setCareerList(getCareerListFromExperience(vo.getUser_num(), vo.getResume_num()));
            }
        } catch (Exception e) {
            throw new Exception(e);
        } finally {
            DBUtil.executeClose(rs, pstmt, conn);
        }
        return vo;
    }
}
