package kr.apply.action;

import java.sql.Date;

public class ApplyVO {
	private long apply_num;		//지원번호
	private long post_num;		//공고번호
	private long user_num;		//지원자 번호
	
	private String apply_status;	//지원 상태 APPLIED, REVIEWING, PASSED, FAILED 로 총 4가지 상태
	private Date apply_date;	//지원한 날짜
	private long resume_num;	//지원한 이력서 번호
	
	private String is_read;		//열람 여부	기본값 : N(안읽음), Y(읽음)
	private String apply_memo;	//기업의 메모 (널 허용)
	
	
	public long getApply_num() {
		return apply_num;
	}
	public void setApply_num(long apply_num) {
		this.apply_num = apply_num;
	}
	public long getPost_num() {
		return post_num;
	}
	public void setPost_num(long post_num) {
		this.post_num = post_num;
	}
	public long getUser_num() {
		return user_num;
	}
	public void setUser_num(long user_num) {
		this.user_num = user_num;
	}
	public String getApply_status() {
		return apply_status;
	}
	public void setApply_status(String apply_status) {
		this.apply_status = apply_status;
	}
	public Date getApply_date() {
		return apply_date;
	}
	public void setApply_date(Date apply_date) {
		this.apply_date = apply_date;
	}
	public long getResume_num() {
		return resume_num;
	}
	public void setResume_num(long resume_num) {
		this.resume_num = resume_num;
	}
	public String getIs_read() {
		return is_read;
	}
	public void setIs_read(String is_read) {
		this.is_read = is_read;
	}
	public String getApply_memo() {
		return apply_memo;
	}
	public void setApply_memo(String apply_memo) {
		this.apply_memo = apply_memo;
	}
	
	
}
