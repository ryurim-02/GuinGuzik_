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
		
		try {
			conn = DBUtil.getConnection();
			sql = """
					INSERT INTO job_post (post_num, company_num, post_title, job_num, 
										  region_num, post_salary, work_start_time, work_end_time,
										  benefit,start_date,end_date,contract,post_content)
					VALUES (job_post_seq.nextval,?,?,?,?,?,?,?,?,?,?,?,?)
					""";
		}catch(Exception e) {
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}
	//공고 수정
	//공고 조회
	
}
