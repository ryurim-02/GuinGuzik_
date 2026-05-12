CREATE TABLE JOB_CATEGORY(
 job_num NUMBER NOT NULL,
 job_name VARCHAR2(30) NOT NULL,
 job_details_name VARCHAR2(50),
 job_sort NUMBER NOT NULL,
 CONSTRAINT job_category_pk primary key (job_num)
);
create sequence job_category_seq;

CREATE TABLE REGION_CATEGORY(
 region_num NUMBER NOT NULL,
 region_name VARCHAR2(30) NOT NULL,
 region_details_name VARCHAR2(50) NULL,
 region_sort NUMBER NOT NULL,
 CONSTRAINT region_category_pk primary key (region_num)
);
create sequence region_category_seq;

CREATE TABLE user_account(
 user_num number not null,
 user_id varchar2(20) not null,
 user_auth number default 2 not null,
 constraint user_pk primary key (user_num)
);
create sequence user_seq;

CREATE TABLE user_detail(
 user_num number not null,
 user_id varchar2(20) UNIQUE not null,
 user_passwd varchar2(400) not null,
 user_name varchar2(20) not null,
 user_email varchar2(30) UNIQUE not null,
 user_birth_dt varchar2(8) not null,
 user_phone varchar2(11) UNIQUE not null,
 user_addr1 varchar2(200) not null,
 user_addr2 varchar2(200) not null,
 user_gender_cd char(1) not null,
 user_created_at date default sysdate not null,
 user_last_login_at date,
 job_num number,
 region_num number,
 user_update_at date,
 constraint user_detail_pk primary key(user_num),
 constraint user_detail_fk1 foreign key (user_num) references user_account (user_num),
 constraint user_detail_fk2 foreign key (job_num) references job_category (job_num),
 constraint user_detail_fk3 foreign key (region_num) references region_category (region_num)
);


CREATE TABLE user_resume(
 resume_num number not null,
 user_num number not null,
 resume_title varchar2(400),
 resume_introduce clob,
 resume_skill clob,
 resume_created_at date default sysdate not null,
 resume_modify_dt date,
 is_opened char(1),
 is_deleted char(1),
 constraint resume_pk primary key (resume_num),
 constraint resume_fk foreign key (user_num) references user_account(user_num)
);
create sequence resume_seq;

CREATE TABLE chat_room(
 room_num number not null,
 user_num number not null,
 company_num number not null,
 create_date date default sysdate not null,
 constraint chat_room_pk primary key (room_num),
 constraint chat_room_fk foreign key (user_num) references user_account(user_num),
 constraint chat_room_fk2 foreign key (company_num) references user_account(user_num)
);
create sequence chat_room_seq;

CREATE TABLE chat_message(
 msg_num number not null,
 room_num number not null,
 sender_num number not null,
 msg_content varchar2(2000) not null,
 is_read char(1) default 'N' not null,
 send_date date default sysdate not null,
 constraint chat_message_pk primary key (msg_num),
 constraint chat_message_fk foreign key (room_num) references chat_room(room_num),
 constraint chat_message_fk2 foreign key (sender_num) references user_account (user_num)
);
create sequence chat_message_seq;

CREATE TABLE notice(
 nt_no number not null,
 admin_num number not null,
 nt_title varchar2(200) not null,
 nt_content clob not null,
 nt_created_at date default sysdate not null,
 constraint notice_pk primary key (nt_no),
 constraint notice_fk foreign key (admin_num) references user_account(user_num)
);
create sequence notice_seq;

CREATE TABLE inquiry(
 inq_no number not null,
 user_num number not null,
 inq_title varchar2(200) not null,
 inq_content clob not null,
 inq_status varchar2(10) default 'PENDING' not null,
 ans_content clob,
 ans_admin_num number,
 ans_at date,
 inq_created_at date default sysdate not null,
 constraint inquiry_pk primary key (inq_no),
 constraint inquiry_fk foreign key (user_num) references user_account (user_num),
 constraint inquiry_fk2 foreign key (ans_admin_num) references user_account (user_num)
);
create sequence inquiry_seq;


