package kr.company.action;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import org.mindrot.jbcrypt.BCrypt;
import java.util.ArrayList;
import java.util.List;

import kr.util.DBUtil;

public class CompanyDAO {

	// 싱글턴 패턴
	private static CompanyDAO instance = new CompanyDAO();
	public static CompanyDAO companyInstance() { return instance; }
	private CompanyDAO() {}

	// ══════════════════════════════════════════
	// 회사 아이디 중복 체크 / 로그인 처리
	// ══════════════════════════════════════════
	public CompanyVO checkCompany(String company_id) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		CompanyVO vo = null;

		try {
			conn = DBUtil.getConnection();
			String sql = """
					SELECT * FROM company_profile
					LEFT OUTER JOIN user_account
					ON company_num = user_num
					WHERE company_id = ?
					""";
			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, company_id);
			rs = pstmt.executeQuery();
			if (rs.next()) {
				vo = new CompanyVO();
				vo.setUser_num(rs.getLong("company_num"));
				vo.setCompany_id(rs.getString("company_id"));
				vo.setCompany_passwd(rs.getString("company_passwd"));
				vo.setUser_auth(rs.getInt("user_auth"));
				vo.setCompany_name(rs.getString("company_name"));
				vo.setRep_name(rs.getString("rep_name"));
				vo.setCeo_name(rs.getString("ceo_name"));
			}
		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}
		return vo;
	}

	// ══════════════════════════════════════════
	// 기업 상세 정보 조회 (마이페이지)
	// ══════════════════════════════════════════
	public CompanyVO getCompany(long company_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		CompanyVO vo = null;

		try {
			conn = DBUtil.getConnection();
			String sql = """
					SELECT * FROM company_profile
					LEFT OUTER JOIN user_account
					ON company_num = user_num
					WHERE company_num = ?
					""";
			pstmt = conn.prepareStatement(sql);
			pstmt.setLong(1, company_num);
			rs = pstmt.executeQuery();
			if (rs.next()) {
				vo = new CompanyVO();
				vo.setUser_num(rs.getLong("company_num"));
				vo.setUser_auth(rs.getInt("user_auth"));
				vo.setCompany_id(rs.getString("company_id"));
				vo.setCompany_name(rs.getString("company_name"));
				vo.setBiz_reg_no(rs.getString("biz_reg_no"));
				vo.setCeo_name(rs.getString("ceo_name"));
				vo.setRep_name(rs.getString("rep_name"));
				vo.setEmp_count(rs.getInt("emp_count"));
				vo.setNet_profit(rs.getLong("net_profit"));
				vo.setSales_profit(rs.getLong("sales_profit"));
				vo.setCompany_zipcode(rs.getString("company_zipcode"));
				vo.setCompany_addr1(rs.getString("company_addr1"));
				vo.setCompany_addr2(rs.getString("company_addr2"));
				vo.setCompany_desc(rs.getString("company_desc"));
				vo.setApproval_status(rs.getString("approval_status"));
				vo.setCompany_status(rs.getString("company_status"));
				vo.setCompany_created_at(rs.getDate("company_created_at"));
				vo.setCompany_updated_at(rs.getDate("company_updated_at"));
			}
		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}
		return vo;
	}

	// ══════════════════════════════════════════
	// 기업 정보 수정
	// ══════════════════════════════════════════
	public void updateCompany(CompanyVO vo) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		int cnt = 0;

		try {
			conn = DBUtil.getConnection();
			String sql = """
					UPDATE company_profile
					SET company_name = ?,
					    ceo_name     = ?,
					    rep_name     = ?,
					    company_zipcode = ?,
					    company_addr1   = ?,
					    company_addr2   = ?,
					    company_desc    = ?,
					    company_updated_at = SYSDATE
					WHERE company_num = ?
					""";
			pstmt = conn.prepareStatement(sql);
			pstmt.setString(++cnt, vo.getCompany_name());
			pstmt.setString(++cnt, vo.getCeo_name());
			pstmt.setString(++cnt, vo.getRep_name());
			pstmt.setString(++cnt, vo.getCompany_zipcode());
			pstmt.setString(++cnt, vo.getCompany_addr1());
			pstmt.setString(++cnt, vo.getCompany_addr2());
			pstmt.setString(++cnt, vo.getCompany_desc());
			pstmt.setLong(++cnt, vo.getUser_num());
			pstmt.executeUpdate();
		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}

	// ══════════════════════════════════════════
	// 등록 공고 수 조회
	// ══════════════════════════════════════════
	public int getPostCount(long company_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		int count = 0;

		try {
			conn = DBUtil.getConnection();
			// 공고 테이블명은 프로젝트에 맞게 수정
			String sql = "SELECT COUNT(*) FROM job_posting WHERE company_num = ?";
			pstmt = conn.prepareStatement(sql);
			pstmt.setLong(1, company_num);
			rs = pstmt.executeQuery();
			if (rs.next()) count = rs.getInt(1);
		} catch (Exception e) {
			// 테이블 없으면 0 반환
			count = 0;
		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}
		return count;
	}

	// ══════════════════════════════════════════
	// 총 지원자 수 조회
	// ══════════════════════════════════════════
	public int getApplicantCount(long company_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		int count = 0;

		try {
			conn = DBUtil.getConnection();
			// 지원 테이블명은 프로젝트에 맞게 수정
			String sql = """
					SELECT COUNT(*) FROM job_apply
					WHERE posting_num IN (
					    SELECT posting_num FROM job_posting WHERE company_num = ?
					)
					""";
			pstmt = conn.prepareStatement(sql);
			pstmt.setLong(1, company_num);
			rs = pstmt.executeQuery();
			if (rs.next()) count = rs.getInt(1);
		} catch (Exception e) {
			count = 0;
		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}
		return count;
	}

	// ══════════════════════════════════════════
	// 회사 가입
	// ══════════════════════════════════════════
	public void companyRegister(CompanyVO company) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt  = null;
		PreparedStatement pstmt2 = null;
		int cnt = 0;

		try {
			conn = DBUtil.getConnection();
			conn.setAutoCommit(false);

			String sql = """
					INSERT INTO user_account (user_num, user_id, user_auth)
					VALUES (user_seq.nextval, ?, 3)
					""";
			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, company.getCompany_id());
			pstmt.executeUpdate();

			sql = """
					INSERT INTO company_profile (company_num, company_id, company_passwd,
					company_name, biz_reg_no, ceo_name, rep_name, emp_count, founded_date,
					net_profit, sales_profit, company_zipcode, company_addr1, company_addr2,
					company_desc)
					VALUES (user_seq.currval, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
					""";
			pstmt2 = conn.prepareStatement(sql);
			pstmt2.setString(++cnt, company.getCompany_id());
			pstmt2.setString(++cnt, company.getCompany_passwd());
			pstmt2.setString(++cnt, company.getCompany_name());
			pstmt2.setString(++cnt, company.getBiz_reg_no());
			pstmt2.setString(++cnt, company.getCeo_name());
			pstmt2.setString(++cnt, company.getRep_name());
			pstmt2.setInt(++cnt, company.getEmp_count());
			pstmt2.setDate(++cnt, company.getFounded_Date());
			pstmt2.setLong(++cnt, company.getNet_profit());
			pstmt2.setLong(++cnt, company.getSales_profit());
			pstmt2.setString(++cnt, company.getCompany_zipcode());
			pstmt2.setString(++cnt, company.getCompany_addr1());
			pstmt2.setString(++cnt, company.getCompany_addr2());
			pstmt2.setString(++cnt, company.getCompany_desc());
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
	// 담당자명 + 사업자등록번호로 기업 아이디 찾기
	// ══════════════════════════════════════════
	public String findCompanyId(String managerName, String businessNum) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		String companyId = null;

		try {
			conn = DBUtil.getConnection();

			String sql = """
					SELECT company_id
					FROM company_profile
					WHERE rep_name = ?
					AND biz_reg_no = ?
					""";

			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, managerName);
			pstmt.setString(2, businessNum);

			rs = pstmt.executeQuery();

			if(rs.next()) {
				companyId = rs.getString("company_id");
			}

		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return companyId;
	}
	// 기업회원 비밀번호 찾기 정보 확인
	public boolean checkCompanyForPw(String companyId, String managerName, String businessNum) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		boolean result = false;

		try {
			conn = DBUtil.getConnection();

			String sql = """
					SELECT company_id
					FROM company_profile
					WHERE company_id = ?
					AND rep_name = ?
					AND biz_reg_no = ?
					""";

			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, companyId);
			pstmt.setString(2, managerName);
			pstmt.setString(3, businessNum);

			rs = pstmt.executeQuery();

			if(rs.next()) {
				result = true;
			}

		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return result;
	}

	// 기업회원 비밀번호 변경
	public void updateCompanyPassword(String companyId, String password) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;

		try {
			conn = DBUtil.getConnection();

			String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());

			String sql = "UPDATE company_profile SET COMPANY_PASSWD=? WHERE COMPANY_ID=?";
			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, hashedPassword);
			pstmt.setString(2, companyId);

			pstmt.executeUpdate();

		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}
	
	
	//림
	// 가입 신청/승인/반려 기업 수
	public int getAdminCompanyCount(String keyfield, String keyword, String approval_status) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		String sql = null;
		boolean isSearch = false;
		int count = 0;

		try {
			conn = DBUtil.getConnection();

			sql = "SELECT COUNT(*) FROM company_profile "
			    + "WHERE approval_status = ? ";

			if (keyword != null && !"".equals(keyword.trim())) {
				if ("company_name".equals(keyfield)) {
					sql += "AND company_name LIKE ? ";
					isSearch = true;
				} else if ("rep_name".equals(keyfield)) {
					sql += "AND rep_name LIKE ? ";
					isSearch = true;
				} else if ("biz_reg_no".equals(keyfield)) {
					sql += "AND biz_reg_no LIKE ? ";
					isSearch = true;
				} else if ("ceo_name".equals(keyfield)) {
					sql += "AND ceo_name LIKE ? ";
					isSearch = true;
				}
			}

			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, approval_status);

			if (isSearch) {
				pstmt.setString(2, "%" + keyword.trim() + "%");
			}

			rs = pstmt.executeQuery();

			if (rs.next()) {
				count = rs.getInt(1);
			}

		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return count;
	}

	// 가입 신청/승인/반려 기업 목록
	public List<CompanyVO> getAdminCompanyList(int start, int end,
			String keyfield, String keyword, String approval_status) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		List<CompanyVO> list = new ArrayList<CompanyVO>();
		String sql = null;
		boolean isSearch = false;

		try {
			conn = DBUtil.getConnection();

			sql = "SELECT company_num, company_id, company_name, biz_reg_no, "
			    + "ceo_name, rep_name, approval_status, company_status, company_created_at "
			    + "FROM company_profile "
			    + "WHERE approval_status = ? ";

			if (keyword != null && !"".equals(keyword.trim())) {
				if ("company_name".equals(keyfield)) {
					sql += "AND company_name LIKE ? ";
					isSearch = true;
				} else if ("rep_name".equals(keyfield)) {
					sql += "AND rep_name LIKE ? ";
					isSearch = true;
				} else if ("biz_reg_no".equals(keyfield)) {
					sql += "AND biz_reg_no LIKE ? ";
					isSearch = true;
				} else if ("ceo_name".equals(keyfield)) {
					sql += "AND ceo_name LIKE ? ";
					isSearch = true;
				}
			}

			sql += "ORDER BY company_num DESC OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";

			pstmt = conn.prepareStatement(sql);

			int cnt = 0;
			pstmt.setString(++cnt, approval_status);

			if (isSearch) {
				pstmt.setString(++cnt, "%" + keyword.trim() + "%");
			}

			pstmt.setInt(++cnt, start - 1);
			pstmt.setInt(++cnt, end - start + 1);

			rs = pstmt.executeQuery();

			while (rs.next()) {
				CompanyVO company = new CompanyVO();

				company.setUser_num(rs.getLong("company_num"));
				company.setCompany_id(rs.getString("company_id"));
				company.setCompany_name(rs.getString("company_name"));
				company.setBiz_reg_no(rs.getString("biz_reg_no"));
				company.setCeo_name(rs.getString("ceo_name"));
				company.setRep_name(rs.getString("rep_name"));
				company.setApproval_status(rs.getString("approval_status"));
				company.setCompany_status(rs.getString("company_status"));
				company.setCompany_created_at(rs.getDate("company_created_at"));

				list.add(company);
			}

		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return list;
	}

	// 관리자 - 승인/반려 처리
	public void updateApprovalStatus(long company_num, String approval_status) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;

		try {
			conn = DBUtil.getConnection();

			pstmt = conn.prepareStatement(
				"UPDATE company_profile "
			  + "SET approval_status = ?, company_updated_at = SYSDATE "
			  + "WHERE company_num = ?"
			);

			pstmt.setString(1, approval_status);
			pstmt.setLong(2, company_num);

			pstmt.executeUpdate();

		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}

	// 관리자 - 기업 상태 변경
	public void updateCompanyStatus(long company_num, String company_status) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;

		try {
			conn = DBUtil.getConnection();

			pstmt = conn.prepareStatement(
				"UPDATE company_profile "
			  + "SET company_status = ?, company_updated_at = SYSDATE "
			  + "WHERE company_num = ?"
			);

			pstmt.setString(1, company_status);
			pstmt.setLong(2, company_num);

			pstmt.executeUpdate();

		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}
}