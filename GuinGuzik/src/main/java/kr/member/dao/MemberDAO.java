package kr.member.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import kr.util.DBUtil;

public class MemberDAO {
	// 싱글턴 패턴
	private static MemberDAO instance = new MemberDAO();
	public static MemberDAO getInstance() { return instance; }
	private MemberDAO() {}

	// ══════════════════════════════════════════
	// 회원 가입
	// zmember   : mem_num(PK,SEQ), id, passwd, auth
	// zmember_detail : mem_num(FK), name, phone, email,
	//                  zipcode, addr1, addr2, created_at
	// ══════════════════════════════════════════
	public void insertMember(MemberVO member) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt  = null; // 시퀀스 조회
		PreparedStatement pstmt2 = null; // zmember INSERT
		PreparedStatement pstmt3 = null; // zmember_detail INSERT
		ResultSet rs = null;
		String sql = null;
		long mem_num = 0;
		int cnt = 0;

		try {
			conn = DBUtil.getConnection();
			conn.setAutoCommit(false); // 트랜잭션 시작

			// 1) 시퀀스로 mem_num 채번
			sql = "SELECT USER_SEQ.NEXTVAL FROM dual";
			pstmt = conn.prepareStatement(sql);
			rs = pstmt.executeQuery();
			if (rs.next()) {
				mem_num = rs.getLong(1);
			}

			// 2) zmember 테이블 INSERT
			//    auth: 1=구직자, 2=기업회원
			sql = "INSERT INTO user_account (user_num, user_id, user_auth) VALUES (?, ?, ?)";
			pstmt2 = conn.prepareStatement(sql);
			pstmt2.setLong(++cnt, mem_num);
			pstmt2.setString(++cnt, member.getUser_id());
			pstmt2.setInt(++cnt, 1); // 기본값 구직자(1), 기업회원은 별도 처리

			pstmt2.executeUpdate();

			// 3) zmember_detail 테이블 INSERT
			sql = """
					INSERT INTO user_detail
					(user_num, user_id ,user_passwd, user_name, user_phone, user_email, user_birth_dt, user_zipcode, user_addr1, user_addr2, user_created_at)
					VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?,?, SYSDATE)
					""";
			pstmt3 = conn.prepareStatement(sql);
			cnt = 0;
			pstmt3.setLong(++cnt, mem_num);
			pstmt3.setString(++cnt, member.getUser_id());
			pstmt3.setString(++cnt, member.getUser_passwd());
			pstmt3.setString(++cnt, member.getUser_name());
			pstmt3.setString(++cnt, member.getUser_phone());
			pstmt3.setString(++cnt, member.getUser_email());
			pstmt3.setString(++cnt, member.getUser_birth_dt());
			pstmt3.setString(++cnt, member.getUser_zipcode());
			pstmt3.setString(++cnt, member.getUser_addr1());
			pstmt3.setString(++cnt, member.getUser_addr2());
			pstmt3.executeUpdate();

			conn.commit(); // 모두 성공하면 커밋

		} catch (Exception e) {
			if (conn != null) conn.rollback();
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(rs,   pstmt,  null);
			DBUtil.executeClose(null, pstmt2, null);
			DBUtil.executeClose(null, pstmt3, conn);
		}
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
			String sql = """
					SELECT * FROM zmember
					LEFT OUTER JOIN zmember_detail
					USING(mem_num)
					WHERE id=?
					""";
			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, id);
			rs = pstmt.executeQuery();
			if (rs.next()) {
				member = new MemberVO();
				member.setUser_num(rs.getLong("mem_num"));
				member.setUser_id(rs.getString("id"));
				member.setUser_auth(rs.getInt("auth"));
				member.setUser_passwd(rs.getString("passwd"));
				member.setUser_email(rs.getString("email"));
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
	public MemberVO getMember(long mem_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		MemberVO member = null;

		try {
			conn = DBUtil.getConnection();
			String sql = """
					SELECT * FROM zmember
					JOIN zmember_detail USING(mem_num)
					WHERE mem_num=?
					""";
			pstmt = conn.prepareStatement(sql);
			pstmt.setLong(1, mem_num);
			rs = pstmt.executeQuery();
			if (rs.next()) {
				member = new MemberVO();
				member.setUser_num(rs.getLong("mem_num"));
				member.setUser_id(rs.getString("id"));
				member.setUser_auth(rs.getInt("auth"));
				member.setUser_passwd(rs.getString("passwd"));
				member.setUser_name(rs.getString("name"));
				member.setUser_phone(rs.getString("phone"));
				member.setUser_email(rs.getString("email"));
				member.setUser_zipcode(rs.getString("zipcode"));
				member.setUser_birth_dt(rs.getString("birth_dt"));
				member.setUser_addr1(rs.getString("addr1"));
				member.setUser_addr2(rs.getString("addr2"));
				member.setUser_gender_cd(rs.getString("gender").charAt(0));
				member.setUser_last_login_at(rs.getDate("last_login"));
				member.setJob_num(rs.getInt("job_num"));
				member.setRegion_num(rs.getInt("region_num"));
				member.setUser_update_at(rs.getDate("update_at"));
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
			String sql = """
					UPDATE zmember_detail
					SET name=?, phone=?, email=?, zipcode=?,
					    addr1=?, addr2=?, update_at=SYSDATE
					WHERE mem_num=?
					""";
			pstmt = conn.prepareStatement(sql);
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
			String sql = "UPDATE zmember SET passwd=? WHERE mem_num=?";
			pstmt = conn.prepareStatement(sql);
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
	// 회원 탈퇴
	// ══════════════════════════════════════════
	public void deleteMember(long user_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt  = null;
		PreparedStatement pstmt2 = null;

		try {
			conn = DBUtil.getConnection();
			conn.setAutoCommit(false);

			String sql = "UPDATE zmember SET auth=0 WHERE mem_num=?";
			pstmt = conn.prepareStatement(sql);
			pstmt.setLong(1, user_num);
			pstmt.executeUpdate();

			sql = "DELETE FROM zmember_detail WHERE mem_num=?";
			pstmt2 = conn.prepareStatement(sql);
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
	// 관리자 - 회원 수 조회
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
				if      (keyfield.equals("1")) sub_sql = "WHERE id LIKE '%'||?||'%'";
				else if (keyfield.equals("2")) sub_sql = "WHERE name LIKE '%'||?||'%'";
				else if (keyfield.equals("3")) sub_sql = "WHERE email LIKE '%'||?||'%'";
			}
			String sql = "SELECT COUNT(*) FROM zmember "
					+ "LEFT OUTER JOIN zmember_detail USING(mem_num) " + sub_sql;
			pstmt = conn.prepareStatement(sql);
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
				if      (keyfield.equals("1")) sub_sql = "WHERE id LIKE '%'||?||'%'";
				else if (keyfield.equals("2")) sub_sql = "WHERE name LIKE '%'||?||'%'";
				else if (keyfield.equals("3")) sub_sql = "WHERE email LIKE '%'||?||'%'";
			}
			String sql = "SELECT * FROM zmember "
					+ "LEFT OUTER JOIN zmember_detail USING(mem_num) "
					+ sub_sql
					+ " ORDER BY mem_num DESC "
					+ "OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";
			pstmt = conn.prepareStatement(sql);
			if (keyword != null && !"".equals(keyword)) pstmt.setString(++cnt, keyword);
			pstmt.setInt(++cnt, start - 1);
			pstmt.setInt(++cnt, end - start + 1);
			rs = pstmt.executeQuery();
			list = new ArrayList<MemberVO>();
			while (rs.next()) {
				MemberVO member = new MemberVO();
				member.setUser_num(rs.getLong("mem_num"));
				member.setUser_id(rs.getString("id"));
				member.setUser_auth(rs.getInt("auth"));
				member.setUser_name(rs.getString("name"));
				member.setUser_phone(rs.getString("phone"));
				member.setUser_email(rs.getString("email"));
				member.setUser_update_at(rs.getDate("update_at"));
				list.add(member);
			}
		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}
		return list;
	}

	// ══════════════════════════════════════════
	// 관리자 - 회원 등급 수정
	// ══════════════════════════════════════════
	public void updateMemberByAdmin(int auth, long mem_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;

		try {
			conn = DBUtil.getConnection();
			String sql = "UPDATE zmember SET auth=? WHERE mem_num=?";
			pstmt = conn.prepareStatement(sql);
			pstmt.setInt(1, auth);
			pstmt.setLong(2, mem_num);
			pstmt.executeUpdate();
		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}
}
