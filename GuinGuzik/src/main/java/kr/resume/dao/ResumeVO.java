package kr.resume.dao;
 
import java.sql.Date;
import java.util.List;
 
public class ResumeVO {
    private long   resume_num;    // 이력서 번호
    private long   user_num;      // 회원 번호
    private String resume_title;  // 이력서 제목
    private String desired_job;   // 희망 직무
    private String education;     // 학력
    private String skills;        // 기술/자격증
    private String self_intro;    // 자기소개
    private String is_public;     // 공개여부 (Y/N)
    private Date   created_at;    // 작성일
    private Date   updated_at;    // 수정일
 
    // 경력 목록 (JOIN 없이 별도 조회)
    private List<CareerVO> careerList;
 
    // ── getter / setter ──
    public long getResume_num()              { return resume_num; }
    public void setResume_num(long v)        { this.resume_num = v; }
    public long getUser_num()               { return user_num; }
    public void setUser_num(long v)         { this.user_num = v; }
    public String getResume_title()         { return resume_title; }
    public void setResume_title(String v)   { this.resume_title = v; }
    public String getDesired_job()          { return desired_job; }
    public void setDesired_job(String v)    { this.desired_job = v; }
    public String getEducation()            { return education; }
    public void setEducation(String v)      { this.education = v; }
    public String getSkills()               { return skills; }
    public void setSkills(String v)         { this.skills = v; }
    public String getSelf_intro()           { return self_intro; }
    public void setSelf_intro(String v)     { this.self_intro = v; }
    public String getIs_public()            { return is_public; }
    public void setIs_public(String v)      { this.is_public = v; }
    public Date getCreated_at()             { return created_at; }
    public void setCreated_at(Date v)       { this.created_at = v; }
    public Date getUpdated_at()             { return updated_at; }
    public void setUpdated_at(Date v)       { this.updated_at = v; }
    public List<CareerVO> getCareerList()   { return careerList; }
    public void setCareerList(List<CareerVO> v) { this.careerList = v; }
}