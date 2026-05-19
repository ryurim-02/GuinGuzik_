package kr.company.action;

import java.sql.Date;

import org.mindrot.jbcrypt.BCrypt;

public class CompanyVO {
	private long user_num;		//유저 고유번호
	private int user_auth;		//유저 권한
	private int stop_type;		//정지된 회원 상태
	private Date stop_end_time;	//정지 종료일
	private String company_id;	//기업 아이디
	private String company_passwd; //기업 비밀번호
	private String company_name;	//기업 이름
	private String biz_reg_no;		//사업자 번호
	private String ceo_name;		//대표자 이름
	private String rep_name;		//담당자 이름
	private int emp_count;			//재직인원
	private Date founded_Date;		//설립일
	private long net_profit;		//순이익
	private long sales_profit;		//매출이익
	private String company_zipcode;	//회사 우편번호
	private String company_addr1;	//회사주소1
	private String company_addr2;	//회사주소2
	private int job_num;			//직무 번호
	private int region_num;			//지역 번호
	private String company_desc;	//회사설명
	private String approval_status;	//가입 승인 상태
	private String company_status;	//회사 계정 스테이터스
	private Date company_created_at; //계정 생성 날짜
	private Date company_updated_at; //계정 수정 날짜
	private String approved_once;
	private String request_type;
	
	
	// 기업 정보 수정 요청 임시저장 값
	private String update_company_name;
	private String update_biz_reg_no;
	private String update_ceo_name;
	private String update_rep_name;
	private int update_emp_count;
	private Date update_founded_date;
	private long update_net_profit;
	private long update_sales_profit;
	private String update_company_zipcode;
	private String update_company_addr1;
	private String update_company_addr2;
	private int update_job_num;
	private int update_region_num;
	private String update_company_desc;
	
	public String getRequest_type() {
		return request_type;
	}

	public void setRequest_type(String request_type) {
		this.request_type = request_type;
	}
	
	
	
	public String getApproved_once() {
	    return approved_once;
	}

	public void setApproved_once(String approved_once) {
	    this.approved_once = approved_once;
	}
	
	
	
	
	
	public int getStop_type() {
		return stop_type;
	}



	public void setStop_type(int stop_type) {
		this.stop_type = stop_type;
	}



	public Date getStop_end_time() {
		return stop_end_time;
	}



