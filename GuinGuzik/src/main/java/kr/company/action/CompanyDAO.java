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
		Connection conn = null;
		PreparedStatement pstmt = null;
		PreparedStatement pstmt2 = null;
		String sql = null;
		int cnt = 0;
		
		try {
			conn = DBUtil.getConnection();
			conn.setAutoCommit(false);
			//회사용 회원가입이라서 권한을 바로 3으로 지정
			sql = """
					INSERT INTO user_account (user_num,user_id,user_auth)
					VALUES (user_seq.nextval,?,3)
					""";
			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, company.getCompany_id());
			pstmt.executeUpdate();
			
			//지금 sql문에서 직무,지역 카테고리 넣는건 생략했음 나중에 추가할 것
			sql = """
					INSERT INTO company_profile (company_num,company_id,company_passwd,company_name
					,biz_reg_no, ceo_name,rep_name,emp_count,founded_date,net_profit,sales_profit
					,company_zipcode,company_addr1,company_addr2,company_desc)
					VALUES (user_seq.currval,?,?,?,?,?,?,?,?,?,?,?,?,?,?)
					""";
			pstmt2 = conn.prepareStatement(sql);
			pstmt2.setString(++cnt, company.getCompany_id());		//아이디
			pstmt2.setString(++cnt, company.getCompany_passwd());	//비밀번호
			pstmt2.setString(++cnt, company.getCompany_name());		//회사명
			pstmt2.setString(++cnt, company.getBiz_reg_no());		//사업자등록번호
			pstmt2.setString(++cnt, company.getCeo_name());			//대표자명
			pstmt2.setString(++cnt, company.getRep_name());			//담당자명
			pstmt2.setInt(++cnt,company.getEmp_count());			//재직인원 수
			pstmt2.setDate(++cnt,company.getFounded_Date());		//설립일
			pstmt2.setLong(++cnt,company.getNet_profit());			//순이익
			pstmt2.setLong(++cnt, company.getSales_profit());		//매출이익
			pstmt2.setString(++cnt, company.getCompany_zipcode());	//우편번호
			pstmt2.setString(++cnt, company.getCompany_addr1());	//기본주소
			pstmt2.setString(++cnt, company.getCompany_addr2());	//상세주소
			pstmt2.setString(++cnt, company.getCompany_desc());		//회사 소개
			
			pstmt2.executeUpdate();
			
			conn.commit();
		}catch(Exception e) {
			conn.rollback();
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(null, pstmt2, null);
			DBUtil.executeClose(null, pstmt, conn);
		}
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
		System.out.println("가져온 id값 : " + company_id);
		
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
				vo.setRep_name(rs.getString("rep_name"));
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