CREATE TABLE company_profile(
 company_num number not null,
 company_id varchar2(20) UNIQUE not null,
 company_passwd varchar2(400) not null,
 company_name varchar2(100) not null,
 biz_reg_no varchar2(10) not null,
 ceo_name varchar2(50) not null,
 rep_name varchar2(50) not null,
 emp_count number default 0,
 founded_date date,
 net_profit number default 0,
 sales_profit number default 0,
 company_addr1 varchar2(300),
 company_addr2 varchar2(300),
 job_num number,
 region_num number,
 company_desc clob,
 approval_status varchar2(20) default 'PENDING' not null,
 company_status varchar2(20) default 'INACTIVE' not null,
 company_created_at date default sysdate not null,
 company_updated_at date,
 constraint company_profile_pk primary key (company_num),
 constraint company_profile_fk foreign key (company_num) references user_account (user_num),
 constraint company_profile_fk2 foreign key (job_num) references job_category (job_num),
 constraint company_profile_fk3 foreign key (region_num) references region_category (region_num)
);


CREATE TABLE job_post(
 post_num number not null,
 company_num number not null,
 post_title varchar2(200) not null,
 job_num number,
 region_num number,
 post_salary number default 0,
 work_start_time number,
 work_end_time number,
 benefit varchar2(500),
 start_date date,
 end_date date,
 contract varchar2(20),
 post_content clob,
 post_status varchar2(20) default 'APPROVED' not null,
 delete_reason varchar2(500),
 is_delete char(1) default 'N' not null,
 post_created_at date default sysdate not null,
 post_updated_at date,
 constraint job_post_pk primary key (post_num),
 constraint job_post_fk foreign key (company_num) references company_profile(company_num),
 constraint job_post_fk2 foreign key (job_num) references job_category (job_num),
 constraint job_post_fk3 foreign key (region_num) references region_category (region_num)
);
create sequence job_post_seq;


CREATE TABLE reports(
 report_num number not null,
 post_num number not null,
 report_status varchar2(20) not null,
 report_date date default sysdate not null,
 user_num number not null,
 report_type varchar2(20) not null,
 report_detail clob,
 constraint reports_pk primary key (report_num),
 constraint reports_fk foreign key (post_num) references job_post (post_num),
 constraint reports_fk2 foreign key (user_num) references user_account (user_num)
);
create sequence reports_seq;


CREATE TABLE job_application(
 apply_num number not null,
 post_num number not null,
 user_num number not null,
 apply_status varchar2(20) default 'APPLIED' not null,
 apply_date date default sysdate not null,
 resume_num number not null,
 is_read char(1) default 'N' not null,
 apply_memo varchar2(500),
 constraint job_app_pk primary key (apply_num),
 constraint job_app_fk foreign key (post_num) references job_post (post_num),
 constraint job_app_fk2 foreign key (user_num) references user_account (user_num),
 constraint job_app_fk3 foreign key (resume_num) references user_resume (resume_num)
);
create sequence job_app_seq;


CREATE TABLE inbox(
 inbox_num number not null,
 receiver_num number not null,
 sender_num number,
 message_type varchar2(20) not null,
 inbox_content clob not null,
 apply_num number,
 is_read char(1) default 'N' not null,
 created_at date default sysdate not null,
 constraint inbox_pk primary key (inbox_num),
 constraint inbox_fk foreign key (receiver_num) references user_account(user_num),
 constraint inbox_fk2 foreign key (sender_num) references user_account(user_num),
 constraint inbox_fk3 foreign key (apply_num) references job_application (apply_num)
);
create sequence inbox_seq;

CREATE TABLE user_bookmark(
 bm_num number not null,
 user_num number not null,
 post_num number not null,
 bm_date date default sysdate not null,
 constraint user_bookmark_pk primary key (bm_num),
 constraint user_bookmark_fk foreign key (user_num) references user_account (user_num),
 constraint user_bookmark_fk2 foreign key (post_num) references job_post (post_num)
);
create sequence user_bookmark_seq;

CREATE TABLE company_bookmark(
 cbm_num number not null,
 company_num number not null,
 user_num number not null,
 cbm_date date default sysdate not null,
 constraint company_bookmark_pk primary key (cbm_num),
 constraint company_bookmark_fk foreign key (company_num) references company_profile (company_num),
 constraint company_bookmark_fk2 foreign key (user_num) references user_account (user_num)
);
create sequence company_bookmark_seq;

CREATE TABLE experience(
    exp_num number not null,
    user_num number not null,
    job_num number not null,
    exp_company_name varchar2(100),
    exp_start_date date,
    exp_end_date date,
    exp_desc clob,
    constraint exp_pk primary key (exp_num),
    constraint exp_fk1 foreign key (user_num) references user_account (user_num),
    constraint exp_fk2 foreign key (job_num) references job_category (job_num)
);
create sequence exp_seq;

