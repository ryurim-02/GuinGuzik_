package kr.bookmark.action;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import kr.util.DBUtil;

public class UserBookmarkDAO {
	
	//싱글톤 패턴
	private static UserBookmarkDAO instance = new UserBookmarkDAO();
	
	public static UserBookmarkDAO getInstance() {
		return instance;
	}
	
	private UserBookmarkDAO () {}
	
	//북마크 존재 여부 검사
	public boolean checkBookmark(long post_num, long user_num)
												throws Exception{

		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;

		String sql = null;

		boolean check = false;

		try {

			conn = DBUtil.getConnection();

			sql = """
				SELECT COUNT(*)
				FROM user_bookmark
				WHERE post_num = ?
				AND user_num = ?
				""";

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
	//북마크 추가
	public void insertUserBookmark (long post_num, long user_num) throws Exception{
		Connection conn = null;
		PreparedStatement pstmt = null;
		String sql = null;
		
		try {
			conn = DBUtil.getConnection();
			sql = "INSERT INTO user_bookmark (bm_num,user_num,post_num) VALUES (user_bookmark_seq.nextval,?,?)";
			pstmt = conn.prepareStatement(sql);
			pstmt.setLong(1, user_num);
			pstmt.setLong(2, post_num);
			pstmt.executeUpdate();
		}catch(Exception e) {
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}
	//북마크 삭제
	public void deleteUserBookmark(long post_num,
									long user_num)
									throws Exception{

		Connection conn = null;
		PreparedStatement pstmt = null;

		String sql = null;

		try {

			conn = DBUtil.getConnection();

			sql = """
				DELETE FROM user_bookmark
				WHERE post_num = ?
				AND user_num = ?
				""";

			pstmt = conn.prepareStatement(sql);

			pstmt.setLong(1, post_num);
			pstmt.setLong(2, user_num);

			pstmt.executeUpdate();

		}catch(Exception e) {

			throw new Exception(e);

		}finally {

			DBUtil.executeClose(null, pstmt, conn);
		}
	}
	// UserBookmarkDAO.java에 추가
	public List<UserBookmarkVO> selectBookmarkList(long user_num) throws Exception {
	    Connection conn = null;
	    PreparedStatement pstmt = null;
	    ResultSet rs = null;
	    List<UserBookmarkVO> list = new ArrayList<>();

	    try {
	        conn = DBUtil.getConnection();
	        // user_bookmark 테이블과 job_post 테이블을 조인해서 공고 정보도 가져옴
	        String sql = """
	                SELECT b.bm_num, b.user_num, b.post_num, b.bm_date,
	                       j.post_title, j.post_status, cp.company_name,
	                       TRUNC(j.end_date) - TRUNC(SYSDATE) AS days_left
	                FROM user_bookmark b
	                JOIN job_post j ON b.post_num = j.post_num
	                JOIN company_profile cp ON j.company_num = cp.company_num
	                WHERE b.user_num = ?
	                ORDER BY b.bm_date DESC
	                """;
	        pstmt = conn.prepareStatement(sql);
	        pstmt.setLong(1, user_num);
	        rs = pstmt.executeQuery();
 
	        while (rs.next()) {
	            UserBookmarkVO vo = new UserBookmarkVO();
	            vo.setBm_num(rs.getLong("bm_num"));
	            vo.setUser_num(rs.getLong("user_num"));
	            vo.setPost_num(rs.getLong("post_num"));
	            vo.setBm_date(rs.getDate("bm_date"));
	            vo.setPost_title(rs.getString("post_title"));  
	            vo.setCompany_name(rs.getString("company_name")); 
	            vo.setPost_status(rs.getString("post_status"));
	            vo.setDays_left(rs.getLong("days_left"));
	            list.add(vo);
	        }
	    } catch (Exception e) {
	        throw new Exception(e);
	    } finally {
	        DBUtil.executeClose(rs, pstmt, conn);
	    }
	    return list;
	}
	// UserBookmarkDAO.java 파일에 추가할 메서드
	public int selectBookmarkCount(long user_num) throws Exception {
	    Connection conn = null;
	    PreparedStatement pstmt = null;
	    ResultSet rs = null;
	    int count = 0;

	    try {
	        conn = DBUtil.getConnection();
	        
	        // 해당 유저의 관심 공고 총 개수를 구하는 SQL
	        String sql = "SELECT COUNT(*) FROM user_bookmark WHERE user_num = ?";
	        
	        pstmt = conn.prepareStatement(sql);
	        pstmt.setLong(1, user_num);
	        
	        rs = pstmt.executeQuery();
	        if (rs.next()) {
	            count = rs.getInt(1);
	        }
	    } catch (Exception e) {
	        throw new Exception(e);
	    } finally {
	        DBUtil.executeClose(rs, pstmt, conn);
	    }
	    return count;
	}
	public void deleteBookmark(long user_num, long post_num) throws Exception {
	    Connection conn = null;
	    PreparedStatement pstmt = null;
	    try {
	        conn = DBUtil.getConnection();
	        String sql = "DELETE FROM user_bookmark WHERE user_num = ? AND post_num = ?";
	        pstmt = conn.prepareStatement(sql);
	        pstmt.setLong(1, user_num);
	        pstmt.setLong(2, post_num);
	        pstmt.executeUpdate();
	    } finally {
	        if (pstmt != null) pstmt.close();
	        if (conn != null) conn.close();
	    }
	}
}
