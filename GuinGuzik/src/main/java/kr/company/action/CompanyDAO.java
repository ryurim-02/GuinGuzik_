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
				vo.setApproval_status(rs.getString("approval_status"));
				vo.setCompany_status(rs.getString("company_status"));
				vo.setApproved_once(rs.getString("approved_once"));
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
				vo.setApproved_once(rs.getString("approved_once"));
				vo.setCompany_created_at(rs.getDate("company_created_at"));
				vo.setCompany_updated_at(rs.getDate("company_updated_at"));
				vo.setFounded_Date(rs.getDate("founded_date"));
				vo.setJob_num(rs.getInt("job_num"));
				vo.setRegion_num(rs.getInt("region_num"));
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
					    approval_status = '대기',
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
	public long companyRegister(CompanyVO company) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt  = null;
		PreparedStatement pstmt2 = null;
		PreparedStatement pstmt3 = null;
		ResultSet rs = null;
		long user_num = 0;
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

			// ★ currval로 방금 채번된 user_num 가져오기
			pstmt3 = conn.prepareStatement("SELECT user_seq.currval FROM dual");
			rs = pstmt3.executeQuery();
			if (rs.next()) user_num = rs.getLong(1);

			sql = """
					INSERT INTO company_profile (company_num, company_id, company_passwd,
					company_name, biz_reg_no, ceo_name, rep_name, emp_count, founded_date,
					net_profit, sales_profit, company_zipcode, company_addr1, company_addr2,
					job_num, region_num, company_desc)
					VALUES (user_seq.currval, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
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
			pstmt2.setInt(++cnt, company.getJob_num());
			pstmt2.setInt(++cnt, company.getRegion_num());
			pstmt2.setString(++cnt, company.getCompany_desc());
			pstmt2.executeUpdate();

			conn.commit();
		} catch (Exception e) {
			if (conn != null) conn.rollback();
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(rs,   pstmt3, null);
			DBUtil.executeClose(null, pstmt2, null);
			DBUtil.executeClose(null, pstmt,  conn);
		}
		return user_num; // ★ 채번된 user_num 반환 (직무 추가 요청에 사용)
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
	public int getAdminCompanyCount(String keyfield, String keyword,
			String approval_status, String company_status) throws Exception {

		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		String sql = null;
		boolean isSearch = false;
		boolean isCompanyStatus = false;
		int count = 0;

		try {
			conn = DBUtil.getConnection();

			sql = "SELECT COUNT(*) "
					+ "FROM company_profile c "
					+ "WHERE c.approval_status = ? ";

			// 승인된 기업 탭에서만 활성/정지/탈퇴 필터 적용
			if ("승인".equals(approval_status)
					&& company_status != null
					&& !"".equals(company_status.trim())
					&& !"전체".equals(company_status)) {

				sql += "AND c.company_status = ? ";
				isCompanyStatus = true;
			}

			// 검색
			if (keyword != null && !"".equals(keyword.trim())) {
				if ("company_num".equals(keyfield)) {
					sql += "AND c.company_num = ? ";
					isSearch = true;
				} else if ("company_name".equals(keyfield)) {
					sql += "AND c.company_name LIKE ? ";
					isSearch = true;
				} else if ("rep_name".equals(keyfield)) {
					sql += "AND c.rep_name LIKE ? ";
					isSearch = true;
				} else if ("biz_reg_no".equals(keyfield)) {
					sql += "AND c.biz_reg_no LIKE ? ";
					isSearch = true;
				} else if ("ceo_name".equals(keyfield)) {
					sql += "AND c.ceo_name LIKE ? ";
					isSearch = true;
				}
			}

			pstmt = conn.prepareStatement(sql);

			int cnt = 0;

			pstmt.setString(++cnt, approval_status);

			if (isCompanyStatus) {
				pstmt.setString(++cnt, company_status);
			}

			if (isSearch) {
				if ("company_num".equals(keyfield)) {
					pstmt.setLong(++cnt, Long.parseLong(keyword.trim()));
				} else {
					pstmt.setString(++cnt, "%" + keyword.trim() + "%");
				}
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
	// 가입 신청/승인/반려 기업 목록
	public List<CompanyVO> getAdminCompanyList(int start, int end,
			String keyfield, String keyword,
			String approval_status, String company_status) throws Exception {

		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		List<CompanyVO> list = new ArrayList<CompanyVO>();
		String sql = null;
		boolean isSearch = false;
		boolean isCompanyStatus = false;

		try {
			conn = DBUtil.getConnection();

			sql = "SELECT c.company_num, c.company_id, c.company_name, c.biz_reg_no, "
					+ "c.ceo_name, c.rep_name, c.emp_count, c.founded_date, "
					+ "c.net_profit, c.sales_profit, c.company_zipcode, "
					+ "c.company_addr1, c.company_addr2, "
					+ "c.job_num, c.region_num, c.company_desc, "
					+ "c.approval_status, c.company_status, c.approved_once, "
					+ "c.company_created_at, c.company_updated_at, "
					+ "CASE "
					+ "WHEN u.update_num IS NOT NULL THEN '정보 수정' "
					+ "ELSE '신규 가입' "
					+ "END AS request_type, "
					+ "u.company_name AS update_company_name, "
					+ "u.biz_reg_no AS update_biz_reg_no, "
					+ "u.ceo_name AS update_ceo_name, "
					+ "u.rep_name AS update_rep_name, "
					+ "u.emp_count AS update_emp_count, "
					+ "u.founded_date AS update_founded_date, "
					+ "u.net_profit AS update_net_profit, "
					+ "u.sales_profit AS update_sales_profit, "
					+ "u.company_zipcode AS update_company_zipcode, "
					+ "u.company_addr1 AS update_company_addr1, "
					+ "u.company_addr2 AS update_company_addr2, "
					+ "u.job_num AS update_job_num, "
					+ "u.region_num AS update_region_num, "
					+ "u.company_desc AS update_company_desc "
					+ "FROM company_profile c "
					+ "LEFT OUTER JOIN company_profile_update u "
					+ "ON c.company_num = u.company_num "
					+ "AND u.update_status = '대기' "
					+ "WHERE c.approval_status = ? ";

			// 승인된 기업 탭에서만 전체/활성/정지/탈퇴 필터 적용
			if ("승인".equals(approval_status)
					&& company_status != null
					&& !"".equals(company_status.trim())
					&& !"전체".equals(company_status)) {

				sql += "AND c.company_status = ? ";
				isCompanyStatus = true;
			}

			// 검색
			if (keyword != null && !"".equals(keyword.trim())) {
				if ("company_num".equals(keyfield)) {
					sql += "AND c.company_num = ? ";
					isSearch = true;
				} else if ("company_name".equals(keyfield)) {
					sql += "AND c.company_name LIKE ? ";
					isSearch = true;
				} else if ("rep_name".equals(keyfield)) {
					sql += "AND c.rep_name LIKE ? ";
					isSearch = true;
				} else if ("biz_reg_no".equals(keyfield)) {
					sql += "AND c.biz_reg_no LIKE ? ";
					isSearch = true;
				} else if ("ceo_name".equals(keyfield)) {
					sql += "AND c.ceo_name LIKE ? ";
					isSearch = true;
				}
			}

			sql += "ORDER BY c.company_num DESC "
					+ "OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";

			pstmt = conn.prepareStatement(sql);

			int cnt = 0;

			pstmt.setString(++cnt, approval_status);

			if (isCompanyStatus) {
				pstmt.setString(++cnt, company_status);
			}

			if (isSearch) {
				if ("company_num".equals(keyfield)) {
					pstmt.setLong(++cnt, Long.parseLong(keyword.trim()));
				} else {
					pstmt.setString(++cnt, "%" + keyword.trim() + "%");
				}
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
				company.setApproved_once(rs.getString("approved_once"));
				company.setRequest_type(rs.getString("request_type"));
				company.setCompany_created_at(rs.getDate("company_created_at"));
				company.setCompany_updated_at(rs.getDate("company_updated_at"));

				company.setEmp_count(rs.getInt("emp_count"));
				company.setFounded_Date(rs.getDate("founded_date"));
				company.setNet_profit(rs.getLong("net_profit"));
				company.setSales_profit(rs.getLong("sales_profit"));
				company.setCompany_zipcode(rs.getString("company_zipcode"));
				company.setCompany_addr1(rs.getString("company_addr1"));
				company.setCompany_addr2(rs.getString("company_addr2"));
				company.setJob_num(rs.getInt("job_num"));
				company.setRegion_num(rs.getInt("region_num"));
				company.setCompany_desc(rs.getString("company_desc"));

				company.setUpdate_company_name(rs.getString("update_company_name"));
				company.setUpdate_biz_reg_no(rs.getString("update_biz_reg_no"));
				company.setUpdate_ceo_name(rs.getString("update_ceo_name"));
				company.setUpdate_rep_name(rs.getString("update_rep_name"));
				company.setUpdate_emp_count(rs.getInt("update_emp_count"));
				company.setUpdate_founded_date(rs.getDate("update_founded_date"));
				company.setUpdate_net_profit(rs.getLong("update_net_profit"));
				company.setUpdate_sales_profit(rs.getLong("update_sales_profit"));
				company.setUpdate_company_zipcode(rs.getString("update_company_zipcode"));
				company.setUpdate_company_addr1(rs.getString("update_company_addr1"));
				company.setUpdate_company_addr2(rs.getString("update_company_addr2"));
				company.setUpdate_job_num(rs.getInt("update_job_num"));
				company.setUpdate_region_num(rs.getInt("update_region_num"));
				company.setUpdate_company_desc(rs.getString("update_company_desc"));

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

			if ("승인".equals(approval_status)) {
			    pstmt = conn.prepareStatement(
			        "UPDATE company_profile "
			      + "SET approval_status = ?, approved_once = 'Y', company_updated_at = SYSDATE "
			      + "WHERE company_num = ?"
			    );
			} else {
			    pstmt = conn.prepareStatement(
			        "UPDATE company_profile "
			      + "SET approval_status = ?, company_updated_at = SYSDATE "
			      + "WHERE company_num = ?"
			    );
			}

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
	
	
	
	// APPROVED_ONCE = 'Y'인 기업은 여기에 저장
	public void updateCompanyApprovalStatusToPending(CompanyVO vo) throws Exception {
	    Connection conn = null;
	    PreparedStatement pstmt = null;
	    int cnt = 0;

	    try {
	        conn = DBUtil.getConnection();

	        String sql = """
	                INSERT INTO company_profile_update (
	                    update_num,
	                    company_num,
	                    company_name,
	                    biz_reg_no,
	                    ceo_name,
	                    rep_name,
	                    emp_count,
	                    founded_date,
	                    net_profit,
	                    sales_profit,
	                    company_zipcode,
	                    company_addr1,
	                    company_addr2,
	                    job_num,
	                    region_num,
	                    company_desc
	                ) VALUES (
	                    company_profile_update_seq.NEXTVAL,
	                    ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?
	                )
	                """;

	        pstmt = conn.prepareStatement(sql);
	        pstmt.setLong(++cnt, vo.getUser_num());
	        pstmt.setString(++cnt, vo.getCompany_name());
	        pstmt.setString(++cnt, vo.getBiz_reg_no());
	        pstmt.setString(++cnt, vo.getCeo_name());
	        pstmt.setString(++cnt, vo.getRep_name());
	        pstmt.setInt(++cnt, vo.getEmp_count());
	        pstmt.setDate(++cnt, vo.getFounded_Date());
	        pstmt.setLong(++cnt, vo.getNet_profit());
	        pstmt.setLong(++cnt, vo.getSales_profit());
	        pstmt.setString(++cnt, vo.getCompany_zipcode());
	        pstmt.setString(++cnt, vo.getCompany_addr1());
	        pstmt.setString(++cnt, vo.getCompany_addr2());
	        pstmt.setInt(++cnt, vo.getJob_num());
	        pstmt.setInt(++cnt, vo.getRegion_num());
	        pstmt.setString(++cnt, vo.getCompany_desc());

	        pstmt.executeUpdate();

	    } finally {
	        DBUtil.executeClose(null, pstmt, conn);
	    }
	}
	
	
	//승인 받은 기업이 수정 신청하면 상태를 대기로 바꾸는 메서드
	public void updateCompanyApprovalStatusToPending(long company_num) throws Exception {
	    Connection conn = null;
	    PreparedStatement pstmt = null;

	    try {
	        conn = DBUtil.getConnection();

	        String sql = """
	                UPDATE company_profile
	                SET approval_status = '대기',
	                    company_updated_at = SYSDATE
	                WHERE company_num = ?
	                """;

	        pstmt = conn.prepareStatement(sql);
	        pstmt.setLong(1, company_num);
	        pstmt.executeUpdate();

	    } finally {
	        DBUtil.executeClose(null, pstmt, conn);
	    }
	}
	
	
	// 승인받은 적 있는 기업 - 정보 수정 요청
	public void requestCompanyUpdate(CompanyVO vo) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		PreparedStatement pstmt2 = null;
		int cnt = 0;

		try {
			conn = DBUtil.getConnection();
			conn.setAutoCommit(false);

			// 1. 수정 요청 내용을 임시 테이블에 저장
			String sql = """
					INSERT INTO company_profile_update (
					    update_num,
					    company_num,
					    company_name,
					    biz_reg_no,
					    ceo_name,
					    rep_name,
					    emp_count,
					    founded_date,
					    net_profit,
					    sales_profit,
					    company_zipcode,
					    company_addr1,
					    company_addr2,
					    job_num,
					    region_num,
					    company_desc
					) VALUES (
					    company_profile_update_seq.NEXTVAL,
					    ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?
					)
					""";

			pstmt = conn.prepareStatement(sql);
			pstmt.setLong(++cnt, vo.getUser_num());
			pstmt.setString(++cnt, vo.getCompany_name());
			pstmt.setString(++cnt, vo.getBiz_reg_no());
			pstmt.setString(++cnt, vo.getCeo_name());
			pstmt.setString(++cnt, vo.getRep_name());
			pstmt.setInt(++cnt, vo.getEmp_count());
			pstmt.setDate(++cnt, vo.getFounded_Date());
			pstmt.setLong(++cnt, vo.getNet_profit());PreparedStatement pstmt3 = null;
			pstmt.setLong(++cnt, vo.getSales_profit());
			pstmt.setString(++cnt, vo.getCompany_zipcode());
			pstmt.setString(++cnt, vo.getCompany_addr1());
			pstmt.setString(++cnt, vo.getCompany_addr2());
			pstmt.setInt(++cnt, vo.getJob_num());
			pstmt.setInt(++cnt, vo.getRegion_num());
			pstmt.setString(++cnt, vo.getCompany_desc());

			pstmt.executeUpdate();

			// 2. 원본 기업 상태만 다시 승인대기로 변경
			sql = """
					UPDATE company_profile
					SET approval_status = '대기',
					    company_updated_at = SYSDATE
					WHERE company_num = ?
					""";

			pstmt2 = conn.prepareStatement(sql);
			pstmt2.setLong(1, vo.getUser_num());
			pstmt2.executeUpdate();

			conn.commit();

		} catch (Exception e) {
			if (conn != null) conn.rollback();
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(null, pstmt2, null);
			DBUtil.executeClose(null, pstmt, conn);
		}
	}
	
	
	//대기 중인 수정 요청이 있는지 확인하는 메서드
	public int getPendingCompanyUpdateCount(long company_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		int count = 0;

		try {
			conn = DBUtil.getConnection();

			String sql = """
					SELECT COUNT(*)
					FROM company_profile_update
					WHERE company_num = ?
					AND update_status = '대기'
					""";

			pstmt = conn.prepareStatement(sql);
			pstmt.setLong(1, company_num);

			rs = pstmt.executeQuery();

			if (rs.next()) {
				count = rs.getInt(1);
			}

		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return count;
	}
	
	
	
	//기업 수정 요청 승인 처리 메서드
	//이 메서드는 company_profile_update에 있는 값을 company_profile로 반영함
	public void approveCompanyUpdate(long company_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		PreparedStatement pstmt2 = null;
		//PreparedStatement pstmt3 = null;

		try {
			conn = DBUtil.getConnection();
			conn.setAutoCommit(false);

			// 1. 임시저장 테이블 값을 원본 기업 테이블에 반영
			String sql = """
					UPDATE company_profile c
					SET (
					    company_name,
					    biz_reg_no,
					    ceo_name,
					    rep_name,
					    emp_count,
					    founded_date,
					    net_profit,
					    sales_profit,
					    company_zipcode,
					    company_addr1,
					    company_addr2,
					    job_num,
					    region_num,
					    company_desc,
					    approval_status,
					    company_updated_at
					) = (
					    SELECT
					        u.company_name,
					        u.biz_reg_no,
					        u.ceo_name,
					        u.rep_name,
					        u.emp_count,
					        u.founded_date,
					        u.net_profit,
					        u.sales_profit,
					        u.company_zipcode,
					        u.company_addr1,
					        u.company_addr2,
					        u.job_num,
					        u.region_num,
					        u.company_desc,
					        '승인',
					        SYSDATE
					    FROM company_profile_update u
					    WHERE u.company_num = ?
					    AND u.update_status = '대기'
					)
					WHERE c.company_num = ?
					""";

			pstmt = conn.prepareStatement(sql);
			pstmt.setLong(1, company_num);
			pstmt.setLong(2, company_num);
			pstmt.executeUpdate();

			// 2. 임시저장 테이블 상태를 승인으로 변경
			sql = """
					UPDATE company_profile_update
					SET update_status = '승인',
					    update_result_at = SYSDATE
					WHERE company_num = ?
					AND update_status = '대기'
					""";

			pstmt2 = conn.prepareStatement(sql);
			pstmt2.setLong(1, company_num);
			pstmt2.executeUpdate();

			conn.commit();

		} catch (Exception e) {
			if (conn != null) conn.rollback();
			throw new Exception(e);
		} finally {
			//DBUtil.executeClose(null, pstmt3, null);
			DBUtil.executeClose(null, pstmt2, null);
			DBUtil.executeClose(null, pstmt, conn);
		}
	}
	
	
	//기업 수정 요청 반려 처리
	//반려하면 원본 정보는 그대로 두고, 기업 상태만 다시 승인으로 돌려야 함
	public void rejectCompanyUpdate(long company_num, String reject_reason) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		PreparedStatement pstmt2 = null;

		try {
			conn = DBUtil.getConnection();
			conn.setAutoCommit(false);

			// 1. 수정 요청 상태를 반려로 변경
			String sql = """
					UPDATE company_profile_update
					SET update_status = '반려',
					    reject_reason = ?,
					    update_result_at = SYSDATE
					WHERE company_num = ?
					AND update_status = '대기'
					""";

			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, reject_reason);
			pstmt.setLong(2, company_num);
			pstmt.executeUpdate();

			// 2. 기업 상태는 다시 승인으로 복구
			sql = """
					UPDATE company_profile
					SET approval_status = '승인',
					    company_updated_at = SYSDATE
					WHERE company_num = ?
					""";

			pstmt2 = conn.prepareStatement(sql);
			pstmt2.setLong(1, company_num);
			pstmt2.executeUpdate();

			conn.commit();

		} catch (Exception e) {
			if (conn != null) conn.rollback();
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(null, pstmt2, null);
			DBUtil.executeClose(null, pstmt, conn);
		}
	}
	
	
	
	// 관리자 - 기업 30일 정지
	public void stopCompany30Days(long company_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		PreparedStatement pstmt2 = null;

		try {
			conn = DBUtil.getConnection();
			conn.setAutoCommit(false);

			String sql = """
					UPDATE user_account
					SET stop_type = 1,
					    stop_end_date = SYSDATE + 30
					WHERE user_num = ?
					""";
			pstmt = conn.prepareStatement(sql);
			pstmt.setLong(1, company_num);
			pstmt.executeUpdate();

			sql = """
					UPDATE company_profile
					SET company_status = '정지',
					    company_updated_at = SYSDATE
					WHERE company_num = ?
					""";
			pstmt2 = conn.prepareStatement(sql);
			pstmt2.setLong(1, company_num);
			pstmt2.executeUpdate();

			conn.commit();

		} catch (Exception e) {
			if (conn != null) conn.rollback();
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(null, pstmt2, null);
			DBUtil.executeClose(null, pstmt, conn);
		}
	}

	// 관리자 - 기업 영구 정지
	public void stopCompanyPermanent(long company_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		PreparedStatement pstmt2 = null;

		try {
			conn = DBUtil.getConnection();
			conn.setAutoCommit(false);

			String sql = """
					UPDATE user_account
					SET stop_type = 2,
					    stop_end_date = NULL
					WHERE user_num = ?
					""";
			pstmt = conn.prepareStatement(sql);
			pstmt.setLong(1, company_num);
			pstmt.executeUpdate();

			sql = """
					UPDATE company_profile
					SET company_status = '정지',
					    company_updated_at = SYSDATE
					WHERE company_num = ?
					""";
			pstmt2 = conn.prepareStatement(sql);
			pstmt2.setLong(1, company_num);
			pstmt2.executeUpdate();

			conn.commit();

		} catch (Exception e) {
			if (conn != null) conn.rollback();
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(null, pstmt2, null);
			DBUtil.executeClose(null, pstmt, conn);
		}
	}

	// 관리자 - 기업 정지 해제
	public void releaseCompanyStop(long company_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		PreparedStatement pstmt2 = null;

		try {
			conn = DBUtil.getConnection();
			conn.setAutoCommit(false);

			String sql = """
					UPDATE user_account
					SET stop_type = 0,
					    stop_end_date = NULL
					WHERE user_num = ?
					""";
			pstmt = conn.prepareStatement(sql);
			pstmt.setLong(1, company_num);
			pstmt.executeUpdate();

			sql = """
					UPDATE company_profile
					SET company_status = '활성',
					    company_updated_at = SYSDATE
					WHERE company_num = ?
					""";
			pstmt2 = conn.prepareStatement(sql);
			pstmt2.setLong(1, company_num);
			pstmt2.executeUpdate();

			conn.commit();

		} catch (Exception e) {
			if (conn != null) conn.rollback();
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(null, pstmt2, null);
			DBUtil.executeClose(null, pstmt, conn);
		}
	}

	// 관리자 - 기업 탈퇴 처리
	public void withdrawCompany(long company_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;

		try {
			conn = DBUtil.getConnection();

			String sql = """
					UPDATE company_profile
					SET company_status = '탈퇴',
					    company_updated_at = SYSDATE
					WHERE company_num = ?
					""";

			pstmt = conn.prepareStatement(sql);
			pstmt.setLong(1, company_num);
			pstmt.executeUpdate();

		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}
	
	
	
	
}