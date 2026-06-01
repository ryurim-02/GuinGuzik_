package kr.member.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import org.mindrot.jbcrypt.BCrypt;
import kr.admin.action.AdminMainVO;

import kr.util.DBUtil;

public class MemberDAO {
	// 싱글턴 패턴
	private static MemberDAO instance = new MemberDAO();
	public static MemberDAO getInstance() { return instance; }
	private MemberDAO() {}

	// ══════════════════════════════════════════
	// 회원 가입 (★ job_num, region_num 추가)
	// USER_ACCOUNT : USER_NUM(PK), USER_ID, USER_AUTH
	// USER_DETAIL  : USER_NUM(FK), USER_ID, USER_PASSWD, USER_NAME ...
	// ══════════════════════════════════════════
	public long insertMember(MemberVO member) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt1 = null; // 시퀀스 채번
		PreparedStatement pstmt2 = null; // USER_ACCOUNT INSERT
		PreparedStatement pstmt3 = null; // USER_DETAIL INSERT
		ResultSet rs = null;
		long user_num = 0;
		int cnt = 0;

		try {
			conn = DBUtil.getConnection();
			conn.setAutoCommit(false);

			// 1) 시퀀스로 user_num 채번
			pstmt1 = conn.prepareStatement("SELECT USER_SEQ.NEXTVAL FROM dual");
			rs = pstmt1.executeQuery();
			if (rs.next()) user_num = rs.getLong(1);
			rs.close(); rs = null;
			pstmt1.close(); pstmt1 = null;

			// 2) USER_ACCOUNT INSERT (auth=2: 구직자)
			pstmt2 = conn.prepareStatement(
				"INSERT INTO USER_ACCOUNT (USER_NUM, USER_ID, USER_AUTH) VALUES (?, ?, 2)");
			pstmt2.setLong(1, user_num);
			pstmt2.setString(2, member.getUser_id());
			pstmt2.executeUpdate();

			// 3) USER_DETAIL INSERT
			pstmt3 = conn.prepareStatement("""
					INSERT INTO USER_DETAIL
					(USER_NUM, USER_ID, USER_PASSWD, USER_NAME, USER_EMAIL,
					 USER_BIRTH_DT, USER_PHONE, USER_ZIPCODE, USER_ADDR1, USER_ADDR2,
					 JOB_NUM, REGION_NUM, USER_CREATED_AT)
					VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, SYSDATE)
					""");
			cnt = 0;
			pstmt3.setLong(++cnt, user_num);
			pstmt3.setString(++cnt, member.getUser_id());
			pstmt3.setString(++cnt, member.getUser_passwd());
			pstmt3.setString(++cnt, member.getUser_name());
			pstmt3.setString(++cnt, member.getUser_email());
			pstmt3.setString(++cnt, member.getUser_birth_dt());
			pstmt3.setString(++cnt, member.getUser_phone());
			pstmt3.setString(++cnt, member.getUser_zipcode());
			pstmt3.setString(++cnt, member.getUser_addr1());
			pstmt3.setString(++cnt, member.getUser_addr2());
			pstmt3.setInt(++cnt, member.getJob_num());
			pstmt3.setInt(++cnt, member.getRegion_num());
			pstmt3.executeUpdate();

			conn.commit();

		} catch (Exception e) {
			if (conn != null) conn.rollback();
			throw new Exception(e);
		} finally {
			if (rs    != null) try { rs.close();     } catch (Exception ignore) {}
			if (pstmt1 != null) try { pstmt1.close(); } catch (Exception ignore) {}
			DBUtil.executeClose(null, pstmt2, null);
			DBUtil.executeClose(null, pstmt3, conn);
		}
		return user_num;
	}

	// ══════════════════════════════════════════
	// ID 중복 체크 / 로그인 처리
	// ══════════════════════════════════════════
	public MemberVO checkMember(String id) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		MemberVO member = null;

		try {
			conn = DBUtil.getConnection();
			pstmt = conn.prepareStatement("""
					SELECT a.USER_NUM, a.USER_ID, a.USER_AUTH,
					       a.STOP_TYPE, a.STOP_END_DATE,
					       d.USER_PASSWD, d.USER_EMAIL, d.USER_NAME
					FROM USER_ACCOUNT a
					LEFT OUTER JOIN USER_DETAIL d ON a.USER_NUM = d.USER_NUM
					WHERE a.USER_ID = ?
					""");
			pstmt.setString(1, id);
			rs = pstmt.executeQuery();
			if (rs.next()) {
				member = new MemberVO();
				member.setUser_num(rs.getLong("USER_NUM"));
				member.setUser_id(rs.getString("USER_ID"));
				member.setUser_auth(rs.getInt("USER_AUTH"));
				member.setUser_passwd(rs.getString("USER_PASSWD"));
				member.setUser_email(rs.getString("USER_EMAIL"));
				member.setUser_name(rs.getString("USER_NAME"));
				member.setStop_type(rs.getInt("STOP_TYPE"));
				member.setStop_end_date(rs.getDate("STOP_END_DATE"));
			}
		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}
		return member;
	}

	// ══════════════════════════════════════════
	// 회원 상세 정보
	// ══════════════════════════════════════════
	public MemberVO getMember(long user_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		MemberVO member = null;

		try {
			conn = DBUtil.getConnection();
			pstmt = conn.prepareStatement("""
					SELECT a.USER_NUM, a.USER_ID, a.USER_AUTH,
					       d.USER_PASSWD, d.USER_NAME, d.USER_EMAIL,
					       d.USER_BIRTH_DT, d.USER_PHONE, d.USER_ZIPCODE,
					       d.USER_ADDR1, d.USER_ADDR2, d.USER_GENDER_CD,
					       d.USER_CREATED_AT, d.USER_LAST_LOGIN_AT,
					       d.JOB_NUM, d.REGION_NUM, d.USER_UPDATE_AT
					FROM USER_ACCOUNT a
					JOIN USER_DETAIL d ON a.USER_NUM = d.USER_NUM
					WHERE a.USER_NUM = ?
					""");
			pstmt.setLong(1, user_num);
			rs = pstmt.executeQuery();
			if (rs.next()) {
				member = new MemberVO();
				member.setUser_num(rs.getLong("USER_NUM"));
				member.setUser_id(rs.getString("USER_ID"));
				member.setUser_auth(rs.getInt("USER_AUTH"));
				member.setUser_passwd(rs.getString("USER_PASSWD"));
				member.setUser_name(rs.getString("USER_NAME"));
				member.setUser_email(rs.getString("USER_EMAIL"));
				member.setUser_birth_dt(rs.getString("USER_BIRTH_DT"));
				member.setUser_phone(rs.getString("USER_PHONE"));
				member.setUser_zipcode(rs.getString("USER_ZIPCODE"));
				member.setUser_addr1(rs.getString("USER_ADDR1"));
				member.setUser_addr2(rs.getString("USER_ADDR2"));
				String gender = rs.getString("USER_GENDER_CD");
				if (gender != null && !gender.isEmpty()) {
					member.setUser_gender_cd(gender.charAt(0));
				}
				member.setUser_created_at(rs.getDate("USER_CREATED_AT"));
				member.setUser_last_login_at(rs.getDate("USER_LAST_LOGIN_AT"));
				member.setJob_num(rs.getInt("JOB_NUM"));
				member.setRegion_num(rs.getInt("REGION_NUM"));
				member.setUser_update_at(rs.getDate("USER_UPDATE_AT"));
			}
		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}
		return member;
	}

	// ══════════════════════════════════════════
	// 회원 정보 수정
	// ══════════════════════════════════════════
	public void updateMember(MemberVO member) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		int cnt = 0;

		try {
			conn = DBUtil.getConnection();
			pstmt = conn.prepareStatement("""
					UPDATE USER_DETAIL
					SET USER_NAME      = ?,
					    USER_PHONE     = ?,
					    USER_EMAIL     = ?,
					    USER_ZIPCODE   = ?,
					    USER_ADDR1     = ?,
					    USER_ADDR2     = ?,
					    USER_UPDATE_AT = SYSDATE
					WHERE USER_NUM = ?
					""");
			pstmt.setString(++cnt, member.getUser_name());
			pstmt.setString(++cnt, member.getUser_phone());
			pstmt.setString(++cnt, member.getUser_email());
			pstmt.setString(++cnt, member.getUser_zipcode());
			pstmt.setString(++cnt, member.getUser_addr1());
			pstmt.setString(++cnt, member.getUser_addr2());
			pstmt.setLong(++cnt, member.getUser_num());
			pstmt.executeUpdate();
		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}

	// ══════════════════════════════════════════
	// 비밀번호 수정
	// ══════════════════════════════════════════
	public void updatePassword(String passwd, long user_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;

		try {
			conn = DBUtil.getConnection();
			pstmt = conn.prepareStatement(
				"UPDATE USER_DETAIL SET USER_PASSWD = ? WHERE USER_NUM = ?");
			pstmt.setString(1, passwd);
			pstmt.setLong(2, user_num);
			pstmt.executeUpdate();
		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}

	// ══════════════════════════════════════════
	// 이메일로 아이디 찾기
	// ══════════════════════════════════════════
	public String findUserIdByEmail(String email) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		String userId = null;

		try {
			conn = DBUtil.getConnection();
			pstmt = conn.prepareStatement(
				"SELECT USER_ID FROM USER_DETAIL WHERE USER_EMAIL = ?");
			pstmt.setString(1, email);
			rs = pstmt.executeQuery();
			if (rs.next()) userId = rs.getString("USER_ID");
		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}
		return userId;
	}

	// ══════════════════════════════════════════
	// 아이디 + 이메일 일치 확인 (비밀번호 찾기)
	// ══════════════════════════════════════════
	public boolean checkUserIdAndEmail(String id, String email) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		boolean result = false;

		try {
			conn = DBUtil.getConnection();
			pstmt = conn.prepareStatement(
				"SELECT USER_ID FROM USER_DETAIL WHERE USER_ID=? AND USER_EMAIL=?");
			pstmt.setString(1, id);
			pstmt.setString(2, email);
			rs = pstmt.executeQuery();
			if (rs.next()) result = true;
		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}
		return result;
	}

	// ══════════════════════════════════════════
	// 비밀번호 변경 (아이디로)
	// ══════════════════════════════════════════
	public void updateUserPassword(String id, String password) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;

		try {
			conn = DBUtil.getConnection();
			String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());
			pstmt = conn.prepareStatement(
				"UPDATE USER_DETAIL SET USER_PASSWD=? WHERE USER_ID=?");
			pstmt.setString(1, hashedPassword);
			pstmt.setString(2, id);
			pstmt.executeUpdate();
		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}

	// ══════════════════════════════════════════
	// 회원 탈퇴
	// ══════════════════════════════════════════
	public void deleteMember(long user_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt  = null;
		PreparedStatement pstmt2 = null;

		try {
			conn = DBUtil.getConnection();
			conn.setAutoCommit(false);

			pstmt = conn.prepareStatement(
				"UPDATE USER_ACCOUNT SET USER_AUTH = 0 WHERE USER_NUM = ?");
			pstmt.setLong(1, user_num);
			pstmt.executeUpdate();

			pstmt2 = conn.prepareStatement(
				"DELETE FROM USER_DETAIL WHERE USER_NUM = ?");
			pstmt2.setLong(1, user_num);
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

	// ══════════════════════════════════════════
	// 관리자 - 구직자 회원 수
	// ══════════════════════════════════════════
	public int getMemberCountByAdmin(String keyfield, String keyword) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		String sub_sql = "";
		int count = 0;

		try {
			conn = DBUtil.getConnection();
			if (keyword != null && !"".equals(keyword)) {
				if      (keyfield.equals("1")) sub_sql = "WHERE a.USER_ID    LIKE '%'||?||'%'";
				else if (keyfield.equals("2")) sub_sql = "WHERE d.USER_NAME  LIKE '%'||?||'%'";
				else if (keyfield.equals("3")) sub_sql = "WHERE d.USER_EMAIL LIKE '%'||?||'%'";
			}
			pstmt = conn.prepareStatement(
				"SELECT COUNT(*) FROM USER_ACCOUNT a "
				+ "LEFT OUTER JOIN USER_DETAIL d ON a.USER_NUM = d.USER_NUM " + sub_sql);
			if (keyword != null && !"".equals(keyword)) pstmt.setString(1, keyword);
			rs = pstmt.executeQuery();
			if (rs.next()) count = rs.getInt(1);
		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}
		return count;
	}

	public int getAdminMemberCount(String keyfield, String keyword) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		boolean isSearch = false;
		int count = 0;

		try {
			conn = DBUtil.getConnection();
			String sql = "SELECT COUNT(*) FROM user_detail d "
					+ "JOIN user_account a ON d.user_num = a.user_num "
					+ "WHERE a.user_auth = 2 ";

			if (keyword != null && !"".equals(keyword.trim())) {
				if      ("id".equals(keyfield))    { sql += "AND d.user_id LIKE ? ";    isSearch = true; }
				else if ("name".equals(keyfield))  { sql += "AND d.user_name LIKE ? ";  isSearch = true; }
				else if ("email".equals(keyfield)) { sql += "AND d.user_email LIKE ? "; isSearch = true; }
			}

			pstmt = conn.prepareStatement(sql);
			if (isSearch) pstmt.setString(1, "%" + keyword.trim() + "%");
			rs = pstmt.executeQuery();
			if (rs.next()) count = rs.getInt(1);
		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}
		return count;
	}
	// 관리자 - 회원 수 조회(상태 필터 포함) - 림
	public int getAdminMemberCount(String keyfield, String keyword, String user_status) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		String sql = null;
		String sub_sql = "";
		int count = 0;
		int cnt = 0;

		try {
			conn = DBUtil.getConnection();

			// 상태 필터
			if(user_status != null && !"".equals(user_status) && !"전체".equals(user_status)) {
				if("활성".equals(user_status)) {
					sub_sql += " AND m.user_auth = 2 AND NVL(m.stop_type, 0) = 0 ";
				}else if("정지".equals(user_status)) {
					sub_sql += " AND m.user_auth = 2 AND m.stop_type IN (1, 2) ";
				}else if("탈퇴".equals(user_status)) {
					sub_sql += " AND m.user_auth = 0 ";
				}
			}

			// 검색
			if(keyword != null && !"".equals(keyword.trim())) {
				if("id".equals(keyfield)) {
					sub_sql += " AND m.user_id LIKE '%' || ? || '%' ";
				}else if("name".equals(keyfield)) {
					sub_sql += " AND d.user_name LIKE '%' || ? || '%' ";
				}else if("email".equals(keyfield)) {
					sub_sql += " AND d.user_email LIKE '%' || ? || '%' ";
				}
			}

			sql = """
				SELECT COUNT(*)
				FROM user_account m
				JOIN user_detail d
				ON m.user_num = d.user_num
				WHERE m.user_auth IN (0, 1, 2)
				""" + sub_sql;

			pstmt = conn.prepareStatement(sql);

			if(keyword != null && !"".equals(keyword.trim())) {
				pstmt.setString(++cnt, keyword.trim());
			}

			rs = pstmt.executeQuery();

			if(rs.next()) {
				count = rs.getInt(1);
			}

		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return count;
	}

	// ══════════════════════════════════════════
	// 관리자 - 회원 목록
	// ══════════════════════════════════════════
	public List<MemberVO> getListMemberByAdmin(int start, int end,
			String keyfield, String keyword) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		List<MemberVO> list = null;
		String sub_sql = "";
		int cnt = 0;

		try {
			conn = DBUtil.getConnection();
			if (keyword != null && !"".equals(keyword)) {
				if      (keyfield.equals("1")) sub_sql = "WHERE a.USER_ID    LIKE '%'||?||'%' ";
				else if (keyfield.equals("2")) sub_sql = "WHERE d.USER_NAME  LIKE '%'||?||'%' ";
				else if (keyfield.equals("3")) sub_sql = "WHERE d.USER_EMAIL LIKE '%'||?||'%' ";
			}
			pstmt = conn.prepareStatement(
				"SELECT a.USER_NUM, a.USER_ID, a.USER_AUTH, "
				+ "d.USER_NAME, d.USER_PHONE, d.USER_EMAIL, d.USER_UPDATE_AT "
				+ "FROM USER_ACCOUNT a "
				+ "LEFT OUTER JOIN USER_DETAIL d ON a.USER_NUM = d.USER_NUM "
				+ sub_sql
				+ "ORDER BY a.USER_NUM DESC "
				+ "OFFSET ? ROWS FETCH NEXT ? ROWS ONLY");
			if (keyword != null && !"".equals(keyword)) pstmt.setString(++cnt, keyword);
			pstmt.setInt(++cnt, start - 1);
			pstmt.setInt(++cnt, end - start + 1);
			rs = pstmt.executeQuery();
			list = new ArrayList<MemberVO>();
			while (rs.next()) {
				MemberVO member = new MemberVO();
				member.setUser_num(rs.getLong("USER_NUM"));
				member.setUser_id(rs.getString("USER_ID"));
				member.setUser_auth(rs.getInt("USER_AUTH"));
				member.setUser_name(rs.getString("USER_NAME"));
				member.setUser_phone(rs.getString("USER_PHONE"));
				member.setUser_email(rs.getString("USER_EMAIL"));
				member.setUser_update_at(rs.getDate("USER_UPDATE_AT"));
				list.add(member);
			}
		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}
		return list;
	}

	public List<MemberVO> getAdminMemberList(int start, int end,
			String keyfield, String keyword) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		List<MemberVO> list = new ArrayList<MemberVO>();
		boolean isSearch = false;

		try {
			conn = DBUtil.getConnection();
			String sql = "SELECT d.user_num, d.user_id, a.user_auth, "
					+ "a.stop_type, a.stop_end_date, "
					+ "d.user_name, d.user_email, d.user_phone, d.user_created_at "
					+ "FROM user_detail d "
					+ "JOIN user_account a ON d.user_num = a.user_num "
					+ "WHERE a.user_auth = 2 ";

			if (keyword != null && !"".equals(keyword.trim())) {
				if      ("id".equals(keyfield))    { sql += "AND d.user_id LIKE ? ";    isSearch = true; }
				else if ("name".equals(keyfield))  { sql += "AND d.user_name LIKE ? ";  isSearch = true; }
				else if ("email".equals(keyfield)) { sql += "AND d.user_email LIKE ? "; isSearch = true; }
			}
			sql += "ORDER BY d.user_num DESC OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";

			pstmt = conn.prepareStatement(sql);
			int cnt = 0;
			if (isSearch) pstmt.setString(++cnt, "%" + keyword.trim() + "%");
			pstmt.setInt(++cnt, start - 1);
			pstmt.setInt(++cnt, end - start + 1);
			rs = pstmt.executeQuery();

			while (rs.next()) {
				MemberVO member = new MemberVO();
				member.setUser_num(rs.getLong("user_num"));
				member.setUser_id(rs.getString("user_id"));
				member.setUser_auth(rs.getInt("user_auth"));
				member.setUser_name(rs.getString("user_name"));
				member.setUser_email(rs.getString("user_email"));
				member.setUser_phone(rs.getString("user_phone"));
				member.setUser_created_at(rs.getDate("user_created_at"));
				member.setStop_type(rs.getInt("stop_type"));
				member.setStop_end_date(rs.getDate("stop_end_date"));
				list.add(member);
			}
		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}
		return list;
	}
	
	// 관리자 - 회원 목록 조회(상태 필터 포함) - 림
	public List<MemberVO> getAdminMemberList(int start, int end,
			String keyfield, String keyword, String user_status) throws Exception {

		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		List<MemberVO> list = new ArrayList<MemberVO>();
		String sql = null;
		String sub_sql = "";
		int cnt = 0;

		try {
			conn = DBUtil.getConnection();

			// 상태 필터
			if(user_status != null && !"".equals(user_status) && !"전체".equals(user_status)) {
				if("활성".equals(user_status)) {
					sub_sql += " AND m.user_auth = 2 AND NVL(m.stop_type, 0) = 0 ";
				}else if("정지".equals(user_status)) {
					sub_sql += " AND m.user_auth = 2 AND m.stop_type IN (1, 2) ";
				}else if("탈퇴".equals(user_status)) {
					sub_sql += " AND m.user_auth = 0 ";
				}
			}

			// 검색
			if(keyword != null && !"".equals(keyword.trim())) {
				if("id".equals(keyfield)) {
					sub_sql += " AND m.user_id LIKE '%' || ? || '%' ";
				}else if("name".equals(keyfield)) {
					sub_sql += " AND d.user_name LIKE '%' || ? || '%' ";
				}else if("email".equals(keyfield)) {
					sub_sql += " AND d.user_email LIKE '%' || ? || '%' ";
				}
			}

			sql = """
				SELECT *
				FROM (
					SELECT a.*, rownum rnum
					FROM (
						SELECT 
							m.user_num,
							m.user_id,
							m.user_auth,
							m.stop_type,
							m.stop_end_date,
							d.user_name,
							d.user_email,
							d.user_phone,
							d.user_birth_dt,
							d.user_gender_cd,
							d.user_created_at
						FROM user_account m
						JOIN user_detail d
						ON m.user_num = d.user_num
						WHERE m.user_auth IN (0, 1, 2)
				""" + sub_sql + """
						ORDER BY m.user_num DESC
					) a
					WHERE rownum <= ?
				)
				WHERE rnum >= ?
				""";

			pstmt = conn.prepareStatement(sql);

			if(keyword != null && !"".equals(keyword.trim())) {
				pstmt.setString(++cnt, keyword.trim());
			}

			pstmt.setInt(++cnt, end);
			pstmt.setInt(++cnt, start);

			rs = pstmt.executeQuery();

			while(rs.next()) {
				MemberVO member = new MemberVO();

				member.setUser_num(rs.getLong("user_num"));
				member.setUser_id(rs.getString("user_id"));
				member.setUser_auth(rs.getInt("user_auth"));
				member.setStop_type(rs.getInt("stop_type"));
				member.setStop_end_date(rs.getDate("stop_end_date"));
				member.setUser_name(rs.getString("user_name"));
				member.setUser_email(rs.getString("user_email"));
				member.setUser_phone(rs.getString("user_phone"));
				member.setUser_birth_dt(rs.getString("user_birth_dt"));
				
				String gender = rs.getString("user_gender_cd");

				if(gender != null && !"".equals(gender)) {
					member.setUser_gender_cd(gender.charAt(0));
				}else {
					member.setUser_gender_cd(' ');
				}
				member.setUser_created_at(rs.getDate("user_created_at"));

				list.add(member);
			}

		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return list;
	}

	// ══════════════════════════════════════════
	// 관리자 - 회원 등급 수정
	// ══════════════════════════════════════════
	public void updateMemberByAdmin(int auth, long user_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;

		try {
			conn = DBUtil.getConnection();
			pstmt = conn.prepareStatement(
				"UPDATE USER_ACCOUNT SET USER_AUTH = ? WHERE USER_NUM = ?");
			pstmt.setInt(1, auth);
			pstmt.setLong(2, user_num);
			pstmt.executeUpdate();
		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}

	// ══════════════════════════════════════════
	// 관리자 - 회원 탈퇴 처리
	// ══════════════════════════════════════════
	public void deleteMemberByAdmin(long user_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;

		try {
			conn = DBUtil.getConnection();
			pstmt = conn.prepareStatement(
				"UPDATE USER_ACCOUNT SET USER_AUTH=0, STOP_TYPE=0, STOP_END_DATE=NULL WHERE USER_NUM=?");
			pstmt.setLong(1, user_num);
			pstmt.executeUpdate();
		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}

	// ══════════════════════════════════════════
	// 관리자 - 회원 정지 처리
	// ══════════════════════════════════════════
	public void stopMemberByAdmin(long user_num, int stop_type) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;

		try {
			conn = DBUtil.getConnection();
			String sql = stop_type == 1
				? "UPDATE USER_ACCOUNT SET STOP_TYPE=?, STOP_END_DATE=SYSDATE+30 WHERE USER_NUM=?"
				: "UPDATE USER_ACCOUNT SET STOP_TYPE=?, STOP_END_DATE=NULL WHERE USER_NUM=?";
			pstmt = conn.prepareStatement(sql);
			pstmt.setInt(1, stop_type);
			pstmt.setLong(2, user_num);
			pstmt.executeUpdate();
		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}

	// ══════════════════════════════════════════
	// 관리자 - 정지 해제
	// ══════════════════════════════════════════
	public void activeMemberByAdmin(long user_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;

		try {
			conn = DBUtil.getConnection();
			pstmt = conn.prepareStatement(
				"UPDATE USER_ACCOUNT SET STOP_TYPE=0, STOP_END_DATE=NULL WHERE USER_NUM=?");
			pstmt.setLong(1, user_num);
			pstmt.executeUpdate();
		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}

	// ══════════════════════════════════════════
	// 회원 정보 조회 (마이페이지/수정폼용)
	// ══════════════════════════════════════════
	public MemberVO getUser(long user_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		MemberVO member = null;

		try {
			conn = DBUtil.getConnection();
			pstmt = conn.prepareStatement("""
					SELECT user_num, user_id, user_name, user_email, user_phone,
					       user_birth_dt, user_gender_cd, user_zipcode,
					       user_addr1, user_addr2, user_created_at,
					       job_num, region_num, user_update_at
					FROM user_detail
					WHERE user_num = ?
					""");
			pstmt.setLong(1, user_num);
			rs = pstmt.executeQuery();
			if (rs.next()) {
				member = new MemberVO();
				member.setUser_num(rs.getLong("user_num"));
				member.setUser_id(rs.getString("user_id"));
				member.setUser_name(rs.getString("user_name"));
				member.setUser_email(rs.getString("user_email"));
				member.setUser_phone(rs.getString("user_phone"));
				member.setUser_birth_dt(rs.getString("user_birth_dt"));
				String gender = rs.getString("user_gender_cd");
				if (gender != null && !gender.isEmpty())
					member.setUser_gender_cd(gender.charAt(0));
				member.setUser_zipcode(rs.getString("user_zipcode"));
				member.setUser_addr1(rs.getString("user_addr1"));
				member.setUser_addr2(rs.getString("user_addr2"));
				member.setJob_num(rs.getInt("job_num"));
				member.setRegion_num(rs.getInt("region_num"));
			}
		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}
		return member;
	}

	// ══════════════════════════════════════════
	// 회원정보 수정 (마이페이지)
	// ══════════════════════════════════════════
	public int updateUser(MemberVO vo) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		int result = 0;

		try {
			conn = DBUtil.getConnection();
			pstmt = conn.prepareStatement("""
					UPDATE user_detail
					SET user_name      = ?,
					    user_email     = ?,
					    user_phone     = ?,
					    user_birth_dt  = ?,
					    user_gender_cd = ?,
					    user_zipcode   = ?,
					    user_addr1     = ?,
					    user_addr2     = ?,
					    job_num        = ?,
					    region_num     = ?,
					    user_update_at = SYSDATE
					WHERE user_num = ?
					""");
			int cnt = 0;
			pstmt.setString(++cnt, vo.getUser_name());
			pstmt.setString(++cnt, vo.getUser_email());
			pstmt.setString(++cnt, vo.getUser_phone());
			pstmt.setString(++cnt, vo.getUser_birth_dt());
			pstmt.setString(++cnt, vo.getUser_gender_cd() != '\0'
					? String.valueOf(vo.getUser_gender_cd()) : "M");
			pstmt.setString(++cnt, vo.getUser_zipcode());
			pstmt.setString(++cnt, vo.getUser_addr1());
			pstmt.setString(++cnt, vo.getUser_addr2());
			pstmt.setInt(++cnt, vo.getJob_num());
			pstmt.setInt(++cnt, vo.getRegion_num());
			pstmt.setLong(++cnt, vo.getUser_num());
			result = pstmt.executeUpdate();
		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
		return result;
	}
	
	// ══════════════════════════════════════════
	// 알림 받을 회원번호 목록 조회 메서드
	// ══════════════════════════════════════════
	
	public List<Integer> getNotificationTargetUsers() throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		List<Integer> list = new ArrayList<Integer>();

		String sql = """
			SELECT user_num
			FROM user_account
			WHERE user_auth IN (2, 3)
		""";

		try {
			conn = DBUtil.getConnection();
			pstmt = conn.prepareStatement(sql);
			rs = pstmt.executeQuery();

			while(rs.next()) {
				list.add(rs.getInt("user_num"));
			}

		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return list;
	}
	
	// 관리자 대시보드 - 최근 가입 회원/기업 조회
	public List<AdminMainVO> getRecentJoinList() throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		List<AdminMainVO> list = new ArrayList<AdminMainVO>();
		String sql = null;

		try {
			conn = DBUtil.getConnection();

			sql = """
					SELECT *
					FROM (
						SELECT 0 AS company_num,
						       user_name AS name,
						       '구직자' AS type,
						       user_created_at AS created_at,
						       NULL AS approval_status
						FROM user_detail

						UNION ALL

						SELECT company_num AS company_num,
						       company_name AS name,
						       '기업' AS type,
						       company_created_at AS created_at,
						       approval_status AS approval_status
						FROM company_profile
					)
					ORDER BY created_at DESC
					FETCH FIRST 6 ROWS ONLY
					""";

			pstmt = conn.prepareStatement(sql);
			rs = pstmt.executeQuery();

			while(rs.next()) {
				AdminMainVO vo = new AdminMainVO();

				vo.setCompany_num(rs.getLong("company_num"));
				vo.setName(rs.getString("name"));
				vo.setType(rs.getString("type"));
				vo.setCreated_at(rs.getDate("created_at"));
				vo.setApproval_status(rs.getString("approval_status"));

				list.add(vo);
			}

		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return list;
	}
}