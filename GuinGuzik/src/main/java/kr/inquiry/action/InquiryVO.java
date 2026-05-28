package kr.inquiry.action;

import java.sql.Date;

public class InquiryVO {
	private int inq_no;              // 문의 번호
	private int user_num;            // 작성 회원 번호
	private String inq_title;        // 문의 제목
	private String inq_content;      // 문의 내용
	private String inq_status;       // 처리 상태
	private String ans_content;      // 답변 내용
	private int ans_admin_num;       // 답변 관리자 번호
	private Date ans_at;             // 답변 등록일
	private Date inq_created_at;     // 문의 등록일
	private String user_name;        //작성자 이름

	public String getUser_name() {
		return user_name;
	}

	public void setUser_name(String user_name) {
		this.user_name = user_name;
	}
	public int getInq_no() {
		return inq_no;
	}
	public void setInq_no(int inq_no) {
		this.inq_no = inq_no;
	}
	public int getUser_num() {
		return user_num;
	}
	public void setUser_num(int user_num) {
		this.user_num = user_num;
	}
	public String getInq_title() {
		return inq_title;
	}
	public void setInq_title(String inq_title) {
		this.inq_title = inq_title;
	}
	public String getInq_content() {
		return inq_content;
	}
	public void setInq_content(String inq_content) {
		this.inq_content = inq_content;
	}
	public String getInq_status() {
		return inq_status;
	}
	public void setInq_status(String inq_status) {
		this.inq_status = inq_status;
	}
	public String getAns_content() {
		return ans_content;
	}
	public void setAns_content(String ans_content) {
		this.ans_content = ans_content;
	}
	public int getAns_admin_num() {
		return ans_admin_num;
	}
	public void setAns_admin_num(int ans_admin_num) {
		this.ans_admin_num = ans_admin_num;
	}
	public Date getAns_at() {
		return ans_at;
	}
	public void setAns_at(Date ans_at) {
		this.ans_at = ans_at;
	}
	public Date getInq_created_at() {
		return inq_created_at;
	}
	public void setInq_created_at(Date inq_created_at) {
		this.inq_created_at = inq_created_at;
	}
}
