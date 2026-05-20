package kr.resume.dao;

import java.sql.Date;

public class ExperienceVO {
    private long   exp_num;           // EXP_NUM
    private long   user_num;          // USER_NUM
    private long   resume_num;        // 이력서 번호 (어느 이력서 경력인지 연결용)
    private int    job_num;           // JOB_NUM (직무 카테고리)
    private String job_title;         // JOB_TITLE
    private String exp_company_name;  // EXP_COMPANY_NAME
    private Date   exp_start_date;    // EXP_START_DATE
    private Date   exp_end_date;      // EXP_END_DATE
    private String exp_desc;          // EXP_DESC

    public long getExp_num()                    { return exp_num; }
    public void setExp_num(long v)              { this.exp_num = v; }
    public long getUser_num()                   { return user_num; }
    public void setUser_num(long v)             { this.user_num = v; }
    public long getResume_num()                 { return resume_num; }
    public void setResume_num(long v)           { this.resume_num = v; }
    public int getJob_num()                     { return job_num; }
    public void setJob_num(int v)               { this.job_num = v; }
    public String getJob_title()                { return job_title; }
    public void setJob_title(String v)          { this.job_title = v; }
    public String getExp_company_name()         { return exp_company_name; }
    public void setExp_company_name(String v)   { this.exp_company_name = v; }
    public Date getExp_start_date()             { return exp_start_date; }
    public void setExp_start_date(Date v)       { this.exp_start_date = v; }
    public Date getExp_end_date()               { return exp_end_date; }
    public void setExp_end_date(Date v)         { this.exp_end_date = v; }
    public String getExp_desc()                 { return exp_desc; }
    public void setExp_desc(String v)           { this.exp_desc = v; }
}