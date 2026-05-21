package kr.apply.action;
 
import java.sql.Date;
 
public class ApplyVO {
	private long   apply_num;     // 지원번호
	private long   post_num;      // 공고번호
	private long   user_num;      // 지원자 번호
	private String apply_status;  // APPLIED, REVIEWING, PASSED, FAILED
	private Date   apply_date;    // 지원한 날짜
	private long   resume_num;    // 지원한 이력서 번호
	private String is_read;       // 열람 여부 N/Y
	private String apply_memo;    // 기업 메모 (null 허용)
 
	// ★ 조회용 추가 필드 (JOB_POST, COMPANY_PROFILE JOIN)
	private String post_title;    // 공고명
	private String company_name;  // 기업명
	private String job_title;     // 직무명 (호환용)
 
	public long getApply_num()              { return apply_num; }
	public void setApply_num(long v)        { this.apply_num = v; }
	public long getPost_num()               { return post_num; }
	public void setPost_num(long v)         { this.post_num = v; }
	public long getUser_num()               { return user_num; }
	public void setUser_num(long v)         { this.user_num = v; }
	public String getApply_status()         { return apply_status; }
	public void setApply_status(String v)   { this.apply_status = v; }
	public Date getApply_date()             { return apply_date; }
	public void setApply_date(Date v)       { this.apply_date = v; }
	public long getResume_num()             { return resume_num; }
	public void setResume_num(long v)       { this.resume_num = v; }
	public String getIs_read()              { return is_read; }
	public void setIs_read(String v)        { this.is_read = v; }
	public String getApply_memo()           { return apply_memo; }
	public void setApply_memo(String v)     { this.apply_memo = v; }
 
	// 추가 getter/setter
	public String getPost_title()           { return post_title; }
	public void setPost_title(String v)     { this.post_title = v; }
	public String getCompany_name()         { return company_name; }
	public void setCompany_name(String v)   { this.company_name = v; }
	public String getJob_title()            { return job_title; }
	public void setJob_title(String v)      { this.job_title = v; }
}
 