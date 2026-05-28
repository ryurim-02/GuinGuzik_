package kr.bookmark.action;

import java.sql.Date;

public class UserBookmarkVO {
	private long bm_num;		//북마크 번호
	private long user_num;		//사용자 번호
	private long post_num;		//공고 번호
	private Date bm_date;		//북마크 등록 날짜
	private String post_title;    // 공고 제목
	private String company_name;  // 회사명
	private String post_status;
	private long days_left;

	public String getPost_status() { return post_status; }
	public void setPost_status(String post_status) { this.post_status = post_status; }
	public long getDays_left() { return days_left; }
	public void setDays_left(long days_left) { this.days_left = days_left; }
	
	public String getPost_title() { return post_title; }
	public void setPost_title(String post_title) { this.post_title = post_title; }
	public String getCompany_name() { return company_name; }
	public void setCompany_name(String company_name) { this.company_name = company_name; }
	public long getBm_num() {
		return bm_num;
	} 
	public void setBm_num(long bm_num) {
		this.bm_num = bm_num;
	}
	public long getUser_num() {
		return user_num;
	}
	public void setUser_num(long user_num) {
		this.user_num = user_num;
	}
	public long getPost_num() {
		return post_num;
	}
	public void setPost_num(long post_num) {
		this.post_num = post_num;
	}
	public Date getBm_date() {
		return bm_date;
	}
	public void setBm_date(Date bm_date) {
		this.bm_date = bm_date;
	}
	
}
