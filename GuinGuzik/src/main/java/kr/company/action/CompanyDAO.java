package kr.company.action;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import kr.util.DBUtil;

public class CompanyDAO {

	//싱글턴 패턴
	private static CompanyDAO instance = new CompanyDAO();
	
	public static CompanyDAO companyInstance() {
		return instance;
	}
	
	private CompanyDAO() {};
	
	
	//회원가입
	public void companyRegister (CompanyVO company) throws Exception{
		
	}
	//로그인
	public void companyLogin (String company_id, String company_passwd) throws Exception{
		Connection conn = null;
		PreparedStatement pstmt = null;
		String sql = null;
	}
	//회사아이디 중복 체크 및 로그인 처리
	public CompanyVO checkCompany(String company_id) throws Exception{
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		String sql = null;
		CompanyVO vo = null;
		
		try {
			conn = DBUtil.getConnection();
			sql = """
					SELECT * FROM company_profile 
					LEFT OUTER JOIN user_account 
					ON company_num = user_num 
					WHERE company_id = ?
					""";
			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, company_id);
			rs = pstmt.executeQuery();
			if(rs.next()) {
				vo = new CompanyVO();
				vo.setCompany_id(rs.getString("company_id"));
				vo.setCompany_passwd(rs.getString("company_passwd"));
				vo.setUser_auth(rs.getInt("user_auth"));
			}
		}catch(Exception e) {
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}
		
		return vo;
	}
	//회사정보 획득
	//회사정보 수정
	//회사정보 삭제
}
