package kr.chat.action;

import java.sql.Date;

public class ChatMessageVO {
	private int msg_num;          // 메시지 번호
	private int room_num;         // 채팅방 번호
	private int sender_num;       // 보낸 사람 회원번호
	private String msg_content;   // 메시지 내용
	private String is_read;          // 읽음 여부
	private Date send_date;       // 전송 시간
	private String send_time;
	private int unread_count;     //읽음 여부

	// 화면 출력용
	private String sender_name;
	private int sender_auth;
	
	
	public int getUnread_count() {
		return unread_count;
	}

	public void setUnread_count(int unread_count) {
		this.unread_count = unread_count;
	}
	
	public String getSend_time() {
		return send_time;
	}

	public void setSend_time(String send_time) {
		this.send_time = send_time;
	}

	public int getMsg_num() {
		return msg_num;
	}

	public void setMsg_num(int msg_num) {
		this.msg_num = msg_num;
	}

	public int getRoom_num() {
		return room_num;
	}

	public void setRoom_num(int room_num) {
		this.room_num = room_num;
	}

	public int getSender_num() {
		return sender_num;
	}

	public void setSender_num(int sender_num) {
		this.sender_num = sender_num;
	}

	public String getMsg_content() {
		return msg_content;
	}

	public void setMsg_content(String msg_content) {
		this.msg_content = msg_content;
	}

	public String getIs_read() {
		return is_read;
	}

	public void setIs_read(String is_read) {
		this.is_read = is_read;
	}

	public Date getSend_date() {
		return send_date;
	}

	public void setSend_date(Date send_date) {
		this.send_date = send_date;
	}

	public String getSender_name() {
		return sender_name;
	}

	public void setSender_name(String sender_name) {
		this.sender_name = sender_name;
	}

	public int getSender_auth() {
		return sender_auth;
	}

	public void setSender_auth(int sender_auth) {
		this.sender_auth = sender_auth;
	}
}