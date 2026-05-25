package kr.notification.action;

import java.sql.Date;

public class NotificationVO {
	private int noti_num;
	private int receiver_num;
	private String receiver_type;
	private int sender_num;
	private String noti_type;
	private String noti_title;
	private String noti_content;
	private String target_type;
	private int target_num;
	private String target_url;
	private String importance;
	private String is_read;
	private Date created_at;

	public int getNoti_num() { return noti_num; }
	public void setNoti_num(int noti_num) { this.noti_num = noti_num; }

	public int getReceiver_num() { return receiver_num; }
	public void setReceiver_num(int receiver_num) { this.receiver_num = receiver_num; }

	public String getReceiver_type() { return receiver_type; }
	public void setReceiver_type(String receiver_type) { this.receiver_type = receiver_type; }

	public int getSender_num() { return sender_num; }
	public void setSender_num(int sender_num) { this.sender_num = sender_num; }

	public String getNoti_type() { return noti_type; }
	public void setNoti_type(String noti_type) { this.noti_type = noti_type; }

	public String getNoti_title() { return noti_title; }
	public void setNoti_title(String noti_title) { this.noti_title = noti_title; }

	public String getNoti_content() { return noti_content; }
	public void setNoti_content(String noti_content) { this.noti_content = noti_content; }

	public String getTarget_type() { return target_type; }
	public void setTarget_type(String target_type) { this.target_type = target_type; }

	public int getTarget_num() { return target_num; }
	public void setTarget_num(int target_num) { this.target_num = target_num; }

	public String getTarget_url() { return target_url; }
	public void setTarget_url(String target_url) { this.target_url = target_url; }

	public String getImportance() { return importance; }
	public void setImportance(String importance) { this.importance = importance; }

	public String getIs_read() { return is_read; }
	public void setIs_read(String is_read) { this.is_read = is_read; }

	public Date getCreated_at() { return created_at; }
	public void setCreated_at(Date created_at) { this.created_at = created_at; }
}
