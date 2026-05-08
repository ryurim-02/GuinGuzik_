package kr.board.action;

import java.sql.Date;

public class PostVO {
	private long post_num;			//공고 고유번호
	private long company_num;		//회사 고유번호
	private String post_title;		//공고 제목
	private int job_num;			//직무 번호
	private int region_num;			//지역 번호
	private int post_salary;		//급여
	private int work_start_time;	//근무 시작 시간
	private int work_end_time;		//근무 종료 시간
	private String benefit;			//복리후생
	private Date start_date;		//모집 시작일
	private Date end_date;			//모집 종료일
	private String contract;		//고용형태
	private String post_content;	//상세내용
}
