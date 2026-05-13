package kr.member.dao;

import java.sql.Date;

public class MemberVO {
   private long user_num;
   private String user_id;
   private int user_auth;
   private String user_passwd;
   private String user_name;
   private String user_email;
   private String user_birth_dt;
   private String user_phone;
   private String user_addr1;
   private String user_addr2;
   private String user_zipcode;
   private char user_gender_cd;
   private Date user_created_at;
   private Date user_last_login_at;
   private int job_num;
   private int region_num;
   private Date user_update_at;
   private int stop_type;
   private Date stop_end_date;
   
   public int getStop_type() {
	return stop_type;
}
   public void setStop_type(int stop_type) {
	this.stop_type = stop_type;
   }
   public Date getStop_end_date() {
	return stop_end_date;
   }
   public void setStop_end_date(Date stop_end_date) {
	this.stop_end_date = stop_end_date;
   }
   public long getUser_num() {
      return user_num;
   }
   public void setUser_num(long user_num) {
      this.user_num = user_num;
   }
   public String getUser_id() {
      return user_id;
   }
   public void setUser_id(String user_id) {
      this.user_id = user_id;
   }
   public int getUser_auth() {
      return user_auth;
   }
   public void setUser_auth(int user_auth) {
      this.user_auth = user_auth;
   }
   public String getUser_passwd() {
      return user_passwd;
   }
   public void setUser_passwd(String user_passwd) {
      this.user_passwd = user_passwd;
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
   public String getUser_birth_dt() {
      return user_birth_dt;
   }
   public void setUser_birth_dt(String user_birth_dt) {
      this.user_birth_dt = user_birth_dt;
   }
   public String getUser_phone() {
      return user_phone;
   }
   public void setUser_phone(String user_phone) {
      this.user_phone = user_phone;
   }
   public String getUser_addr1() {
      return user_addr1;
   }
   public void setUser_addr1(String user_addr1) {
      this.user_addr1 = user_addr1;
   }
   public String getUser_addr2() {
      return user_addr2;
   }
   public void setUser_addr2(String user_addr2) {
      this.user_addr2 = user_addr2;
   }
   public char getUser_gender_cd() {
      return user_gender_cd;
   }
   public void setUser_gender_cd(char user_gender_cd) {
      this.user_gender_cd = user_gender_cd;
   }
   public Date getUser_created_at() {
      return user_created_at;
   }
   public void setUser_created_at(Date user_created_at) {
      this.user_created_at = user_created_at;
   }
   public Date getUser_last_login_at() {
      return user_last_login_at;
   }
   public void setUser_last_login_at(Date user_last_login_at) {
      this.user_last_login_at = user_last_login_at;
   }
   public int getJob_num() {
      return job_num;
   }
   public void setJob_num(int job_num) {
      this.job_num = job_num;
   }
   public int getRegion_num() {
      return region_num;
   }
   public void setRegion_num(int region_num) {
      this.region_num = region_num;
   }
   public Date getUser_update_at() {
      return user_update_at;
   }
   public void setUser_update_at(Date user_update_at) {
      this.user_update_at = user_update_at;
   }
   public String getUser_zipcode() {
	return user_zipcode;
   }
   public void setUser_zipcode(String user_zipcode) {
	this.user_zipcode = user_zipcode;
   }
   
}
