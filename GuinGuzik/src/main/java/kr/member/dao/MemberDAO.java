package kr.member.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import kr.member.dao.MemberVO;
import kr.util.DBUtil;

public class MemberDAO {
	//싱글턴 패턴
	private static MemberDAO instance = new MemberDAO();
	public static MemberDAO getInstance() {
		return instance;
	}
	private MemberDAO() {}
	//회원 가입
	public void insertMember(MemberVO member)throws Exception{
		Connection conn = null;
		PreparedStatement pstmt = null;
		PreparedStatement pstmt2 = null;
		PreparedStatement pstmt3 = null;
		ResultSet rs = null;
		String sql = null;
		long mem_num = 0; //시퀀스 번호 저장
		int cnt = 0;
		try {

		}catch(Exception e) {
			conn.rollback();
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(null, pstmt3, null);
			DBUtil.executeClose(null, pstmt2, null);
			DBUtil.executeClose(rs, pstmt, conn);
		}
	}
	//ID 중복 체크, 로그인 처리
	public MemberVO checkMember(String id)
			throws Exception{
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		MemberVO member = null;
		String sql = null;

		try {
			//커넥션풀로부터 커넥션 할당
			conn = DBUtil.getConnection();
			//SQL문 작성
			sql = """
					SELECT * FROM zmember 
					LEFT OUTER JOIN zmember_detail 
					USING(mem_num) 
					WHERE id=?
					""";
			//PreparedStatement 객체 생성
			pstmt = conn.prepareStatement(sql);
			//?에 데이터 바인딩
			pstmt.setString(1, id);
			//SQL문 실행
			rs = pstmt.executeQuery();
			if(rs.next()) {
				member = new MemberVO();
				member.setUser_num(rs.getLong("user_num"));
				member.setUser_id(rs.getString("id"));
				member.setUser_auth(rs.getInt("auth"));
				member.setUser_passwd(rs.getString("passwd"));
				//회원탈퇴시 필요
				member.setUser_email(rs.getString("email"));
			}
		}catch(Exception e) {
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}		
		return member;
	}
	//회원 상세 정보
	public MemberVO getMember(long mem_num)
			throws Exception{
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		MemberVO member = null;
		String sql = null;

		try {
			//커넥션풀로부터 커넥션을 할당
			conn = DBUtil.getConnection();
			//SQL문 작성
			sql = """
					SELECT * FROM zmember 
					JOIN zmember_detail USING(mem_num)
					WHERE mem_num=?
					""";
			//PreparedStatement 객체 생성
			pstmt = conn.prepareStatement(sql);
			//?에 데이터 바인딩
			pstmt.setLong(1, mem_num);
			//SQL문 실행
			rs = pstmt.executeQuery();
			if(rs.next()) {
				member = new MemberVO();
				member.setUser_num(rs.getLong("user_num")); 	//유저 번호
				member.setUser_id(rs.getString("id"));			//유저 아이디
				member.setUser_auth(rs.getInt("auth"));			//유저 권한
				member.setUser_passwd(rs.getString("passwd"));	//유저 비밀번호
				member.setUser_name(rs.getString("name"));		//유저 이름
				member.setUser_phone(rs.getString("phone"));	//유저 핸드폰번호
				member.setUser_email(rs.getString("email"));	//유저 이메일
				member.setUser_zipcode(rs.getString("zipcode")); //유저 우편번호
				member.setUser_birth_dt(rs.getString("birth_dt")); //유저 생년월일
				member.setUser_addr1(rs.getString("addr1"));	//유저 주소1
				member.setUser_addr2(rs.getString("addr2"));	//유저 주소2
				member.setUser_gender_cd(rs.getString("gender").charAt(0)); //유저 성별
				member.setUser_last_login_at(rs.getDate("last_login"));	//유저 마지막 로그인
				member.setJob_num(rs.getInt("job_num"));		//직업 번호
				member.setRegion_num(rs.getInt("region_num"));	//회원 지역 번호
				member.setUser_update_at(rs.getDate("update_at"));	//유저 회원 정보 업데이트


			}			
		}catch(Exception e) {
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}
		return member;
	}
	//회원 정보 수정
	public void updateMember(MemberVO member)throws Exception{
		Connection conn = null;
		PreparedStatement pstmt = null;
		String sql = null;
		int cnt = 0;
		try {
			//커넥션풀로부터 커넥션을 할당
			conn = DBUtil.getConnection();
			//SQL문 작성
			sql = """
					UPDATE zmember_detail 
					SET name=?,phone=?,email=?,zipcode=?,
					    address1=?,address2=?,modify_date=SYSDATE
					WHERE mem_num=?					
					""";
			//PreparedStatement 객체 생성
			pstmt = conn.prepareStatement(sql);
			//?에 데이터 바인딩
			pstmt.setString(++cnt, member.getUser_name());
			pstmt.setString(++cnt, member.getUser_phone());
			pstmt.setString(++cnt, member.getUser_email());
			pstmt.setString(++cnt, member.getUser_phone());
			pstmt.setString(++cnt, member.getUser_addr1());
			pstmt.setString(++cnt, member.getUser_addr2());
			pstmt.setString(++cnt, member.getUser_zipcode());
			pstmt.setLong(++cnt, member.getUser_num());
			pstmt.setInt(++cnt, member.getJob_num());
			pstmt.setInt(++cnt, member.getRegion_num());
			//SQL문 실행
			pstmt.executeUpdate();
		}catch(Exception e) {
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}
	//비밀번호 수정
	public void updatePassword(String passwd, 
			long user_num)
					throws Exception{
		Connection conn = null;
		PreparedStatement pstmt = null;
		String sql = null;

		try {
			//커넥션풀로부터 커넥션을 할당
			conn = DBUtil.getConnection();
			//SQL문 작성
			sql = "UPDATE zmember_detail SET passwd=? WHERE mem_num=?";
			//PreparedStatement 객체 생성
			pstmt = conn.prepareStatement(sql);
			//?에 데이터 바인딩
			pstmt.setString(1, passwd);//새비밀번호
			pstmt.setLong(2, user_num);//회원 번호
			//SQL문 실행
			pstmt.executeUpdate();
		}catch(Exception e) {
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}
	//회원 탈퇴
	public void deleteMember(long user_num)
			throws Exception{
		Connection conn = null;
		PreparedStatement pstmt = null;
		PreparedStatement pstmt2 = null;
		String sql = null;

		try {
			//커넥션풀로부터 커넥션 할당
			conn = DBUtil.getConnection();
			//auto commit 해제
			conn.setAutoCommit(false);

			sql = "UPDATE zmember SET auth=0 WHERE mem_num=?";
			//PreparedStatement 객체 생성
			pstmt = conn.prepareStatement(sql);
			//?에 데이터 바인딩
			pstmt.setLong(1, user_num);
			//SQL문 실행
			pstmt.executeUpdate();

			sql = "DELETE FROM zmember_detail WHERE mem_num=?";
			//PreparedStatement 객체 생성
			pstmt2 = conn.prepareStatement(sql);
			pstmt2.setLong(1, user_num);
			pstmt2.executeUpdate();

			//모든 SQL문의 실행이 성공하면 커밋
			conn.commit();			
		}catch(Exception e) {
			//SQL문이 하나라도 실패하면 롤백
			conn.rollback();
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(null, pstmt2, null);
			DBUtil.executeClose(null, pstmt, conn);
		}
	}
	//관리자
	//전체 내용 개수, 검색 내용 개수
	public int getMemberCountByAdmin(
			String keyfield,String keyword)
					throws Exception{
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		String sql = null;
		String sub_sql = "";
		int count = 0;

		try {
			//커넥션풀로부터 커넥션 할당
			conn = DBUtil.getConnection();

			if(keyword != null && !"".equals(keyword)) {
				//검색 처리
				if(keyfield.equals("1")) sub_sql += "WHERE id LIKE '%' || ? || '%'";
				else if(keyfield.equals("2")) sub_sql += "WHERE name LIKE '%' || ? || '%'";
				else if(keyfield.equals("3")) sub_sql += "WHERE email LIKE '%' || ? || '%'";
			}

			//SQL문 작성
			sql = "SELECT COUNT(*) FROM zmember LEFT OUTER JOIN "
					+ "zmember_detail USING(mem_num) " + sub_sql;
			//PreparedStatement 객체 생성
			pstmt = conn.prepareStatement(sql);

			if(keyword != null && !"".equals(keyword)) {
				pstmt.setString(1, keyword);
			}

			//SQL문 실행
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

	//목록, 검색 목록
	public List<MemberVO> getListMemberByAdmin(
			int start, int end,
			String keyfield,String keyword)
					throws Exception{
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		List<MemberVO> list = null;
		String sql = null;
		String sub_sql = "";
		int cnt = 0;

		try {
			//커넥션풀로부터 커넥션 할당
			conn = DBUtil.getConnection();

			if(keyword != null && !"".equals(keyword)) {
				//검색 처리
				if(keyfield.equals("1")) sub_sql += "WHERE id LIKE '%' || ? || '%'";
				else if(keyfield.equals("2")) sub_sql += "WHERE name LIKE '%' || ? || '%'";
				else if(keyfield.equals("3")) sub_sql += "WHERE email LIKE '%' || ? || '%'";
			}

			//SQL문 작성
			sql = "SELECT * FROM zmember "
					+ "LEFT OUTER JOIN zmember_detail "
					+ "USING(mem_num) "
					+ sub_sql
					+ " ORDER BY mem_num DESC "
					+ "OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";
			//PreparedStatement 객체 생성
			pstmt = conn.prepareStatement(sql);

			if(keyword != null && !"".equals(keyword)) {
				pstmt.setString(++cnt, keyword);
			}

			pstmt.setInt(++cnt, start - 1);//건더뛸 개수
			pstmt.setInt(++cnt, end - start + 1);//읽어올 개수
			//SQL문 실행
			rs = pstmt.executeQuery();
			list = new ArrayList<MemberVO>();
			while(rs.next()) {
				MemberVO member = new MemberVO();
				member.setUser_num(rs.getLong("mem_num"));
				member.setUser_id(rs.getString("id"));
				member.setUser_auth(rs.getInt("auth"));
				member.setUser_name(rs.getString("name"));
				member.setUser_phone(rs.getString("phone"));
				member.setUser_email(rs.getString("email"));
				member.setUser_update_at(rs.getDate("user_update_at"));

				list.add(member);
			}

		}catch(Exception e) {
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}		
		return list;
	}
	//회원 등급 수정
	public void updateMemberByAdmin(int auth,
			long mem_num)
					throws Exception{
		Connection conn = null;
		PreparedStatement pstmt = null;
		String sql = null;

		try {
			//커넥션풀로부터 커넥션 할당
			conn = DBUtil.getConnection();
			//SQL문 작성
			sql = "UPDATE zmember SET auth=? WHERE mem_num=?";
			//PreparedStatement 객체 생성
			pstmt = conn.prepareStatement(sql);
			//?에 데이터 바인딩
			pstmt.setInt(1, auth);
			pstmt.setLong(2, mem_num);
			//SQL문 실행
			pstmt.executeUpdate();
		}catch(Exception e) {
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}
}