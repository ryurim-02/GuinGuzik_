package kr.member.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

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
   //회원 상세 정보
   //회원 정보 수정
   //비밀번호 수정
   //프로필 사진 수정
   //회원 탈퇴
   //관리자
   //전체 내용 개수, 검색 내용 개수
   //목록, 검색 목록
   //회원 등급 수정
}