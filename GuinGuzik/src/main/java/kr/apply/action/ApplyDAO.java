package kr.apply.action;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import kr.util.DBUtil;

public class ApplyDAO {
	private static ApplyDAO instance = new ApplyDAO();
	public static ApplyDAO getInstance () {
		return instance;
	}
	
	private ApplyDAO() {}
	
	//공고 지원 여부 체크 (이미 지원을 하였다면 true 아니면 false를 반환 한다.)
	public boolean checkApply(long user_num, long post_num) throws Exception{
		Connection conn = null;
		PreparedStatement pstmt = null;
		String sql = null;
		ResultSet rs = null;
		boolean check = false;
		
		try {
			conn = DBUtil.getConnection();
			sql = "SELECT COUNT(*) FROM job_application WHERE post_num =? and user_num = ?";
			
			pstmt = conn.prepareStatement(sql);
			pstmt.setLong(1, post_num);
			pstmt.setLong(2, user_num);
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
	//공고 지원
	public void insertApply(ApplyVO apply) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		String sql = null;
		int cnt = 0;
		
		try {
			conn = DBUtil.getConnection();
			sql = """
					INSERT INTO job_application (apply_num,post_num,user_num,resume_num)
					VALUES (job_app_seq.nextval,?,?,?)
					""";
			pstmt = conn.prepareStatement(sql);
			pstmt.setLong(++cnt, apply.getPost_num());
			pstmt.setLong(++cnt, apply.getUser_num());
			pstmt.setLong(++cnt, apply.getResume_num());
			
			pstmt.executeUpdate();
		}catch(Exception e) {
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}
}
