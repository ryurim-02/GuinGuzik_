package kr.chat.action;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import kr.util.DBUtil;

public class ChatDAO {
	private static ChatDAO instance = new ChatDAO();

	public static ChatDAO getInstance() {
		return instance;
	}

	private ChatDAO() {}



	// 채팅방 존재 여부 확인
	public int checkChatRoom(int user_num, int company_num, int post_num) throws Exception {

		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;

		int room_num = 0;

		String sql = "SELECT room_num FROM chat_room "
				   + "WHERE user_num=? AND company_num=? AND post_num=?";

		try {
			conn = DBUtil.getConnection();
			pstmt = conn.prepareStatement(sql);

			pstmt.setInt(1, user_num);
			pstmt.setInt(2, company_num);
			pstmt.setInt(3, post_num);

			rs = pstmt.executeQuery();

			if(rs.next()) {
				room_num = rs.getInt("room_num");
			}

		}catch(Exception e) {
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return room_num;
	}



	// 채팅방 생성
	public int createChatRoom(ChatRoomVO room) throws Exception {

		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;

		int room_num = 0;

		String sql = "INSERT INTO chat_room "
				   + "(room_num,user_num,company_num,post_num,create_date) "
				   + "VALUES(chat_room_seq.nextval,?,?,?,SYSDATE)";

		try {
			conn = DBUtil.getConnection();

			pstmt = conn.prepareStatement(sql);

			pstmt.setInt(1, room.getUser_num());
			pstmt.setInt(2, room.getCompany_num());
			pstmt.setInt(3, room.getPost_num());

			pstmt.executeUpdate();

			pstmt.close();

			sql = "SELECT chat_room_seq.currval FROM dual";

			pstmt = conn.prepareStatement(sql);

			rs = pstmt.executeQuery();

			if(rs.next()) {
				room_num = rs.getInt(1);
			}

		}catch(Exception e) {
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return room_num;
	}
	// 기존 채팅방이 있으면 반환, 없으면 새로 생성
	public int getOrCreateChatRoom(int user_num, int company_num, int post_num) throws Exception {
	    int room_num = checkChatRoom(user_num, company_num, post_num);

	    if(room_num == 0) {
	        ChatRoomVO room = new ChatRoomVO();
	        room.setUser_num(user_num);
	        room.setCompany_num(company_num);
	        room.setPost_num(post_num);

	        room_num = createChatRoom(room);
	    }

	    return room_num;
	}
	// 메시지 저장
	public void insertMessage(ChatMessageVO message) throws Exception {

		Connection conn = null;
		PreparedStatement pstmt = null;

		String sql = "INSERT INTO chat_message "
				   + "(msg_num, room_num, sender_num, msg_content, is_read, send_date) "
				   + "VALUES(chat_message_seq.nextval, ?, ?, ?, 'N', SYSDATE)";

		try {
			conn = DBUtil.getConnection();

			pstmt = conn.prepareStatement(sql);

			pstmt.setInt(1, message.getRoom_num());
			pstmt.setInt(2, message.getSender_num());
			pstmt.setString(3, message.getMsg_content());

			pstmt.executeUpdate();

		}catch(Exception e) {
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}
	// 메시지 목록 조회
	public List<ChatMessageVO> getMessageList(int room_num) throws Exception {

		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;

		List<ChatMessageVO> list = new ArrayList<ChatMessageVO>();

		String sql = "SELECT msg_num, room_num, sender_num, msg_content, is_read, send_date, "
				   + "CASE WHEN is_read = 'N' THEN 1 ELSE 0 END AS unread_count, "
				   + "TO_CHAR(send_date, 'AM HH:MI', 'NLS_DATE_LANGUAGE=KOREAN') AS send_time "
				   + "FROM chat_message "
				   + "WHERE room_num=? "
				   + "ORDER BY send_date ASC";

		try {
			conn = DBUtil.getConnection();

			pstmt = conn.prepareStatement(sql);

			pstmt.setInt(1, room_num);

			rs = pstmt.executeQuery();

			while(rs.next()) {

				ChatMessageVO message = new ChatMessageVO();

				message.setMsg_num(rs.getInt("msg_num"));
				message.setRoom_num(rs.getInt("room_num"));
				message.setSender_num(rs.getInt("sender_num"));
				message.setMsg_content(rs.getString("msg_content"));
				message.setIs_read(rs.getString("is_read"));
				message.setSend_date(rs.getDate("send_date"));
				message.setSend_time(rs.getString("send_time"));
				message.setUnread_count(rs.getInt("unread_count"));

				list.add(message);
			}

		}catch(Exception e) {
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return list;
	}
	// 로그인 회원의 채팅방 목록 조회
	public List<ChatRoomVO> getChatRoomList(int login_user_num, int user_auth) throws Exception {

		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;

		List<ChatRoomVO> list = new ArrayList<ChatRoomVO>();

		String sql = null;

		// 구직자
		if(user_auth == 2) {
			sql = "SELECT cr.room_num, cr.user_num, cr.company_num, cr.post_num, cr.create_date, "
			    + "       cp.company_name, jp.post_title, "
			    + "       (SELECT msg_content FROM chat_message "
			    + "        WHERE room_num = cr.room_num "
			    + "        ORDER BY send_date DESC FETCH FIRST 1 ROWS ONLY) AS last_message, "
			    + "       (SELECT send_date FROM chat_message "
			    + "        WHERE room_num = cr.room_num "
			    + "        ORDER BY send_date DESC FETCH FIRST 1 ROWS ONLY) AS last_send_date, "
			    + "       CASE "
			    + "           WHEN TRUNC((SELECT send_date FROM chat_message "
			    + "                       WHERE room_num = cr.room_num "
			    + "                       ORDER BY send_date DESC FETCH FIRST 1 ROWS ONLY)) = TRUNC(SYSDATE) "
			    + "           THEN TO_CHAR((SELECT send_date FROM chat_message "
			    + "                         WHERE room_num = cr.room_num "
			    + "                         ORDER BY send_date DESC FETCH FIRST 1 ROWS ONLY), "
			    + "                        'AM HH:MI', 'NLS_DATE_LANGUAGE=KOREAN') "
			    + "           WHEN TRUNC((SELECT send_date FROM chat_message "
			    + "                       WHERE room_num = cr.room_num "
			    + "                       ORDER BY send_date DESC FETCH FIRST 1 ROWS ONLY)) = TRUNC(SYSDATE - 1) "
			    + "           THEN '어제' "
			    + "           ELSE TO_CHAR((SELECT send_date FROM chat_message "
			    + "                         WHERE room_num = cr.room_num "
			    + "                         ORDER BY send_date DESC FETCH FIRST 1 ROWS ONLY), "
			    + "                        'YYYY-MM-DD') "
			    + "       END AS last_send_time, "
			    + "       (SELECT COUNT(*) "
			    + "        FROM chat_message "
			    + "        WHERE room_num = cr.room_num "
			    + "        AND sender_num != ? "
			    + "        AND is_read = 'N') AS unread_count "
			    + "FROM chat_room cr "
			    + "JOIN company_profile cp ON cr.company_num = cp.company_num "
			    + "JOIN job_post jp ON cr.post_num = jp.post_num "
			    + "WHERE cr.user_num = ? "
			    + "ORDER BY NVL((SELECT MAX(send_date) FROM chat_message WHERE room_num = cr.room_num), cr.create_date) DESC";
		}

		// 기업
		if(user_auth == 3) {
			sql = "SELECT cr.room_num, cr.user_num, cr.company_num, cr.post_num, cr.create_date, "
			    + "       ud.user_name, jp.post_title, "
			    + "       (SELECT msg_content FROM chat_message "
			    + "        WHERE room_num = cr.room_num "
			    + "        ORDER BY send_date DESC FETCH FIRST 1 ROWS ONLY) AS last_message, "
			    + "       (SELECT send_date FROM chat_message "
			    + "        WHERE room_num = cr.room_num "
			    + "        ORDER BY send_date DESC FETCH FIRST 1 ROWS ONLY) AS last_send_date, "
			    + "       CASE "
			    + "           WHEN TRUNC((SELECT send_date FROM chat_message "
			    + "                       WHERE room_num = cr.room_num "
			    + "                       ORDER BY send_date DESC FETCH FIRST 1 ROWS ONLY)) = TRUNC(SYSDATE) "
			    + "           THEN TO_CHAR((SELECT send_date FROM chat_message "
			    + "                         WHERE room_num = cr.room_num "
			    + "                         ORDER BY send_date DESC FETCH FIRST 1 ROWS ONLY), "
			    + "                        'AM HH:MI', 'NLS_DATE_LANGUAGE=KOREAN') "
			    + "           WHEN TRUNC((SELECT send_date FROM chat_message "
			    + "                       WHERE room_num = cr.room_num "
			    + "                       ORDER BY send_date DESC FETCH FIRST 1 ROWS ONLY)) = TRUNC(SYSDATE - 1) "
			    + "           THEN '어제' "
			    + "           ELSE TO_CHAR((SELECT send_date FROM chat_message "
			    + "                         WHERE room_num = cr.room_num "
			    + "                         ORDER BY send_date DESC FETCH FIRST 1 ROWS ONLY), "
			    + "                        'YYYY-MM-DD') "
			    + "       END AS last_send_time, "
			    + "       (SELECT COUNT(*) "
			    + "        FROM chat_message "
			    + "        WHERE room_num = cr.room_num "
			    + "        AND sender_num != ? "
			    + "        AND is_read = 'N') AS unread_count "
					    
			    + "FROM chat_room cr "
			    + "JOIN user_detail ud ON cr.user_num = ud.user_num "
			    + "JOIN job_post jp ON cr.post_num = jp.post_num "
			    + "WHERE cr.company_num = ? "
			    + "ORDER BY NVL((SELECT MAX(send_date) FROM chat_message WHERE room_num = cr.room_num), cr.create_date) DESC";
		}

		try {
			conn = DBUtil.getConnection();

			pstmt = conn.prepareStatement(sql);
			pstmt.setInt(1, login_user_num);
			pstmt.setInt(2, login_user_num);

			rs = pstmt.executeQuery();

			while(rs.next()) {
				ChatRoomVO room = new ChatRoomVO();

				room.setRoom_num(rs.getInt("room_num"));
				room.setUser_num(rs.getInt("user_num"));
				room.setCompany_num(rs.getInt("company_num"));
				room.setPost_num(rs.getInt("post_num"));
				room.setCreate_date(rs.getDate("create_date"));
				room.setPost_title(rs.getString("post_title"));
				room.setLast_message(rs.getString("last_message"));
				room.setLast_send_date(rs.getDate("last_send_date"));
				room.setLast_send_time(rs.getString("last_send_time"));
				room.setUnread_count(rs.getInt("unread_count"));

				if(user_auth == 2) {
					room.setCompany_name(rs.getString("company_name"));
				}

				if(user_auth == 3) {
					room.setUser_name(rs.getString("user_name"));
				}

				list.add(room);
			}

		}catch(Exception e) {
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return list;
	}
	// 메시지 읽음 처리
	public void updateReadCheck(int room_num, int login_user_num) throws Exception {

		Connection conn = null;
		PreparedStatement pstmt = null;

		String sql = "UPDATE chat_message "
				   + "SET is_read = 'Y' "
				   + "WHERE room_num = ? "
				   + "AND sender_num != ? "
				   + "AND is_read = 'N'";

		try {
			conn = DBUtil.getConnection();

			pstmt = conn.prepareStatement(sql);

			pstmt.setInt(1, room_num);
			pstmt.setInt(2, login_user_num);

			pstmt.executeUpdate();

		}catch(Exception e) {
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}
	// 내가 보낸 메시지 안읽음 여부 확인
	public int getUnreadCountByMessage(int msg_num) throws Exception {

		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;

		int count = 0;

		String sql = "SELECT COUNT(*) "
				   + "FROM chat_message "
				   + "WHERE msg_num = ? "
				   + "AND is_read = 'N'";

		try {
			conn = DBUtil.getConnection();

			pstmt = conn.prepareStatement(sql);

			pstmt.setInt(1, msg_num);

			rs = pstmt.executeQuery();

			if(rs.next()) {
				count = rs.getInt(1);
			}

		}catch(Exception e) {
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return count;
	}
	public int getReceiverNum(int room_num, int sender_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;

		int receiver_num = 0;

		String sql = "SELECT user_num, company_num "
				   + "FROM chat_room "
				   + "WHERE room_num = ?";

		try {
			conn = DBUtil.getConnection();
			pstmt = conn.prepareStatement(sql);
			pstmt.setInt(1, room_num);

			rs = pstmt.executeQuery();

			if (rs.next()) {
				int user_num = rs.getInt("user_num");
				int company_num = rs.getInt("company_num");

				if (sender_num == user_num) {
					receiver_num = company_num;
				} else {
					receiver_num = user_num;
				}
			}

		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return receiver_num;
	}
	
	// 로그인 회원의 안읽은 채팅 총 개수
	public int getUnreadChatTotalCount(int loginUserNum) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		int count = 0;

		String sql = "SELECT COUNT(*) "
				   + "FROM chat_message m "
				   + "JOIN chat_room r ON m.room_num = r.room_num "
				   + "WHERE m.is_read = 'N' "
				   + "AND m.sender_num <> ? "
				   + "AND (r.user_num = ? OR r.company_num = ?)";

		try {
			conn = DBUtil.getConnection();
			pstmt = conn.prepareStatement(sql);
			pstmt.setInt(1, loginUserNum);
			pstmt.setInt(2, loginUserNum);
			pstmt.setInt(3, loginUserNum);

			rs = pstmt.executeQuery();

			if (rs.next()) {
				count = rs.getInt(1);
			}
		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return count;
	}
}