package kr.member.dao;

public class UserSearchVO {
	//기업이 구직자 검색에 필요한 VO
    private long   user_num;
    private String user_name;
    private String user_email;
    private String user_phone;
    private String job_details_name;    // 직무명
    private String region_details_name; // 지역명
    private String is_bookmarked;       // Y / N
    
    
	public long getUser_num() {
		return user_num;
	}
	public void setUser_num(long user_num) {
		this.user_num = user_num;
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
	public String getJob_details_name() {
		return job_details_name;
	}
	public void setJob_details_name(String job_details_name) {
		this.job_details_name = job_details_name;
	}
	public String getRegion_details_name() {
		return region_details_name;
	}
	public void setRegion_details_name(String region_details_name) {
		this.region_details_name = region_details_name;
	}
	public String getIs_bookmarked() {
		return is_bookmarked;
	}
	public void setIs_bookmarked(String is_bookmarked) {
		this.is_bookmarked = is_bookmarked;
	}
    
    
}
