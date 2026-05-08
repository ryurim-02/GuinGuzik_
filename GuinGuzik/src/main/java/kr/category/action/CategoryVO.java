package kr.category.action;

public class CategoryVO {
	private int job_num;		//직무 고유 번호
	private String job_name;	//직무 이름
	private String job_details_name; //직무 세부 이름
	private int job_sort;		//직무 분류 번호
	
	private int region_num;		//지역 고유 번호
	private String region_name;	//지역 이름
	private String region_details_name;	//지역 세부 이름
	private int region_sort;	//지역 분류 번호
	
	public int getJob_num() {
		return job_num;
	}
	public void setJob_num(int job_num) {
		this.job_num = job_num;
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
	public int getJob_sort() {
		return job_sort;
	}
	public void setJob_sort(int job_sort) {
		this.job_sort = job_sort;
	}
	public int getRegion_num() {
		return region_num;
	}
	public void setRegion_num(int region_num) {
		this.region_num = region_num;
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
	public int getRegion_sort() {
		return region_sort;
	}
	public void setRegion_sort(int region_sort) {
		this.region_sort = region_sort;
	}
}
