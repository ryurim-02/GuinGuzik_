package kr.job.action;

import java.sql.Connection;
import java.sql.PreparedStatement;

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
	//공고 조회
	
}
