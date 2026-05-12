package kr.resume.dao;
 
import java.sql.Date;
 
public class CareerVO {
    private long   career_num;    // 경력 번호
    private long   resume_num;    // 이력서 번호
    private String company_name;  // 회사명
    private String job_title;     // 직무
    private Date   start_date;    // 시작일
    private Date   end_date;      // 종료일
    private String job_desc;      // 업무 내용
 
    public long getCareer_num()             { return career_num; }
    public void setCareer_num(long v)       { this.career_num = v; }
    public long getResume_num()             { return resume_num; }
    public void setResume_num(long v)       { this.resume_num = v; }
    public String getCompany_name()         { return company_name; }
    public void setCompany_name(String v)   { this.company_name = v; }
    public String getJob_title()            { return job_title; }
    public void setJob_title(String v)      { this.job_title = v; }
    public Date getStart_date()             { return start_date; }
    public void setStart_date(Date v)       { this.start_date = v; }
    public Date getEnd_date()               { return end_date; }
    public void setEnd_date(Date v)         { this.end_date = v; }
    public String getJob_desc()             { return job_desc; }
    public void setJob_desc(String v)       { this.job_desc = v; }
}
 