package kr.company.action;

import java.sql.Date;

public class CompanyVO {
	private long user_num;		//유저 고유번호
	private int user_auth;		//유저 권한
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
	private String company_addr1;	//회사주소1
	private String company_addr2;	//회사주소2
	private String company_desc;	//회사설명
	private String approval_status;	//가입 승인 상태
	private String company_status;	//
}
