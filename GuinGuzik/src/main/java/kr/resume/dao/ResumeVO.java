package kr.resume.dao;
 
import java.sql.Date;
import java.util.List;
 
public class ResumeVO {
	private long resume_num;
	private long user_num;
	private String resume_title;
	private String resume_education;
	private String resume_introduce;
	private String resume_skill;
	private Date resume_created_at;
	private Date resume_modify_at;
	private long job_num;
	private String is_opened;
	private String is_deleted;
	private List<CareerVO> careerList;
	
	public String getResume_education() {
		return resume_education;
	}
	public void setResume_education(String resume_education) {
		this.resume_education = resume_education;
	}
	public long getResume_num() {
		return resume_num;
	}
	public void setResume_num(long resume_num) {
		this.resume_num = resume_num;
	}
	public long getUser_num() {
		return user_num;
	}
	public void setUser_num(long user_num) {
		this.user_num = user_num;
	}
	public String getResume_title() {
		return resume_title;
	}
	public void setResume_title(String resume_title) {
		this.resume_title = resume_title;
	}
	public String getResume_introduce() {
		return resume_introduce;
	}
	public void setResume_introduce(String resume_introduce) {
		this.resume_introduce = resume_introduce;
	}
	public String getResume_skill() {
		return resume_skill;
	}
	public void setResume_skill(String resume_skill) {
		this.resume_skill = resume_skill;
	}
	public Date getResume_created_at() {
		return resume_created_at;
	}
	public void setResume_created_at(Date resume_created_at) {
		this.resume_created_at = resume_created_at;
	}
	public Date getResume_modify_at() {
		return resume_modify_at;
	}
	public void setResume_modify_at(Date resume_modify_at) {
		this.resume_modify_at = resume_modify_at;
	}
	public long getJob_num() {
		return job_num;
	}
	public void setJob_num(long job_num) {
		this.job_num = job_num;
	}
	
	public String getIs_opened() {
		return is_opened;
	}
	public void setIs_opened(String is_opened) {
		this.is_opened = is_opened;
	}
	public String getIs_deleted() {
		return is_deleted;
	}
	public void setIs_deleted(String is_deleted) {
		this.is_deleted = is_deleted;
	}
	
	public List<CareerVO> getCareerList() {
		return careerList;
	}
	public void setCareerList(List<CareerVO> careerList) {
		this.careerList = careerList;
	}
	@Override
	public String toString() {
		return "ResumeVO [resume_num=" + resume_num + ", user_num=" + user_num + ", resume_title=" + resume_title
				+ ", resume_education=" + resume_education + ", resume_introduce=" + resume_introduce
				+ ", resume_skill=" + resume_skill + ", resume_created_at=" + resume_created_at + ", resume_modify_at="
				+ resume_modify_at + ", job_num=" + job_num + ", is_opened=" + is_opened + ", is_deleted=" + is_deleted
				+ "]";
	}
}