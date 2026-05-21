package kr.apply.action;
 
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
 
import kr.util.DBUtil;
 
public class ApplyDAO {
	private static ApplyDAO instance = new ApplyDAO();
	public static ApplyDAO getInstance() { return instance; }
	private ApplyDAO() {}
 
	// ── 공고 지원 여부 체크
	public boolean checkApply(long user_num, long post_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		boolean check = false;
		try {
			conn = DBUtil.getConnection();
			pstmt = conn.prepareStatement(
				"SELECT COUNT(*) FROM job_application WHERE post_num=? AND user_num=?");
			pstmt.setLong(1, post_num);
			pstmt.setLong(2, user_num);
			rs = pstmt.executeQuery();
			if (rs.next() && rs.getInt(1) > 0) check = true;
		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}
		return check;
	}
 
	// ── 공고 지원
	public void insertApply(ApplyVO apply) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		int cnt = 0;
		try {
			conn = DBUtil.getConnection();
			pstmt = conn.prepareStatement("""
				INSERT INTO job_application (apply_num,post_num,user_num,resume_num)
				VALUES (job_app_seq.nextval,?,?,?)
				""");
			pstmt.setLong(++cnt, apply.getPost_num());
			pstmt.setLong(++cnt, apply.getUser_num());
			pstmt.setLong(++cnt, apply.getResume_num());
			pstmt.executeUpdate();
		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}
 
	// ── 지원 목록 조회 (최신순, 공고명+기업명 JOIN)
	public List<ApplyVO> getApplyList(long user_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		List<ApplyVO> list = new ArrayList<>();
		try {
			conn = DBUtil.getConnection();
			pstmt = conn.prepareStatement("""
				SELECT a.apply_num, a.post_num, a.user_num, a.resume_num,
				       a.apply_status, a.apply_date, a.is_read, a.apply_memo,
				       p.post_title,
				       cp.company_name
				FROM job_application a
				LEFT JOIN job_post p       ON a.post_num = p.post_num
				LEFT JOIN company_profile cp ON p.company_num = cp.company_num
				WHERE a.user_num = ?
				ORDER BY a.apply_date DESC
				""");
			pstmt.setLong(1, user_num);
			rs = pstmt.executeQuery();
			while (rs.next()) {
				ApplyVO vo = new ApplyVO();
				vo.setApply_num(rs.getLong("apply_num"));
				vo.setPost_num(rs.getLong("post_num"));
				vo.setUser_num(rs.getLong("user_num"));
				vo.setResume_num(rs.getLong("resume_num"));
				vo.setApply_status(rs.getString("apply_status"));
				vo.setApply_date(rs.getDate("apply_date"));
				vo.setIs_read(rs.getString("is_read"));
				vo.setApply_memo(rs.getString("apply_memo"));
				vo.setPost_title(rs.getString("post_title"));
				vo.setCompany_name(rs.getString("company_name"));
				list.add(vo);
			}
		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}
		return list;
	}
 
	// ── 최근 지원 N건 조회 (마이페이지용)
	public List<ApplyVO> getRecentApplyList(long user_num, int limit) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		String sql = null;
		List<ApplyVO> list = new ArrayList<>();
		try {
			conn = DBUtil.getConnection();
			sql = """
					SELECT a.apply_num, a.post_num, a.apply_status, a.apply_date,
				       p.post_title, cp.company_name
				FROM job_application a
				LEFT JOIN job_post p         ON a.post_num = p.post_num
				LEFT JOIN company_profile cp ON p.company_num = cp.company_num
				WHERE a.user_num = ?
				ORDER BY a.apply_date DESC
				FETCH FIRST ? ROWS ONLY
					""";
			pstmt = conn.prepareStatement(sql);			
			pstmt.setLong(1, user_num);
			pstmt.setInt(2, limit);
			rs = pstmt.executeQuery();
			while (rs.next()) {
				ApplyVO vo = new ApplyVO();
				vo.setApply_num(rs.getLong("apply_num"));
				vo.setPost_num(rs.getLong("post_num"));
				vo.setApply_status(rs.getString("apply_status"));
				vo.setApply_date(rs.getDate("apply_date"));
				vo.setPost_title(rs.getString("post_title"));
				vo.setCompany_name(rs.getString("company_name"));
				list.add(vo);
			}
		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}
		return list;
	}
	
	public List<Long> getAppliedPostList(long user_num)
			throws Exception {

		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;

		List<Long> list = new ArrayList<Long>();

		try {
			conn = DBUtil.getConnection();

			String sql = """
					SELECT post_num
					FROM job_application
					WHERE user_num = ?
					""";

			pstmt = conn.prepareStatement(sql);

			pstmt.setLong(1, user_num);

			rs = pstmt.executeQuery();

			while(rs.next()) {
				list.add(rs.getLong("post_num"));
			}

		}catch(Exception e) {
			throw new Exception(e);

		}finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return list;
	}
 
	// ── 지원 수 조회 (마이페이지 통계)
	public int getApplyCount(long user_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		int count = 0;
		try {
			conn = DBUtil.getConnection();
			pstmt = conn.prepareStatement(
				"SELECT COUNT(*) FROM job_application WHERE user_num = ?");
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
 