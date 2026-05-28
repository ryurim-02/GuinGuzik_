package kr.job.action;

import java.sql.Date;

public class JobVO {
	private long post_num;	//공고번호
	private long company_num; //회사번호
	private String post_title; //공고 제목
	private int job_num;	//직무번호
	private int region_num;	//지역번호
	private long post_salary;	//급여
	private int	work_start_time;	//근무시작시간
	private int work_end_time;		//근무종료시간
	private String benefit;			//복리후생
	private Date start_date;		//모집시작일
	private Date end_date;			//모집종료일
	private String contract;		//고용형태
	private String post_content;	//공고내용
	private String post_status;		//공고현황
	private String delete_reason;	//삭제 사유
	private String is_delete;		//삭제 여부
	private Date post_updated_at;	//공고 정보 업데이트 날짜

	private String company_name;	//회사이름
	private String job_name;		//직무이름
	private String job_details_name;	//직무상세
	private int emp_count;			//재직인원
	private Date founded_Date;		//설립일
	private String company_zipcode;	//회사 우편번호
	private String company_addr1;	//회사주소1
	private String company_addr2;	//회사주소2
	private String company_desc;	//회사설명
	private String ceo_name;		//대표자 이름
	private String rep_name;		//담당자 이름
	private long net_profit;		//순이익
	private long sales_profit;		//매출이익
	private String biz_reg_no;		//사업자 번호

	private String region_name;		//지역이름
	private String region_details_name;	//지역상세
	private int job_sort;			//직업분류번호
	private int region_sort;		//지역분류번호

	private int applied_count;		//지원 여부
	private int apply_count; // 지원자 수
	private int report_count; // 신고 수
	private long days_left;
	// getter/setter 추가
	public long getDays_left() { return days_left; }
	public void setDays_left(long days_left) { this.days_left = days_left; }
	public int getReport_count() {
		return report_count;
	} 

	public void setReport_count(int report_count) {
		this.report_count = report_count;
	}

	public int getApply_count() {
		return apply_count;
	}

	public void setApply_count(int apply_count) {
		this.apply_count = apply_count;
	}


	public int getJob_sort() {
		return job_sort;
	}
	public void setJob_sort(int job_sort) {
		this.job_sort = job_sort;
	}
	public int getRegion_sort() {
		return region_sort;
	}
	public void setRegion_sort(int region_sort) {
		this.region_sort = region_sort;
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
	public String getBiz_reg_no() {
		return biz_reg_no;
	}
	public void setBiz_reg_no(String biz_reg_no) {
		this.biz_reg_no = biz_reg_no;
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
	public String getCompany_zipcode() {
		return company_zipcode;
	}
	public void setCompany_zipcode(String company_zipcode) {
		this.company_zipcode = company_zipcode;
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
	public String getJob_name() {
		return job_name;
	}
	public void setJob_name(String job_name) {
		this.job_name = job_name;
	}
	public String getJob_details_name() {
		return job_details_name;
	}
	public void setJob_details_name(String job_details_name) {
		this.job_details_name = job_details_name;
	}
	public String getRegion_name() {
		return region_name;
	}
	public void setRegion_name(String region_name) {
		this.region_name = region_name;
	}
	public String getRegion_details_name() {
		return region_details_name;
	}
	public void setRegion_details_name(String region_details_name) {
		this.region_details_name = region_details_name;
	}
	public String getCompany_name() {
		return company_name;
	}
	public void setCompany_name(String company_name) {
		this.company_name = company_name;
	}
	public long getPost_num() {
		return post_num;
	}
	public void setPost_num(long post_num) {
		this.post_num = post_num;
	}
	public long getCompany_num() {
		return company_num;
	}
	public void setCompany_num(long company_num) {
		this.company_num = company_num;
	}
	public String getPost_title() {
		return post_title;
	}
	public void setPost_title(String post_title) {
		this.post_title = post_title;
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
	public long getPost_salary() {
		return post_salary;
	}
	public void setPost_salary(long post_salary) {
		this.post_salary = post_salary;
	}
	public int getWork_start_time() {
		return work_start_time;
	}
	public void setWork_start_time(int work_start_time) {
		this.work_start_time = work_start_time;
	}
	public int getWork_end_time() {
		return work_end_time;
	}
	public void setWork_end_time(int work_end_time) {
		this.work_end_time = work_end_time;
	}
	public String getBenefit() {
		return benefit;
	}
	public void setBenefit(String benefit) {
		this.benefit = benefit;
	}
	public Date getStart_date() {
		return start_date;
	}
	public void setStart_date(Date start_date) {
		this.start_date = start_date;
	}
	public Date getEnd_date() {
		return end_date;
	}
	public void setEnd_date(Date end_date) {
		this.end_date = end_date;
	}
	public String getContract() {
		return contract;
	}
	public void setContract(String contract) {
		this.contract = contract;
	}
	public String getPost_content() {
		return post_content;
	}
	public void setPost_content(String post_content) {
		this.post_content = post_content;
	}
	public String getPost_status() {
		return post_status;
	}
	public void setPost_status(String post_status) {
		this.post_status = post_status;
	}
	public String getDelete_reason() {
		return delete_reason;
	}
	public void setDelete_reason(String delete_reason) {
		this.delete_reason = delete_reason;
	}
	public String getIs_delete() {
		return is_delete;
	}
	public void setIs_delete(String is_delete) {
		this.is_delete = is_delete;
	}
	public Date getPost_updated_at() {
		return post_updated_at;
	}
	public void setPost_updated_at(Date post_updated_at) {
		this.post_updated_at = post_updated_at;
	}


}
