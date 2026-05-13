<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>공고 상세</title>
</head>

<body>

<h2>공고 상세정보</h2>

<hr>

<h3>공고 정보</h3>

<p>
	<b>공고번호 :</b>
	${job.post_num}
</p>

<p>
	<b>공고 제목 :</b>
	${job.post_title}
</p>

<p>
	<b>회사명 :</b>
	${job.company_name}
</p>

<p>
	<b>직무 :</b>
	${job.job_name}
	${job.job_details_name}
</p>

<p>
	<b>지역 :</b>
	${job.region_name}
	${job.region_details_name}
</p>

<p>
	<b>급여 :</b>
	${job.post_salary}원
</p>

<p>
	<b>고용형태 :</b>
	${job.contract}
</p>

<p>
	<b>근무시간 :</b>
	${job.work_start_time}시 ~
	${job.work_end_time}시
</p>

<p>
	<b>모집기간 :</b>
	${job.start_date}
	~
	${job.end_date}
</p>

<p>
	<b>복리후생 :</b>
	${job.benefit}
</p>

<p>
	<b>공고 내용 :</b>
</p>

<div>
	${job.post_content}
</div>

<hr>

<h3>기업 정보</h3>

<p>
	<b>대표자 :</b>
	${job.ceo_name}
</p>

<p>
	<b>담당자 :</b>
	${job.rep_name}
</p>

<p>
	<b>직원 수 :</b>
	${job.emp_count}명
</p>

<p>
	<b>설립일 :</b>
	${job.founded_Date}
</p>

<p>
	<b>우편번호 :</b>
	${job.company_zipcode}
</p>

<p>
	<b>주소 :</b>
	${job.company_addr1}
	${job.company_addr2}
</p>

<p>
	<b>회사 설명 :</b>
</p>

<div>
	${job.company_desc}
</div>

<hr>

<button type="button"
onclick="location.href='${pageContext.request.contextPath}/company/jobList.do'">
목록
</button>

</body>
</html>