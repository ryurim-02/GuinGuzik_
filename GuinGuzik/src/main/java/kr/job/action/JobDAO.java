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
						rc.region_sort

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
	public JobVO jobdetail (long post_num) throws Exception{
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		String sql = null;
		JobVO job = null;
		
		try {
			conn = DBUtil.getConnection();
			sql = """
					SELECT jp.*, company_name, biz_reg_no, ceo_name,
					rep_name, emp_count, founded_date, net_profit,
					sales_profit, company_zipcode, company_addr1, company_desc,
					jc.job_name, jc.job_details_name, rc.region_name, rc.region_details_name 
					FROM job_post jp
					JOIN company_profile cp
					ON jp.company_num = cp.company_num
					JOIN job_category jc 
					ON jp.job_num = jc.job_num
					JOIN region_category rc
					ON jp.region_num = rc.region_num
					WHERE post_num = ?
					""";
			pstmt = conn.prepareStatement(sql);
			pstmt.setLong(1, post_num);
			
			rs = pstmt.executeQuery();
			
			if(rs.next()) {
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
				job.setPost_num(rs.getLong("post_num"));
				job.setContract(rs.getString("contract"));
				job.setFounded_Date(rs.getDate("founded_date"));
				job.setPost_status(rs.getString("post_status"));
				
			}
		}catch(Exception e) {
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}
		
		
		return job;
	}
	//공고 검색조회
}
