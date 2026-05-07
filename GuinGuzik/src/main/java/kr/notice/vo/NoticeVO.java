package kr.notice.vo;

import java.sql.Date;

public class NoticeVO {
	private int nt_no;
	private int admin_num;
	private String nt_title;
	private String nt_content;
	private Date nt_created_at;

	public int getNt_no() {
		return nt_no;
	}

	public void setNt_no(int nt_no) {
		this.nt_no = nt_no;
	}

	public int getAdmin_num() {
		return admin_num;
	}

	public void setAdmin_num(int admin_num) {
		this.admin_num = admin_num;
	}

	public String getNt_title() {
		return nt_title;
	}

	public void setNt_title(String nt_title) {
		this.nt_title = nt_title;
	}

	public String getNt_content() {
		return nt_content;
	}

	public void setNt_content(String nt_content) {
		this.nt_content = nt_content;
	}

	public Date getNt_created_at() {
		return nt_created_at;
	}

	public void setNt_created_at(Date nt_created_at) {
		this.nt_created_at = nt_created_at;
	}
}