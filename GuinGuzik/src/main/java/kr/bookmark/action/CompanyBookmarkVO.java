package kr.bookmark.action;

import java.sql.Date;

public class CompanyBookmarkVO {
	private long cbm_num;	//북마크 번호
	private long company_num;	//기업 번호
	private long user_num;		//구직자 번호
	private Date cbm_date;		//등록일
	
	private String user_name;		//구직자 이름
	private String user_email;		//구직자 이메일
	private String user_phone;		//구직자 연락처
	public long getCbm_num() {
		return cbm_num;
	}
	public void setCbm_num(long cbm_num) {
		this.cbm_num = cbm_num;
	}
	public long getCompany_num() {
		return company_num;
	}
	public void setCompany_num(long company_num) {
		this.company_num = company_num;
	}
	public long getUser_num() {
		return user_num;
	}
	public void setUser_num(long user_num) {
		this.user_num = user_num;
	}
	public Date getCbm_date() {
		return cbm_date;
	}
	public void setCbm_date(Date cbm_date) {
		this.cbm_date = cbm_date;
	}
	public String getUser_name() {
		return user_name;
	}
	public void setUser_name(String user_name) {
		this.user_name = user_name;
	}
	public String getUser_email() {
		return user_email;
	}
	public void setUser_email(String user_email) {
		this.user_email = user_email;
	}
	public String getUser_phone() {
		return user_phone;
	}
	public void setUser_phone(String user_phone) {
		this.user_phone = user_phone;
	}
	
	
}
