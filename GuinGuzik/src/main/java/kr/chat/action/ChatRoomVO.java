package kr.chat.action;

import java.sql.Date;

public class ChatRoomVO {
	private int room_num;      // 채팅방 번호
	private int user_num;      // 구직자 회원 번호
	private int company_num;   // 기업 회원 번호
	private int post_num;      // 공고 번호
	private Date create_date;  // 채팅방 생성일
	

	// 채팅방 목록 출력용
	private String user_name;
	private String company_name;
	private String post_title;
	private String last_message;
	private Date last_send_date;
	private String last_send_time;
	private int unread_count;
	
	
	public String getLast_send_time() {
		return last_send_time;
	}

	public void setLast_send_time(String last_send_time) {
		this.last_send_time = last_send_time;
	}
	
	public int getRoom_num() {
		return room_num;
	}

	public void setRoom_num(int room_num) {
		this.room_num = room_num;
	}

	public int getUser_num() {
		return user_num;
	}

	public void setUser_num(int user_num) {
		this.user_num = user_num;
	}

	public int getCompany_num() {
		return company_num;
	}

	public void setCompany_num(int company_num) {
		this.company_num = company_num;
	}

	public int getPost_num() {
		return post_num;
	}

	public void setPost_num(int post_num) {
		this.post_num = post_num;
	}

	public Date getCreate_date() {
		return create_date;
	}

	public void setCreate_date(Date create_date) {
		this.create_date = create_date;
	}

	public String getUser_name() {
		return user_name;
	}

	public void setUser_name(String user_name) {
		this.user_name = user_name;
	}

	public String getCompany_name() {
		return company_name;
	}

	public void setCompany_name(String company_name) {
		this.company_name = company_name;
	}

	public String getPost_title() {
		return post_title;
	}

	public void setPost_title(String post_title) {
		this.post_title = post_title;
	}

	public String getLast_message() {
		return last_message;
	}

	public void setLast_message(String last_message) {
		this.last_message = last_message;
	}

	public Date getLast_send_date() {
		return last_send_date;
	}

	public void setLast_send_date(Date last_send_date) {
		this.last_send_date = last_send_date;
	}

	public int getUnread_count() {
		return unread_count;
	}

	public void setUnread_count(int unread_count) {
		this.unread_count = unread_count;
	}
}
