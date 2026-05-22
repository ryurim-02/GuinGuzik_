package kr.inbox.action;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import kr.util.DBUtil;

public class InboxDAO {

	private static InboxDAO instance = new InboxDAO();

	public static InboxDAO getInstance() {
		return instance;
	}

	private InboxDAO() {}

	// 안 읽은 일반 알림 개수
	public int getUnreadInboxCount(int receiverNum) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		String sql = null;
		int count = 0;

		try {
			conn = DBUtil.getConnection();

			sql = "SELECT COUNT(*) FROM INBOX "
				+ "WHERE RECEIVER_NUM = ? "
				+ "AND IS_READ = 'N'";

			pstmt = conn.prepareStatement(sql);
			pstmt.setInt(1, receiverNum);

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
}
