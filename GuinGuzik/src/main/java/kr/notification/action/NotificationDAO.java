package kr.notification.action;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import kr.util.DBUtil;

public class NotificationDAO {

	private static NotificationDAO instance = new NotificationDAO();

	public static NotificationDAO getInstance() {
		return instance;
	}

	private NotificationDAO() {}

	public void insertNotification(NotificationVO noti) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;

		String sql = "INSERT INTO NOTIFICATION "
				+ "(NOTI_NUM, RECEIVER_NUM, RECEIVER_TYPE, SENDER_NUM, NOTI_TYPE, "
				+ "NOTI_TITLE, NOTI_CONTENT, TARGET_TYPE, TARGET_NUM, TARGET_URL, "
				+ "IMPORTANCE, IS_READ, CREATED_AT) "
				+ "VALUES (SEQ_NOTIFICATION.NEXTVAL, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'N', SYSDATE)";

		try {
			conn = DBUtil.getConnection();
			pstmt = conn.prepareStatement(sql);

			pstmt.setInt(1, noti.getReceiver_num());
			pstmt.setString(2, noti.getReceiver_type());
			pstmt.setInt(3, noti.getSender_num());
			pstmt.setString(4, noti.getNoti_type());
			pstmt.setString(5, noti.getNoti_title());
			pstmt.setString(6, noti.getNoti_content());
			pstmt.setString(7, noti.getTarget_type());
			pstmt.setInt(8, noti.getTarget_num());
			pstmt.setString(9, noti.getTarget_url());
			pstmt.setString(10, noti.getImportance());

			pstmt.executeUpdate();

		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}

	public int getUnreadCount(int receiver_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		int count = 0;

		String sql = "SELECT COUNT(*) FROM NOTIFICATION "
				+ "WHERE RECEIVER_NUM=? AND IS_READ='N'";

		try {
			conn = DBUtil.getConnection();
			pstmt = conn.prepareStatement(sql);
			pstmt.setInt(1, receiver_num);

			rs = pstmt.executeQuery();

			if (rs.next()) {
				count = rs.getInt(1);
			}

		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return count;
	}

	public List<NotificationVO> getNotificationList(int receiver_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		List<NotificationVO> list = new ArrayList<NotificationVO>();

		String sql = "SELECT * FROM NOTIFICATION "
				+ "WHERE RECEIVER_NUM=? "
				+ "ORDER BY CREATED_AT DESC "
				+ "FETCH FIRST 10 ROWS ONLY";

		try {
			conn = DBUtil.getConnection();
			pstmt = conn.prepareStatement(sql);
			pstmt.setInt(1, receiver_num);

			rs = pstmt.executeQuery();

			while (rs.next()) {
				NotificationVO noti = new NotificationVO();

				noti.setNoti_num(rs.getInt("NOTI_NUM"));
				noti.setReceiver_num(rs.getInt("RECEIVER_NUM"));
				noti.setReceiver_type(rs.getString("RECEIVER_TYPE"));
				noti.setSender_num(rs.getInt("SENDER_NUM"));
				noti.setNoti_type(rs.getString("NOTI_TYPE"));
				noti.setNoti_title(rs.getString("NOTI_TITLE"));
				noti.setNoti_content(rs.getString("NOTI_CONTENT"));
				noti.setTarget_type(rs.getString("TARGET_TYPE"));
				noti.setTarget_num(rs.getInt("TARGET_NUM"));
				noti.setTarget_url(rs.getString("TARGET_URL"));
				noti.setImportance(rs.getString("IMPORTANCE"));
				noti.setIs_read(rs.getString("IS_READ"));
				noti.setCreated_at(rs.getDate("CREATED_AT"));

				list.add(noti);
			}

		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return list;
	}

	public void readNotification(int noti_num, int receiver_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;

		String sql = "UPDATE NOTIFICATION "
				+ "SET IS_READ='Y' "
				+ "WHERE NOTI_NUM=? AND RECEIVER_NUM=?";

		try {
			conn = DBUtil.getConnection();
			pstmt = conn.prepareStatement(sql);
			pstmt.setInt(1, noti_num);
			pstmt.setInt(2, receiver_num);

			pstmt.executeUpdate();

		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}
}
