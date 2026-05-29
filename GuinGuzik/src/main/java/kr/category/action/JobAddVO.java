package kr.category.action;

public class JobAddVO {
    private long   job_add_num;          // 직업 추가 번호 (PK)
    private String job_add_name;         // 직무 대분류 추가 이름 (기타 입력 시)
    private String job_add_details_name; // 직무 소분류 추가 이름 (null 허용)
    private long   user_num;             // 신청자 번호 (FK → USER_ACCOUNT.user_num)

    public long getJob_add_num() { return job_add_num; }
    public void setJob_add_num(long job_add_num) { this.job_add_num = job_add_num; }

    public String getJob_add_name() { return job_add_name; }
    public void setJob_add_name(String job_add_name) { this.job_add_name = job_add_name; }

    public String getJob_add_details_name() { return job_add_details_name; }
    public void setJob_add_details_name(String job_add_details_name) { this.job_add_details_name = job_add_details_name; }

    public long getUser_num() { return user_num; }
    public void setUser_num(long user_num) { this.user_num = user_num; }
}
