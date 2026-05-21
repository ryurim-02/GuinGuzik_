package kr.bookmark.action;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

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
}
