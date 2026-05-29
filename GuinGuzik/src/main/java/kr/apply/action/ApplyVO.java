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
	
    private String user_name;      // 지원자 이름   (user_detail.user_name)
    private String user_email;     // 지원자 이메일  (user_detail.user_email)
    private String user_phone;     // 지원자 연락처  (user_detail.user_phone)
    private String resume_title;   // 이력서 제목    (user_resume.resume_title)
    private String is_bookmarked;  // 북마크 여부    N/Y
 
    public String getUser_name()            { return user_name; }
    public void setUser_name(String v)      { this.user_name = v; }
    public String getUser_email()           { return user_email; }
    public void setUser_email(String v)     { this.user_email = v; }
    public String getUser_phone()           { return user_phone; }
    public void setUser_phone(String v)     { this.user_phone = v; }
    public String getResume_title()         { return resume_title; }
    public void setResume_title(String v)   { this.resume_title = v; }
    public String getIs_bookmarked()        { return is_bookmarked; }
    public void setIs_bookmarked(String v)  { this.is_bookmarked = v; }
 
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