	public void setStop_end_time(Date stop_end_time) {
		this.stop_end_time = stop_end_time;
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



	public String getCompany_zipcode() {
		return company_zipcode;
	}



	public void setCompany_zipcode(String company_zipcode) {
		this.company_zipcode = company_zipcode;
	}
	public boolean isCheckedPassword(String userPasswd) {
		/*
		 * 사용자의 계정 권한 체크(기업)
		 * 0 : 정지
		 * 1 : 탈퇴
		 * 2 : 일반(구직자)
		 * 3 : 기업
		 * 9 : 관리자
		 * 
		 */
		if(user_auth == 3 && BCrypt.checkpw(userPasswd, company_passwd)) {
			
			return true;
		}
		
		return false;
		
	}
	
	
	
	public long getUser_num() {
		return user_num;
	}
	public void setUser_num(long user_num) {
		this.user_num = user_num;
	}
	public int getUser_auth() {
		return user_auth;
	}
	public void setUser_auth(int user_auth) {
		this.user_auth = user_auth;
	}
	public String getCompany_id() {
		return company_id;
	}
	public void setCompany_id(String company_id) {
		this.company_id = company_id;
	}
	public String getCompany_passwd() {
		return company_passwd;
	}
	public void setCompany_passwd(String company_passwd) {
		this.company_passwd = company_passwd;
	}
	public String getCompany_name() {
		return company_name;
	}
	public void setCompany_name(String company_name) {
		this.company_name = company_name;
	}
	public String getBiz_reg_no() {
		return biz_reg_no;
	}
	public void setBiz_reg_no(String biz_reg_no) {
		this.biz_reg_no = biz_reg_no;
	}
	public String getCeo_name() {
		return ceo_name;
	}
	public void setCeo_name(String ceo_name) {
		this.ceo_name = ceo_name;
	}
	public String getRep_name() {
		return rep_name;
	}
	public void setRep_name(String rep_name) {
		this.rep_name = rep_name;
	}
	public int getEmp_count() {
		return emp_count;
	}
	public void setEmp_count(int emp_count) {
		this.emp_count = emp_count;
	}
	public Date getFounded_Date() {
		return founded_Date;
	}
	public void setFounded_Date(Date founded_Date) {
		this.founded_Date = founded_Date;
	}
	public long getNet_profit() {
		return net_profit;
	}
	public void setNet_profit(long net_profit) {
		this.net_profit = net_profit;
	}
	public long getSales_profit() {
		return sales_profit;
	}
	public void setSales_profit(long sales_profit) {
		this.sales_profit = sales_profit;
	}
	public String getCompany_addr1() {
		return company_addr1;
	}
	public void setCompany_addr1(String company_addr1) {
		this.company_addr1 = company_addr1;
	}
	public String getCompany_addr2() {
		return company_addr2;
	}
	public void setCompany_addr2(String company_addr2) {
		this.company_addr2 = company_addr2;
	}
	public String getCompany_desc() {
		return company_desc;
	}
	public void setCompany_desc(String company_desc) {
		this.company_desc = company_desc;
	}
	public String getApproval_status() {
		return approval_status;
	}
	public void setApproval_status(String approval_status) {
		this.approval_status = approval_status;
	}
	public String getCompany_status() {
		return company_status;
	}
	public void setCompany_status(String company_status) {
		this.company_status = company_status;
	}
	public Date getCompany_created_at() {
		return company_created_at;
	}
	public void setCompany_created_at(Date company_created_at) {
		this.company_created_at = company_created_at;
	}
	public Date getCompany_updated_at() {
		return company_updated_at;
	}
	public void setCompany_updated_at(Date company_updated_at) {
		this.company_updated_at = company_updated_at;
	}
	
	
	
	
	public String getUpdate_company_name() {
		return update_company_name;
	}

	public void setUpdate_company_name(String update_company_name) {
		this.update_company_name = update_company_name;
	}

	public String getUpdate_biz_reg_no() {
		return update_biz_reg_no;
	}

	public void setUpdate_biz_reg_no(String update_biz_reg_no) {
		this.update_biz_reg_no = update_biz_reg_no;
	}

	public String getUpdate_ceo_name() {
		return update_ceo_name;
	}

	public void setUpdate_ceo_name(String update_ceo_name) {
		this.update_ceo_name = update_ceo_name;
	}

	public String getUpdate_rep_name() {
		return update_rep_name;
	}

	public void setUpdate_rep_name(String update_rep_name) {
		this.update_rep_name = update_rep_name;
	}

	public int getUpdate_emp_count() {
		return update_emp_count;
	}

	public void setUpdate_emp_count(int update_emp_count) {
		this.update_emp_count = update_emp_count;
	}

	public Date getUpdate_founded_date() {
		return update_founded_date;
	}

	public void setUpdate_founded_date(Date update_founded_date) {
		this.update_founded_date = update_founded_date;
	}

	public long getUpdate_net_profit() {
		return update_net_profit;
	}

	public void setUpdate_net_profit(long update_net_profit) {
		this.update_net_profit = update_net_profit;
	}

	public long getUpdate_sales_profit() {
		return update_sales_profit;
	}

	public void setUpdate_sales_profit(long update_sales_profit) {
		this.update_sales_profit = update_sales_profit;
	}

	public String getUpdate_company_zipcode() {
		return update_company_zipcode;
	}

	public void setUpdate_company_zipcode(String update_company_zipcode) {
		this.update_company_zipcode = update_company_zipcode;
	}

	public String getUpdate_company_addr1() {
		return update_company_addr1;
	}

	public void setUpdate_company_addr1(String update_company_addr1) {
		this.update_company_addr1 = update_company_addr1;
	}

	public String getUpdate_company_addr2() {
		return update_company_addr2;
	}

	public void setUpdate_company_addr2(String update_company_addr2) {
		this.update_company_addr2 = update_company_addr2;
	}

	public int getUpdate_job_num() {
		return update_job_num;
	}

	public void setUpdate_job_num(int update_job_num) {
		this.update_job_num = update_job_num;
	}

	public int getUpdate_region_num() {
		return update_region_num;
	}

	public void setUpdate_region_num(int update_region_num) {
		this.update_region_num = update_region_num;
	}

	public String getUpdate_company_desc() {
		return update_company_desc;
	}

	public void setUpdate_company_desc(String update_company_desc) {
		this.update_company_desc = update_company_desc;
	}
	
	
	
}
