	package kr.job.action;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import kr.util.DBUtil;

public class JobDAO {
	private static JobDAO jobInstance = new JobDAO();
	public static JobDAO getJobInstance () {
		return jobInstance;
	}

	private JobDAO() {}


	//공고 등록
	public void insertJobPost(JobVO job) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		String sql = null;
		int cnt = 0;
		try {
			conn = DBUtil.getConnection();
			sql = """
					INSERT INTO job_post (post_num, company_num, post_title, job_num, 
										  region_num, post_salary, work_start_time, work_end_time,
										  benefit,start_date,end_date,contract,post_content)
					VALUES (job_post_seq.nextval,?,?,?,?,?,?,?,?,?,?,?,?)
					""";
			pstmt = conn.prepareStatement(sql);
			pstmt.setLong(++cnt, job.getCompany_num());
			pstmt.setString(++cnt, job.getPost_title());
			pstmt.setInt(++cnt, job.getJob_num());
			pstmt.setInt(++cnt, job.getRegion_num());
			pstmt.setLong(++cnt, job.getPost_salary());
			pstmt.setInt(++cnt, job.getWork_start_time());
			pstmt.setInt(++cnt, job.getWork_end_time());
			pstmt.setString(++cnt, job.getBenefit());
			pstmt.setDate(++cnt, job.getStart_date());
			pstmt.setDate(++cnt, job.getEnd_date());
			pstmt.setString(++cnt, job.getContract());
			pstmt.setString(++cnt, job.getPost_content());

			pstmt.executeUpdate();

		}catch(Exception e) {
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}
	//공고 수정
	//공고 삭제(논리 삭제)
	//공고 개수 반환
	public int getJobCount(String keyfield, String keyword)
			throws Exception {

		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;

		String sql = null;
		String sub_sql = "";

		int cnt = 0;
		int count = 0;

		try {
			conn = DBUtil.getConnection();

			if(keyword != null && !"".equals(keyword)) {

				if("1".equals(keyfield)) {
					sub_sql +=
							" AND jp.post_title LIKE '%' || ? || '%'";
				}

				else if("2".equals(keyfield)) {
					sub_sql +=
							" AND cp.company_name LIKE '%' || ? || '%'";
				}

				else if("3".equals(keyfield)) {
					sub_sql += """
							AND (
							    jc.job_name LIKE '%' || ? || '%'
							    OR jc.job_details_name LIKE '%' || ? || '%'
							)
							""";
				}

				else if("4".equals(keyfield)) {
					sub_sql += """
							AND (
							    rc.region_name LIKE '%' || ? || '%'
							    OR rc.region_details_name LIKE '%' || ? || '%'
							)
							""";
				}
			}

			sql = """
					SELECT COUNT(*)
					FROM job_post jp
					JOIN company_profile cp
					ON jp.company_num = cp.company_num

					JOIN job_category jc
					ON jp.job_num = jc.job_num

					JOIN region_category rc
					ON jp.region_num = rc.region_num

					WHERE jp.post_status IN ('APPROVED','CLOSE')
					"""
					+ sub_sql;

			pstmt = conn.prepareStatement(sql);

			if(keyword != null && !"".equals(keyword)) {

				pstmt.setString(++cnt, keyword);

				if("3".equals(keyfield) || "4".equals(keyfield)) {

					pstmt.setString(++cnt, keyword);
				}
			}

			rs = pstmt.executeQuery();

			if(rs.next()) {
				count = rs.getInt(1);
			}

		} catch(Exception e) {
			throw new Exception(e);

		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return count;
	}
	//기본 공고글 목록
	public List<JobVO> getJobList(int start, int end, String keyfield, String keyword) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		int cnt = 0;
		String sql = null;
		String sub_sql = "";
		List<JobVO> list = null;
		ResultSet rs = null;

		try {
			conn = DBUtil.getConnection();

			//키필드에 따른 키워드 검색 처리
			if(keyword != null && !"".equals(keyword)) {

				if(keyfield.equals("1")) {
					sub_sql += " AND jp.post_title LIKE '%' || ? || '%'";
				}

				else if(keyfield.equals("2")) {
					sub_sql += " AND cp.company_name LIKE '%' || ? || '%'";
				}

				else if("3".equals(keyfield)) {
					sub_sql += """
							 AND (
							 	jc.job_name LIKE '%' || ? || '%'
							 	OR jc.job_details_name LIKE '%' || ? || '%'
							 )
							""";
				}

				else if("4".equals(keyfield)) {
					sub_sql += """
							 AND (
							 	rc.region_name LIKE '%' || ? || '%'
							 	OR rc.region_details_name LIKE '%' || ? || '%'
							 )
							""";
				}
			}

			sql = """
					SELECT jp.*, cp.company_name,
					jc.job_name, jc.job_details_name,
					rc.region_name, rc.region_details_name
					FROM job_post jp
					JOIN company_profile cp
					ON jp.company_num = cp.company_num
					JOIN job_category jc
					ON jp.job_num = jc.job_num
					JOIN region_category rc
					ON jp.region_num = rc.region_num 
					WHERE jp.post_status IN ('APPROVED','CLOSE') """
					+ sub_sql + """
							 ORDER BY jp.post_num DESC
							OFFSET ? ROWS FETCH NEXT ? ROWS ONLY
									""";
			pstmt = conn.prepareStatement(sql);
			if(keyword != null && !"".equals(keyword)) {
				pstmt.setString(++cnt, keyword);
				if("3".equals(keyfield) || "4".equals(keyfield)) {
					pstmt.setString(++cnt, keyword);
				}
			}
			pstmt.setInt(++cnt, start - 1);//건너뛸 개수
			pstmt.setInt(++cnt, end - start + 1);//가져올 개수

			rs = pstmt.executeQuery();
			list = new ArrayList<JobVO>();
			while(rs.next()) {
				JobVO job = new JobVO();
				job.setPost_num(rs.getLong("post_num"));
				job.setCompany_num(rs.getLong("company_num"));
				job.setPost_status(rs.getString("post_status"));
				job.setPost_title(rs.getString("post_title"));
				job.setPost_salary(rs.getLong("post_salary"));
				job.setCompany_name(rs.getString("company_name"));
				job.setJob_name(rs.getString("job_name"));
				job.setJob_details_name(rs.getString("job_details_name"));
				job.setRegion_name(rs.getString("region_name"));
				job.setRegion_details_name(rs.getString("region_details_name"));
				job.setContract(rs.getString("contract"));
				job.setStart_date(rs.getDate("start_date"));	//모집 시작일
				job.setEnd_date(rs.getDate("end_date"));		//모집 종료일
				job.setWork_start_time(rs.getInt("work_start_time"));	//근무 시작일
				job.setWork_end_time(rs.getInt("work_end_time"));		//근무 종료일
				job.setBenefit(rs.getString("benefit"));
				job.setPost_content(rs.getString("post_content"));

				list.add(job);
			}

		}catch(Exception e) {
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return list;
	}
	//아래 서치리스트 메서드 활용을 위한 뉴 카운트 메서드
	public int getJobSearchCount(
			String keyfield,
			String keyword,
			int job_num,
			int region_num,
			String contract) throws Exception{

		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;

		String sql = null;
		String sub_sql = "";

		int count = 0;
		int cnt = 0;

		try {
			conn = DBUtil.getConnection();

			//직무 필터
			if(job_num > 0) {
				sub_sql += " AND jp.job_num = ? ";
			}

			//지역 필터
			if(region_num > 0) {
				sub_sql += " AND jp.region_num = ? ";
			}

			//고용 방식
			if(contract != null &&
					!"".equals(contract) &&
					!"ALL".equals(contract)) {

				sub_sql += " AND jp.contract = ? ";
			}

			//키워드 검색
			if(keyword != null &&
					!"".equals(keyword.trim())) {

				//제목
				if("title".equals(keyfield)) {

					sub_sql += """
								AND jp.post_title
								LIKE '%' || ? || '%'
							""";
				}

				//회사명
				else if("company".equals(keyfield)) {

					sub_sql += """
								AND cp.company_name
								LIKE '%' || ? || '%'
							""";
				}

				//직무
				else if("job".equals(keyfield)) {

					sub_sql += """
								AND (
									jc.job_name
									LIKE '%' || ? || '%'

									OR

									jc.job_details_name
									LIKE '%' || ? || '%'
								)
							""";
				}

				//지역
				else if("region".equals(keyfield)) {

					sub_sql += """
								AND (
									rc.region_name
									LIKE '%' || ? || '%'

									OR

									rc.region_details_name
									LIKE '%' || ? || '%'
								)
							""";
				}

				//기본값
				else {

					sub_sql += """
								AND jp.post_title
								LIKE '%' || ? || '%'
							""";
				}
			}

			sql = """
						SELECT COUNT(*)

						FROM job_post jp

						JOIN company_profile cp
						ON jp.company_num = cp.company_num

						JOIN job_category jc
						ON jp.job_num = jc.job_num

						JOIN region_category rc
						ON jp.region_num = rc.region_num

						WHERE jp.post_status
						IN ('APPROVED','CLOSE')
					"""
					+ sub_sql;

			pstmt = conn.prepareStatement(sql);

			//직무
			if(job_num > 0) {
				pstmt.setInt(++cnt, job_num);
			}

			//지역
			if(region_num > 0) {
				pstmt.setInt(++cnt, region_num);
			}

			//고용 방식
			if(contract != null &&
					!"".equals(contract) &&
					!"ALL".equals(contract)) {

				pstmt.setString(++cnt, contract);
			}

			//키워드 바인딩
			if(keyword != null &&
					!"".equals(keyword.trim())) {

				//직무
				if("job".equals(keyfield)) {

					pstmt.setString(++cnt, keyword);
					pstmt.setString(++cnt, keyword);
				}

				//지역
				else if("region".equals(keyfield)) {

					pstmt.setString(++cnt, keyword);
					pstmt.setString(++cnt, keyword);
				}

				//나머지
				else {

					pstmt.setString(++cnt, keyword);
				}
			}

			rs = pstmt.executeQuery();

			if(rs.next()) {
				count = rs.getInt(1);
			}

		}catch(Exception e) {
			e.printStackTrace();
			throw new Exception(e);

		}finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return count;
	}


	//독립적인 키필드를 통한 세분화 검색
	public List<JobVO> getJobSearchList(
			int start,
			int end,
			String keyfield,
			String keyword,
			int job_num,
			int region_num,
			String contract,
			String sort) throws Exception{

		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		List<JobVO> list = null;

		String sql = null;
		String sub_sql = "";
		String order_sql = "";

		int cnt = 0;

		try {
			conn = DBUtil.getConnection();

			//직무 필터
			if(job_num > 0) {
				sub_sql += " AND jp.job_num = ?";
			}

			//지역 필터
			if(region_num > 0) {
				sub_sql += " AND jp.region_num = ?";
			}

			//고용 형태
			if(contract != null &&
					!"".equals(contract) &&
					!"ALL".equals(contract)) {

				sub_sql += " AND jp.contract = ?";
			}

			//키워드 검색
			if(keyword != null && !"".equals(keyword.trim())) {

				//제목
				if("title".equals(keyfield)) {
					sub_sql += " AND jp.post_title LIKE '%' || ? || '%'";
				}

				//회사명
				else if("company".equals(keyfield)) {
					sub_sql += " AND cp.company_name LIKE '%' || ? || '%'";
				}

				//직무
				else if("job".equals(keyfield)) {
					sub_sql += " AND (jc.job_name LIKE '%' || ? || '%' "
							+ "OR jc.job_details_name LIKE '%' || ? || '%')";
				}

				//지역
				else if("region".equals(keyfield)) {
					sub_sql += " AND (rc.region_name LIKE '%' || ? || '%' "
							+ "OR rc.region_details_name LIKE '%' || ? || '%')";
				}

				//기본값
				else {
					sub_sql += " AND jp.post_title LIKE '%' || ? || '%'";
				}
			}

			//정렬
			//기본 최신순
			order_sql = " ORDER BY jp.post_num DESC ";

			//급여 높은순
			if("salary".equals(sort)) {
				order_sql = " ORDER BY jp.post_salary DESC ";
			}

			//마감 임박순
			else if("deadline".equals(sort)) {
				order_sql = " ORDER BY jp.end_date ASC ";
			}

			sql = """
			        SELECT
			            jp.*,
			            cp.company_name,
			            jc.job_name,
			            jc.job_details_name,
			            jc.job_sort,
			            rc.region_name,
			            rc.region_details_name,
			            rc.region_sort,
			            TRUNC(jp.end_date) - TRUNC(SYSDATE) AS days_left

			        FROM job_post jp

			        JOIN company_profile cp
			        ON jp.company_num = cp.company_num

			        JOIN job_category jc
			        ON jp.job_num = jc.job_num

			        JOIN region_category rc
			        ON jp.region_num = rc.region_num

			        WHERE jp.post_status
			        IN ('APPROVED', 'CLOSE')
			        """
			        + sub_sql
			        + order_sql
			        +
			                """
			                OFFSET ? ROWS
			                FETCH NEXT ? ROWS ONLY
			                """;

			pstmt = conn.prepareStatement(sql);

			//직무
			if(job_num > 0) {
				pstmt.setInt(++cnt, job_num);
			}

			//지역
			if(region_num > 0) {
				pstmt.setInt(++cnt, region_num);
			}

			//고용형태
			if(contract != null &&
					!"".equals(contract) &&
					!"ALL".equals(contract)) {

				pstmt.setString(++cnt, contract);
			}

			//키워드 바인딩
			if(keyword != null && !"".equals(keyword.trim())) {

				//직무
				if("job".equals(keyfield)) {

					pstmt.setString(++cnt, keyword);
					pstmt.setString(++cnt, keyword);
				}

				//지역
				else if("region".equals(keyfield)) {

					pstmt.setString(++cnt, keyword);
					pstmt.setString(++cnt, keyword);
				}

				//나머지
				else {

					pstmt.setString(++cnt, keyword);
				}
			}

			//페이징
			pstmt.setInt(++cnt, start - 1);
			pstmt.setInt(++cnt, end - start + 1);

			rs = pstmt.executeQuery();

			list = new ArrayList<JobVO>();

			while(rs.next()) {

				JobVO job = new JobVO();

				job.setPost_num(rs.getLong("post_num"));
				job.setPost_status(rs.getString("post_status"));
				job.setPost_title(rs.getString("post_title"));
				job.setPost_salary(rs.getLong("post_salary"));

				job.setCompany_name(rs.getString("company_name"));

				job.setJob_name(rs.getString("job_name"));
				job.setJob_details_name(rs.getString("job_details_name"));

				job.setRegion_name(rs.getString("region_name"));
				job.setRegion_details_name(rs.getString("region_details_name"));

				job.setContract(rs.getString("contract"));

				job.setStart_date(rs.getDate("start_date"));
				job.setEnd_date(rs.getDate("end_date"));

				job.setWork_start_time(rs.getInt("work_start_time"));
				job.setWork_end_time(rs.getInt("work_end_time"));

				job.setBenefit(rs.getString("benefit"));
				job.setPost_content(rs.getString("post_content"));

				job.setJob_sort(rs.getInt("job_sort"));
				job.setRegion_sort(rs.getInt("region_sort"));
				
				job.setDays_left(rs.getLong("days_left"));
				
				list.add(job); 
			}
			System.out.println(sql);
		}catch(Exception e) {
			e.printStackTrace();
			throw new Exception(e);

		}finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return list;
	}

	//공고 상세조회
	public JobVO jobdetail(long post_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		String sql = null;
		JobVO job = null;

		try {
			conn = DBUtil.getConnection();

			sql = """
					SELECT jp.*,
					       jp.company_num AS post_company_num,
					       cp.company_name,
					       cp.biz_reg_no,
					       cp.ceo_name,
					       cp.rep_name,
					       cp.emp_count,
					       cp.founded_date,
					       cp.net_profit,
					       cp.sales_profit,
					       cp.company_zipcode,
					       cp.company_addr1,
					       cp.company_desc,
					       jc.job_name,
					       jc.job_details_name,
					       rc.region_name,
					       rc.region_details_name
					FROM job_post jp
					JOIN company_profile cp
					  ON jp.company_num = cp.company_num
					JOIN job_category jc
					  ON jp.job_num = jc.job_num
					JOIN region_category rc
					  ON jp.region_num = rc.region_num
					WHERE jp.post_num = ?
					""";

			pstmt = conn.prepareStatement(sql);
			pstmt.setLong(1, post_num);

			rs = pstmt.executeQuery();

			if (rs.next()) {
				job = new JobVO();

				job.setPost_title(rs.getString("post_title"));
				job.setPost_salary(rs.getLong("post_salary"));
				job.setJob_name(rs.getString("job_name"));
				job.setJob_details_name(rs.getString("job_details_name"));
				job.setRegion_name(rs.getString("region_name"));
				job.setRegion_details_name(rs.getString("region_details_name"));
				job.setPost_content(rs.getString("post_content"));
				job.setStart_date(rs.getDate("start_date"));
				job.setEnd_date(rs.getDate("end_date"));
				job.setWork_start_time(rs.getInt("work_start_time"));
				job.setWork_end_time(rs.getInt("work_end_time"));
				job.setBenefit(rs.getString("benefit"));
				job.setEmp_count(rs.getInt("emp_count"));
				job.setCeo_name(rs.getString("ceo_name"));
				job.setRep_name(rs.getString("rep_name"));
				job.setCompany_zipcode(rs.getString("company_zipcode"));
				job.setCompany_addr1(rs.getString("company_addr1"));
				job.setCompany_desc(rs.getString("company_desc"));
				job.setCompany_name(rs.getString("company_name"));

				// 중요: 알림 받을 기업 번호
				job.setCompany_num(rs.getLong("post_company_num"));

				job.setPost_num(rs.getLong("post_num"));
				job.setContract(rs.getString("contract"));
				job.setFounded_Date(rs.getDate("founded_date"));
				job.setPost_status(rs.getString("post_status"));
			}

		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return job;
	}
	//공고 검색조회




	// 림
	// 관리자 - 공고 수 조회
	public int getAdminJobCount(String keyfield, String keyword, String post_status) throws Exception {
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
			if(post_status != null && !"".equals(post_status) && !"전체".equals(post_status)) {
				if("게시중".equals(post_status)) {
					sub_sql += " AND NVL(jp.is_delete, 'N') = 'N' ";
					sub_sql += " AND jp.post_status = 'APPROVED' ";

				}else if("마감".equals(post_status)) {
					sub_sql += " AND NVL(jp.is_delete, 'N') = 'N' ";
					sub_sql += " AND jp.post_status = 'CLOSE' ";

				}else if("신고됨".equals(post_status)) {
					sub_sql += " AND NVL(jp.is_delete, 'N') = 'N' ";
					sub_sql += """
						AND EXISTS (
							SELECT 1
							FROM job_post_report r
							WHERE r.post_num = jp.post_num
							AND r.report_status = '대기'
						)
						""";

				}else if("삭제".equals(post_status)) {
					sub_sql += " AND jp.is_delete = 'Y' ";
				}
			}

			// 검색
			if(keyword != null && !"".equals(keyword.trim())) {
				if("post_title".equals(keyfield)) {
					sub_sql += " AND jp.post_title LIKE '%' || ? || '%' ";
				}else if("company_name".equals(keyfield)) {
					sub_sql += " AND cp.company_name LIKE '%' || ? || '%' ";
				}else if("job_name".equals(keyfield)) {
					sub_sql += " AND (jc.job_name LIKE '%' || ? || '%' OR jc.job_details_name LIKE '%' || ? || '%') ";
				}else if("region_name".equals(keyfield)) {
					sub_sql += " AND (rc.region_name LIKE '%' || ? || '%' OR rc.region_details_name LIKE '%' || ? || '%') ";
				}else if("post_num".equals(keyfield)) {
					sub_sql += " AND jp.post_num = ? ";
				}else if("company_num".equals(keyfield)) {
					sub_sql += " AND jp.company_num = ? ";
				}else if("contract".equals(keyfield)) {
					sub_sql += " AND jp.contract LIKE '%' || ? || '%' ";
				}
			}

			sql = """
					SELECT COUNT(*)
					FROM job_post jp
					JOIN company_profile cp
					ON jp.company_num = cp.company_num
					JOIN job_category jc
					ON jp.job_num = jc.job_num
					JOIN region_category rc
					ON jp.region_num = rc.region_num
					WHERE 1=1
					""" + sub_sql;

			pstmt = conn.prepareStatement(sql);

			if(keyword != null && !"".equals(keyword.trim())) {
				if("job_name".equals(keyfield) || "region_name".equals(keyfield)) {
					pstmt.setString(++cnt, keyword.trim());
					pstmt.setString(++cnt, keyword.trim());
				}else if("post_num".equals(keyfield) || "company_num".equals(keyfield)) {
					pstmt.setLong(++cnt, Long.parseLong(keyword.trim()));
				}else {
					pstmt.setString(++cnt, keyword.trim());
				}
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


	// 관리자 - 공고 목록 조회
	public List<JobVO> getAdminJobList(int start, int end,
			String keyfield, String keyword, String post_status) throws Exception {

		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		List<JobVO> list = new ArrayList<JobVO>();
		String sql = null;
		String sub_sql = "";
		int cnt = 0;

		try {
			conn = DBUtil.getConnection();

			// 상태 필터
			if(post_status != null && !"".equals(post_status) && !"전체".equals(post_status)) {
				if("게시중".equals(post_status)) {
					sub_sql += " AND NVL(jp.is_delete, 'N') = 'N' ";
					sub_sql += " AND jp.post_status = 'APPROVED' ";

				}else if("마감".equals(post_status)) {
					sub_sql += " AND NVL(jp.is_delete, 'N') = 'N' ";
					sub_sql += " AND jp.post_status = 'CLOSE' ";

				}else if("신고됨".equals(post_status)) {
					sub_sql += " AND NVL(jp.is_delete, 'N') = 'N' ";
					sub_sql += """
						AND EXISTS (
							SELECT 1
							FROM job_post_report r
							WHERE r.post_num = jp.post_num
							AND r.report_status = '대기'
						)
						""";

				}else if("삭제".equals(post_status)) {
					sub_sql += " AND jp.is_delete = 'Y' ";
				}
			}

			// 검색
			if(keyword != null && !"".equals(keyword.trim())) {
				if("post_title".equals(keyfield)) {
					sub_sql += " AND jp.post_title LIKE '%' || ? || '%' ";
				}else if("company_name".equals(keyfield)) {
					sub_sql += " AND cp.company_name LIKE '%' || ? || '%' ";
				}else if("job_name".equals(keyfield)) {
					sub_sql += " AND (jc.job_name LIKE '%' || ? || '%' OR jc.job_details_name LIKE '%' || ? || '%') ";
				}else if("region_name".equals(keyfield)) {
					sub_sql += " AND (rc.region_name LIKE '%' || ? || '%' OR rc.region_details_name LIKE '%' || ? || '%') ";
				}else if("post_num".equals(keyfield)) {
					sub_sql += " AND jp.post_num = ? ";
				}else if("company_num".equals(keyfield)) {
					sub_sql += " AND jp.company_num = ? ";
				}else if("contract".equals(keyfield)) {
					sub_sql += " AND jp.contract LIKE '%' || ? || '%' ";
				}
			}

			sql = """
					SELECT jp.*,
					       cp.company_name,
					       jc.job_name,
					       jc.job_details_name,
					       rc.region_name,
					       rc.region_details_name,
					       NVL(app.apply_count, 0) AS apply_count,
					       NVL(rep.report_count, 0) AS report_count
					FROM job_post jp
					JOIN company_profile cp
					ON jp.company_num = cp.company_num
					JOIN job_category jc
					ON jp.job_num = jc.job_num
					JOIN region_category rc
					ON jp.region_num = rc.region_num
					LEFT OUTER JOIN (
					    SELECT post_num, COUNT(*) AS apply_count
					    FROM job_application
					    GROUP BY post_num
					) app
					ON jp.post_num = app.post_num
					LEFT OUTER JOIN (
					    SELECT post_num, COUNT(*) AS report_count
					    FROM job_post_report
					    GROUP BY post_num
					) rep
					ON jp.post_num = rep.post_num
					WHERE 1=1
					""" + sub_sql + """
					ORDER BY jp.post_num DESC
					OFFSET ? ROWS FETCH NEXT ? ROWS ONLY
					""";

			pstmt = conn.prepareStatement(sql);

			if(keyword != null && !"".equals(keyword.trim())) {
				if("job_name".equals(keyfield) || "region_name".equals(keyfield)) {
					pstmt.setString(++cnt, keyword.trim());
					pstmt.setString(++cnt, keyword.trim());
				}else if("post_num".equals(keyfield) || "company_num".equals(keyfield)) {
					pstmt.setLong(++cnt, Long.parseLong(keyword.trim()));
				}else {
					pstmt.setString(++cnt, keyword.trim());
				}
			}

			pstmt.setInt(++cnt, start - 1);
			pstmt.setInt(++cnt, end - start + 1);

			rs = pstmt.executeQuery();

			while(rs.next()) {
				JobVO job = new JobVO();

				job.setPost_num(rs.getLong("post_num"));
				job.setCompany_num(rs.getLong("company_num"));
				job.setPost_title(rs.getString("post_title"));
				job.setJob_num(rs.getInt("job_num"));
				job.setRegion_num(rs.getInt("region_num"));
				job.setPost_salary(rs.getLong("post_salary"));
				job.setWork_start_time(rs.getInt("work_start_time"));
				job.setWork_end_time(rs.getInt("work_end_time"));
				job.setBenefit(rs.getString("benefit"));
				job.setStart_date(rs.getDate("start_date"));
				job.setEnd_date(rs.getDate("end_date"));
				job.setContract(rs.getString("contract"));
				job.setPost_content(rs.getString("post_content"));
				job.setPost_status(rs.getString("post_status"));
				job.setDelete_reason(rs.getString("delete_reason"));
				job.setIs_delete(rs.getString("is_delete"));
				job.setPost_updated_at(rs.getDate("post_updated_at"));

				job.setCompany_name(rs.getString("company_name"));
				job.setJob_name(rs.getString("job_name"));
				job.setJob_details_name(rs.getString("job_details_name"));
				job.setRegion_name(rs.getString("region_name"));
				job.setRegion_details_name(rs.getString("region_details_name"));

				job.setApply_count(rs.getInt("apply_count"));
				job.setReport_count(rs.getInt("report_count"));

				list.add(job);
			}

		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return list;
	}
	// 관리자 - 공고 승인
	public void approveJobPost(long post_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		String sql = null;

		try {
			conn = DBUtil.getConnection();

			sql = """
					UPDATE job_post
					SET post_status = 'APPROVED',
					    post_updated_at = SYSDATE
					WHERE post_num = ?
					""";

			pstmt = conn.prepareStatement(sql);
			pstmt.setLong(1, post_num);
			pstmt.executeUpdate();

		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}

	// 관리자 - 공고 반려
	public void rejectJobPost(long post_num, String reject_reason) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		String sql = null;
		int cnt = 0;

		try {
			conn = DBUtil.getConnection();

			sql = """
					UPDATE job_post
					SET post_status = 'REJECTED',
					    delete_reason = ?,
					    post_updated_at = SYSDATE
					WHERE post_num = ?
					""";

			pstmt = conn.prepareStatement(sql);
			pstmt.setString(++cnt, reject_reason);
			pstmt.setLong(++cnt, post_num);
			pstmt.executeUpdate();

		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}

	// 관리자 - 공고 삭제 처리
	public void deleteJobPostByAdmin(long post_num, String delete_reason) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		String sql = null;
		int cnt = 0;

		try {
			conn = DBUtil.getConnection();

			sql = """
					UPDATE job_post
					SET is_delete = 'Y',
					    delete_reason = ?,
					    post_updated_at = SYSDATE
					WHERE post_num = ?
					""";

			pstmt = conn.prepareStatement(sql);
			pstmt.setString(++cnt, delete_reason);
			pstmt.setLong(++cnt, post_num);
			pstmt.executeUpdate();

		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}
	// 관리자 - 특정 공고 지원자 목록 조회
	public List<java.util.Map<String, Object>> getAdminApplicantList(long post_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		List<java.util.Map<String, Object>> list = new ArrayList<java.util.Map<String, Object>>();
		String sql = null;

		try {
			conn = DBUtil.getConnection();

			sql = """
					SELECT
						a.apply_num,
						a.post_num,
						a.user_num,
						a.apply_status,
						a.apply_date,
						a.resume_num,
						a.is_read,
						a.apply_memo,
						u.user_name,
						u.user_email,
						u.user_phone,
						p.post_title,
						cp.company_name
					FROM job_application a
					JOIN user_detail u
					ON a.user_num = u.user_num
					JOIN job_post p
					ON a.post_num = p.post_num
					JOIN company_profile cp
					ON p.company_num = cp.company_num
					WHERE a.post_num = ?
					ORDER BY a.apply_num DESC
					""";

			pstmt = conn.prepareStatement(sql);
			pstmt.setLong(1, post_num);

			rs = pstmt.executeQuery();

			while(rs.next()) {
				java.util.Map<String, Object> map = new java.util.HashMap<String, Object>();

				map.put("apply_num", rs.getLong("apply_num"));
				map.put("post_num", rs.getLong("post_num"));
				map.put("user_num", rs.getLong("user_num"));
				map.put("apply_status", rs.getString("apply_status"));
				map.put("apply_date", rs.getDate("apply_date"));
				map.put("resume_num", rs.getLong("resume_num"));
				map.put("is_read", rs.getString("is_read"));
				map.put("apply_memo", rs.getString("apply_memo"));

				map.put("user_name", rs.getString("user_name"));
				map.put("user_email", rs.getString("user_email"));
				map.put("user_phone", rs.getString("user_phone"));

				map.put("post_title", rs.getString("post_title"));
				map.put("company_name", rs.getString("company_name"));

				list.add(map);
			}

		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return list;
	}
	// 관리자 대시보드 - 오늘 등록된 공고 수
	public int getTodayJobPostCount() throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		int count = 0;

		try {
			conn = DBUtil.getConnection();

			String sql = """
					SELECT COUNT(*)
					FROM job_post
					WHERE TRUNC(post_updated_at) = TRUNC(SYSDATE)
					AND NVL(is_delete, 'N') = 'N'
					""";

			pstmt = conn.prepareStatement(sql);
			rs = pstmt.executeQuery();

			if(rs.next()) {
				count = rs.getInt(1);
			}

		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return count;
	}

	public int getTotalJobPostCount() throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		int count = 0;

		try {
			conn = DBUtil.getConnection();

			String sql = """
					SELECT COUNT(*)
					FROM job_post
					WHERE NVL(is_delete, 'N') = 'N'
					""";

			pstmt = conn.prepareStatement(sql);
			rs = pstmt.executeQuery();

			if(rs.next()) {
				count = rs.getInt(1);
			}

		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return count;
	}

	// 관리자 대시보드 - 승인 대기 공고 수
	public int getPendingJobPostCount() throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		int count = 0;

		try {
			conn = DBUtil.getConnection();

			String sql = """
					SELECT COUNT(*)
					FROM job_post
					WHERE post_status = 'PENDING'
					AND NVL(is_delete, 'N') = 'N'
					""";

			pstmt = conn.prepareStatement(sql);
			rs = pstmt.executeQuery();

			if(rs.next()) {
				count = rs.getInt(1);
			}

		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return count;
	}
	// 관리자 - 삭제 공고 복구
	public void restoreJobPostByAdmin(long post_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		String sql = null;

		try {
			conn = DBUtil.getConnection();

			sql = """
					UPDATE job_post
					SET is_delete = 'N',
					    post_status = 'APPROVED',
					    delete_reason = NULL,
					    post_updated_at = SYSDATE
					WHERE post_num = ?
					""";

			pstmt = conn.prepareStatement(sql);
			pstmt.setLong(1, post_num);
			pstmt.executeUpdate();

		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}
	// 관리자 대시보드 - 삭제된 공고 수
	public int getDeletedJobPostCount() throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		int count = 0;

		try {
			conn = DBUtil.getConnection();

			String sql = """
					SELECT COUNT(*)
					FROM job_post
					WHERE is_delete = 'Y'
					""";

			pstmt = conn.prepareStatement(sql);
			rs = pstmt.executeQuery();

			if(rs.next()) {
				count = rs.getInt(1);
			}

		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return count;
	}

	// 구직자 - 공고 신고 등록
	public void insertJobReport(JobReportVO report) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		String sql = null;
		int cnt = 0;

		try {
			conn = DBUtil.getConnection();

			sql = """
					INSERT INTO job_post_report (
						report_num,
						post_num,
						user_num,
						report_reason,
						report_content
					) VALUES (
						job_post_report_seq.nextval,
						?, ?, ?, ?
					)
					""";

			pstmt = conn.prepareStatement(sql);
			pstmt.setLong(++cnt, report.getPost_num());
			pstmt.setLong(++cnt, report.getUser_num());
			pstmt.setString(++cnt, report.getReport_reason());
			pstmt.setString(++cnt, report.getReport_content());

			pstmt.executeUpdate();

		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}

	// 구직자 - 같은 공고 신고 여부 확인
	public int getJobReportCountByUser(long post_num, long user_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		int count = 0;

		try {
			conn = DBUtil.getConnection();

			String sql = """
					SELECT COUNT(*)
					FROM job_post_report
					WHERE post_num = ?
					AND user_num = ?
					""";

			pstmt = conn.prepareStatement(sql);
			pstmt.setLong(1, post_num);
			pstmt.setLong(2, user_num);

			rs = pstmt.executeQuery();

			if(rs.next()) {
				count = rs.getInt(1);
			}

		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return count;
	}
	// 관리자 - 특정 공고 신고 내역 조회
	public List<JobReportVO> getAdminJobReportList(long post_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		List<JobReportVO> list = new ArrayList<JobReportVO>();
		String sql = null;

		try {
			conn = DBUtil.getConnection();

			sql = """
				SELECT
					r.report_num,
					r.post_num,
					r.user_num,
					r.report_reason,
					r.report_content,
					r.report_status,
					r.report_date,
					r.process_date,
					j.post_title,
					c.company_name,
					u.user_name,
					u.user_email
				FROM job_post_report r
				JOIN job_post j
				ON r.post_num = j.post_num
				JOIN company_profile c
				ON j.company_num = c.company_num
				JOIN user_detail u
				ON r.user_num = u.user_num
				WHERE r.post_num = ?
				ORDER BY r.report_num DESC
				""";

			pstmt = conn.prepareStatement(sql);
			pstmt.setLong(1, post_num);

			rs = pstmt.executeQuery();

			while(rs.next()) {
				JobReportVO report = new JobReportVO();

				report.setReport_num(rs.getLong("report_num"));
				report.setPost_num(rs.getLong("post_num"));
				report.setUser_num(rs.getLong("user_num"));
				report.setReport_reason(rs.getString("report_reason"));
				report.setReport_content(rs.getString("report_content"));
				report.setReport_status(rs.getString("report_status"));
				report.setReport_date(rs.getDate("report_date"));
				report.setProcess_date(rs.getDate("process_date"));

				report.setPost_title(rs.getString("post_title"));
				report.setCompany_name(rs.getString("company_name"));
				report.setUser_name(rs.getString("user_name"));
				report.setUser_email(rs.getString("user_email"));

				list.add(report);
			}

		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return list;
	}
	// 관리자 - 신고 상태 변경
	public void updateJobReportStatus(long report_num, String report_status) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		String sql = null;
		int cnt = 0;

		try {
			conn = DBUtil.getConnection();

			sql = """
				UPDATE job_post_report
				SET report_status = ?,
				    process_date = SYSDATE
				WHERE report_num = ?
				""";

			pstmt = conn.prepareStatement(sql);
			pstmt.setString(++cnt, report_status);
			pstmt.setLong(++cnt, report_num);

			pstmt.executeUpdate();

		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}
	// 관리자 대시보드 - 처리 대기 신고 수
	public int getPendingJobReportCount() throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		int count = 0;

		try {
			conn = DBUtil.getConnection();

			String sql = """
				SELECT COUNT(*)
				FROM job_post_report
				WHERE report_status = '대기'
				""";

			pstmt = conn.prepareStatement(sql);
			rs = pstmt.executeQuery();

			if(rs.next()) {
				count = rs.getInt(1);
			}

		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return count;
	}
	
	public int getCompanyJobCount(long company_num) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        int count = 0;
 
        try {
            conn = DBUtil.getConnection();
 
            String sql = """
                SELECT COUNT(*)
                FROM job_post
                WHERE company_num = ?
                AND NVL(is_delete, 'N') = 'N'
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
 
    // 기업 - 내 공고 목록 조회 (페이징)
    public List<JobVO> getCompanyJobList(long company_num, int start, int end) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<JobVO> list = new ArrayList<JobVO>();
        int cnt = 0;
 
        try {
            conn = DBUtil.getConnection();
 
            String sql = """
                SELECT jp.*,
                       jc.job_name,
                       jc.job_details_name,
                       rc.region_name,
                       rc.region_details_name,
                       NVL(app.apply_count, 0) AS apply_count
                FROM job_post jp
                JOIN job_category jc
                ON jp.job_num = jc.job_num
                JOIN region_category rc
                ON jp.region_num = rc.region_num
                LEFT OUTER JOIN (
                    SELECT post_num, COUNT(*) AS apply_count
                    FROM job_application
                    GROUP BY post_num
                ) app
                ON jp.post_num = app.post_num
                WHERE jp.company_num = ?
                AND NVL(jp.is_delete, 'N') = 'N'
                ORDER BY jp.post_num DESC
                OFFSET ? ROWS FETCH NEXT ? ROWS ONLY
                """;
 
            pstmt = conn.prepareStatement(sql);
            pstmt.setLong(++cnt, company_num);
            pstmt.setInt(++cnt, start - 1);
            pstmt.setInt(++cnt, end - start + 1);
 
            rs = pstmt.executeQuery();
 
            while (rs.next()) {
                JobVO job = new JobVO();
                job.setPost_num(rs.getLong("post_num"));
                job.setCompany_num(rs.getLong("company_num"));
                job.setPost_title(rs.getString("post_title"));
                job.setJob_num(rs.getInt("job_num"));
                job.setRegion_num(rs.getInt("region_num"));
                job.setPost_salary(rs.getLong("post_salary"));
                job.setStart_date(rs.getDate("start_date"));
                job.setEnd_date(rs.getDate("end_date"));
                job.setContract(rs.getString("contract"));
                job.setPost_status(rs.getString("post_status"));
                job.setIs_delete(rs.getString("is_delete"));
                job.setPost_updated_at(rs.getDate("post_updated_at"));
                job.setJob_name(rs.getString("job_name"));
                job.setJob_details_name(rs.getString("job_details_name"));
                job.setRegion_name(rs.getString("region_name"));
                job.setRegion_details_name(rs.getString("region_details_name"));
                job.setApply_count(rs.getInt("apply_count"));
                list.add(job);
            }
 
        } finally {
            DBUtil.executeClose(rs, pstmt, conn);
        }
 
        return list;
    }
 
    // 기업 - 공고 논리 삭제
    public void deleteCompanyJob(long post_num, long company_num) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        int cnt = 0;
 
        try {
            conn = DBUtil.getConnection();
 
            String sql = """
                UPDATE job_post
                SET is_delete = 'Y',
            		post_status = 'DELETED',
                    post_updated_at = SYSDATE
                WHERE post_num = ?
                AND company_num = ?
                """;
 
            pstmt = conn.prepareStatement(sql);
            pstmt.setLong(++cnt, post_num);
            pstmt.setLong(++cnt, company_num);
            pstmt.executeUpdate();
 
        } finally {
            DBUtil.executeClose(null, pstmt, conn);
        }
    }
    
    // 기업 - 내 공고 단건 조회 (수정 폼용, company_num으로 본인 공고 검증)
    public JobVO getCompanyJobDetail(long post_num, long company_num) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        JobVO job = null;
        int cnt = 0;
 
        try {
            conn = DBUtil.getConnection();
 
            String sql = """
                SELECT jp.*,
                       jc.job_name, jc.job_details_name, jc.job_sort,
                       rc.region_name, rc.region_details_name, rc.region_sort
                FROM job_post jp
                JOIN job_category jc ON jp.job_num = jc.job_num
                JOIN region_category rc ON jp.region_num = rc.region_num
                WHERE jp.post_num = ?
                AND jp.company_num = ?
                AND NVL(jp.is_delete, 'N') = 'N'
                """;
 
            pstmt = conn.prepareStatement(sql);
            pstmt.setLong(++cnt, post_num);
            pstmt.setLong(++cnt, company_num);
 
            rs = pstmt.executeQuery();
 
            if (rs.next()) {
                job = new JobVO();
                job.setPost_num(rs.getLong("post_num"));
                job.setCompany_num(rs.getLong("company_num"));
                job.setPost_title(rs.getString("post_title"));
                job.setJob_num(rs.getInt("job_num"));
                job.setJob_sort(rs.getInt("job_sort"));
                job.setRegion_num(rs.getInt("region_num"));
                job.setRegion_sort(rs.getInt("region_sort"));
                job.setPost_salary(rs.getLong("post_salary"));
                job.setWork_start_time(rs.getInt("work_start_time"));
                job.setWork_end_time(rs.getInt("work_end_time"));
                job.setBenefit(rs.getString("benefit"));
                job.setStart_date(rs.getDate("start_date"));
                job.setEnd_date(rs.getDate("end_date"));
                job.setContract(rs.getString("contract"));
                job.setPost_content(rs.getString("post_content"));
                job.setPost_status(rs.getString("post_status"));
                job.setJob_name(rs.getString("job_name"));
                job.setJob_details_name(rs.getString("job_details_name"));
                job.setRegion_name(rs.getString("region_name"));
                job.setRegion_details_name(rs.getString("region_details_name"));
            }
 
        } finally {
            DBUtil.executeClose(rs, pstmt, conn);
        }
 
        return job;
    }
 
    // 기업 - 공고 수정
    public void updateCompanyJob(JobVO job) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        int cnt = 0;
 
        try {
            conn = DBUtil.getConnection();
 
            String sql = """
                UPDATE job_post
                SET post_title      = ?,
                    job_num         = ?,
                    region_num      = ?,
                    contract        = ?,
                    post_salary     = ?,
                    work_start_time = ?,
                    work_end_time   = ?,
                    benefit         = ?,
                    start_date      = ?,
                    end_date        = ?,
                    post_content    = ?,
                    post_updated_at = SYSDATE
                WHERE post_num   = ?
                AND   company_num = ?
                AND NVL(is_delete, 'N') = 'N'
                """;
 
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(++cnt, job.getPost_title());
            pstmt.setInt(++cnt, job.getJob_num());
            pstmt.setInt(++cnt, job.getRegion_num());
            pstmt.setString(++cnt, job.getContract());
            pstmt.setLong(++cnt, job.getPost_salary());
            pstmt.setInt(++cnt, job.getWork_start_time());
            pstmt.setInt(++cnt, job.getWork_end_time());
            pstmt.setString(++cnt, job.getBenefit());
            pstmt.setDate(++cnt, job.getStart_date());
            pstmt.setDate(++cnt, job.getEnd_date());
            pstmt.setString(++cnt, job.getPost_content());
            pstmt.setLong(++cnt, job.getPost_num());
            pstmt.setLong(++cnt, job.getCompany_num());
 
            pstmt.executeUpdate();
 
        } finally {
            DBUtil.executeClose(null, pstmt, conn);
        }
    }
    
    // 반환값: "OK" | "OUT_OF_PERIOD" | "NOT_FOUND"
    public String openCompanyJob(long post_num, long company_num) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        String result = "NOT_FOUND";
        int cnt = 0;
 
        try {
            conn = DBUtil.getConnection();
 
            // 모집 기간 체크 (현재 날짜가 start_date ~ end_date 사이인지)
            String checkSql = """
                SELECT COUNT(*)
                FROM job_post
                WHERE post_num    = ?
                AND   company_num = ?
                AND   NVL(is_delete, 'N') = 'N'
                AND   TRUNC(SYSDATE) BETWEEN start_date AND end_date
                """;
 
            pstmt = conn.prepareStatement(checkSql);
            pstmt.setLong(++cnt, post_num);
            pstmt.setLong(++cnt, company_num);
            rs = pstmt.executeQuery();
 
            if (rs.next() && rs.getInt(1) > 0) {
                // 기간 내 → APPROVED 처리
                DBUtil.executeClose(rs, pstmt, null);
                rs = null; pstmt = null; cnt = 0;
 
                String updateSql = """
                    UPDATE job_post
                    SET post_status     = 'APPROVED',
                        post_updated_at = SYSDATE
                    WHERE post_num    = ?
                    AND   company_num = ?
                    """;
 
                pstmt = conn.prepareStatement(updateSql);
                pstmt.setLong(++cnt, post_num);
                pstmt.setLong(++cnt, company_num);
                pstmt.executeUpdate();
 
                result = "OK";
            } else {
                result = "OUT_OF_PERIOD";
            }
 
        } finally {
            DBUtil.executeClose(rs, pstmt, conn);
        }
 
        return result;
    }
 
    // 기업 - 공고 마감하기 (CLOSE) : 날짜 무관 즉시 마감
    public void closeCompanyJob(long post_num, long company_num) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        int cnt = 0;
 
        try {
            conn = DBUtil.getConnection();
 
            String sql = """
                UPDATE job_post
                SET post_status     = 'CLOSE',
                    post_updated_at = SYSDATE
                WHERE post_num    = ?
                AND   company_num = ?
                AND   NVL(is_delete, 'N') = 'N'
                """;
 
            pstmt = conn.prepareStatement(sql);
            pstmt.setLong(++cnt, post_num);
            pstmt.setLong(++cnt, company_num);
            pstmt.executeUpdate();
 
        } finally {
            DBUtil.executeClose(null, pstmt, conn);
        }
    }
    
 // 신고 번호로 신고 상세 조회
    public JobReportVO getJobReport(long report_num) throws Exception {
    	Connection conn = null;
    	PreparedStatement pstmt = null;
    	ResultSet rs = null;
    	JobReportVO report = null;
    	String sql = null;

    	try {
    		conn = DBUtil.getConnection();

    		sql = """
    			SELECT
    				r.report_num,
    				r.post_num,
    				r.user_num,
    				r.report_reason,
    				r.report_content,
    				r.report_status,
    				r.report_date,
    				r.process_date,
    				j.post_title
    			FROM job_post_report r
    			JOIN job_post j
    			ON r.post_num = j.post_num
    			WHERE r.report_num = ?
    			""";

    		pstmt = conn.prepareStatement(sql);
    		pstmt.setLong(1, report_num);

    		rs = pstmt.executeQuery();

    		if(rs.next()) {
    			report = new JobReportVO();

    			report.setReport_num(rs.getLong("report_num"));
    			report.setPost_num(rs.getLong("post_num"));
    			report.setUser_num(rs.getLong("user_num"));
    			report.setReport_reason(rs.getString("report_reason"));
    			report.setReport_content(rs.getString("report_content"));
    			report.setReport_status(rs.getString("report_status"));
    			report.setReport_date(rs.getDate("report_date"));
    			report.setProcess_date(rs.getDate("process_date"));
    			report.setPost_title(rs.getString("post_title"));
    		}

    	} finally {
    		DBUtil.executeClose(rs, pstmt, conn);
    	}

    	return report;
    }
}
