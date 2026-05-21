package kr.resume.dao;
 
import java.sql.Date;
 
public class CareerVO {
    private long   career_num;   // exp_num
    private long   resume_num;   // 이력서 번호
    private int    job_num;      // JOB_NUM (소분류 직무 번호)
    private String company_name; // 회사명
    private String job_title;    // 직무명 (텍스트)
    private Date   start_date;   // 시작일
    private Date   end_date;     // 종료일
    private String job_desc;     // 업무 내용
    private long user_num;		 // 사용자 번호
 
    public long getUser_num() {
		return user_num;
	}
	public void setUser_num(long user_num) {
		this.user_num = user_num;
	}
	public long getCareer_num()           { return career_num; }
    public void setCareer_num(long v)     { this.career_num = v; }
    public long getResume_num()           { return resume_num; }
    public void setResume_num(long v)     { this.resume_num = v; }
    public int getJob_num()               { return job_num; }
    public void setJob_num(int v)         { this.job_num = v; }
    public String getCompany_name()       { return company_name; }
    public void setCompany_name(String v) { this.company_name = v; }
    public String getJob_title()          { return job_title; }
    public void setJob_title(String v)    { this.job_title = v; }
    public Date getStart_date()           { return start_date; }
    public void setStart_date(Date v)     { this.start_date = v; }
    public Date getEnd_date()             { return end_date; }
    public void setEnd_date(Date v)       { this.end_date = v; }
    public String getJob_desc()           { return job_desc; }
    public void setJob_desc(String v)     { this.job_desc = v; }
}
 