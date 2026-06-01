package kr.admin.action;

import java.sql.Date;

public class AdminMainVO {
	private long company_num;
	private String name;
	private String type;
	private Date created_at;
	private String approval_status;

	public long getCompany_num() {
		return company_num;
	}

	public void setCompany_num(long company_num) {
		this.company_num = company_num;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getType() {
		return type;
	}

	public void setType(String type) {
		this.type = type;
	}

	public Date getCreated_at() {
		return created_at;
	}

	public void setCreated_at(Date created_at) {
		this.created_at = created_at;
	}

	public String getApproval_status() {
		return approval_status;
	}

	public void setApproval_status(String approval_status) {
		this.approval_status = approval_status;
	}
}