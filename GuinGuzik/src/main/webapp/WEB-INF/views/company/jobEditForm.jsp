<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>공고 수정</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/MY.css">
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script>
$(function(){

    /* ── 기존 값 pre-fill ── */
    var savedJobSort    = '${job.job_sort}';
    var savedJobNum     = '${job.job_num}';
    var savedRegionSort = '${job.region_sort}';
    var savedRegionNum  = '${job.region_num}';

    // 직무 대분류 선택 → 소분류 필터 → 저장값 선택
    if (savedJobSort) {
        $('#mainJobCategory').val(savedJobSort).trigger('change');
        // change 후 소분류 옵션이 표시된 다음 값 세팅
        setTimeout(function(){
            $('#subJobCategory').val(savedJobNum);
        }, 0);
    }

    // 지역 대분류 선택 → 소분류 필터 → 저장값 선택
    if (savedRegionSort) {
        $('#mainRegionCategory').val(savedRegionSort).trigger('change');
        setTimeout(function(){
            $('#subRegionCategory').val(savedRegionNum);
        }, 0);
    }

    /* ── 직무 카테고리 연동 ── */
    $('#mainJobCategory').change(function(){
        let sort = $(this).val();
        $('#subJobCategory').prop('disabled', !sort);
        $('#subJobCategory option').hide();
        $('#subJobCategory option:first').show();
        $('#subJobCategory option[data-sort="' + sort + '"]').show();
        $('#subJobCategory').val('');
    });

    /* ── 지역 카테고리 연동 ── */
    $('#mainRegionCategory').change(function(){
        let sort = $(this).val();
        $('#subRegionCategory').prop('disabled', !sort);
        $('#subRegionCategory option').hide();
        $('#subRegionCategory option:first').show();
        $('#subRegionCategory option[data-sort="' + sort + '"]').show();
        $('#subRegionCategory').val('');
    });

    /* ── 등록폼과 동일한 유효성 검사 ── */
    $('#editform').submit(function(){

        if($('#post_title').val().trim() == ''){
            alert('공고 제목을 입력하세요');
            $('#post_title').focus();
            return false;
        }
        if($('#mainJobCategory').val() == ''){
            alert('직무 대분류를 선택하세요');
            return false;
        }
        if(!$('#subJobCategory').val()){
            alert('직무 소분류를 선택하세요');
            return false;
        }
        if($('#mainRegionCategory').val() == ''){
            alert('지역 대분류를 선택하세요');
            return false;
        }
        if(!$('#subRegionCategory').val()){
            alert('지역 소분류를 선택하세요');
            return false;
        }
        if($('#contract').val() == 'CHOOSE'){
            alert('고용형태를 선택하세요');
            return false;
        }
        if($('#post_salary').val().trim() == ''){
            alert('급여를 입력하세요');
            $('#post_salary').focus();
            return false;
        }
        let salary = Number($('#post_salary').val());
        if(salary < 0 || salary > 999999999){
            alert('급여는 0~999999999 사이만 입력 가능합니다');
            return false;
        }
        if($('#work_start_time').val().trim() == ''){
            alert('근무 시작 시간을 입력하세요');
            return false;
        }
        let startTime = Number($('#work_start_time').val());
        if(startTime < 0 || startTime > 23){
            alert('근무 시작 시간은 0~23 사이만 입력 가능합니다');
            return false;
        }
        if($('#work_end_time').val().trim() == ''){
            alert('근무 종료 시간을 입력하세요');
            return false;
        }
        let endTime = Number($('#work_end_time').val());
        if(endTime < 0 || endTime > 23){
            alert('근무 종료 시간은 0~23 사이만 입력 가능합니다');
            return false;
        }
        if(startTime == endTime){
            alert('근무 시작 시간과 종료 시간이 동일할 수 없습니다');
            return false;
        }
        if($('#benefit').val().trim() == ''){
            alert('복리후생을 입력하세요');
            return false;
        }
        if($('#startdate').val() == ''){
            alert('모집 시작일을 선택하세요');
            return false;
        }
        if($('#enddate').val() == ''){
            alert('모집 종료일을 선택하세요');
            return false;
        }
        if($('#startdate').val() > $('#enddate').val()){
            alert('모집 종료일은 시작일 이후여야 합니다');
            return false;
        }
        if($('#post_content').val().trim() == ''){
            alert('상세내용을 입력하세요');
            return false;
        }

    });

});
</script>
</head>
<body>
<jsp:include page="/WEB-INF/views/common/header.jsp" />

<div class="page-wrap">
    <c:set var="menu" value="joblist" scope="request"/>
    <jsp:include page="companySidebar.jsp" />

    <div class="content-area">

        <h2 class="recruit-title">
            <i class="bi bi-pencil-square"></i> 채용공고 수정
        </h2>

        <div class="recruit-card">

            <form action="${pageContext.request.contextPath}/company/jobEdit.do"
                  id="editform" method="post">

                <%-- post_num hidden (수정 대상 식별) --%>
                <input type="hidden" name="post_num" value="${job.post_num}">

                <!-- 공고 제목 -->
                <div class="mb-3">
                    <label class="form-label required" for="post_title">공고 제목</label>
                    <input type="text" class="form-control" id="post_title"
                           name="post_title"
                           value="${job.post_title}"
                           placeholder="채용 공고 제목을 입력하세요">
                </div>

                <!-- 직무 / 고용형태 -->
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label required">직무</label>

                        <!-- 직무 대분류 -->
                        <select id="mainJobCategory" name="job_sort" class="form-select mb-2">
                            <option value="">직무 대분류 선택</option>
                            <c:forEach var="jobMain" items="${jobMainList}">
                                <option value="${jobMain.job_sort}">${jobMain.job_name}</option>
                            </c:forEach>
                        </select>

                        <!-- 직무 소분류 -->
                        <select id="subJobCategory" name="job_num" class="form-select">
                            <option value="">직무 소분류 선택</option>
                            <c:forEach var="j" items="${jobList}">
                                <option value="${j.job_num}"
                                        data-sort="${j.job_sort}"
                                        style="display:none;">${j.job_details_name}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label class="form-label required" for="contract">고용형태</label>
                        <select id="contract" name="contract" class="form-select">
                            <option value="CHOOSE" disabled>선택하세요</option>
                            <option value="PERMANENT"
                                ${job.contract == 'PERMANENT' ? 'selected' : ''}>정규직</option>
                            <option value="CONTRACT"
                                ${job.contract == 'CONTRACT'  ? 'selected' : ''}>계약직</option>
                            <option value="PART-TIME"
                                ${job.contract == 'PART-TIME' ? 'selected' : ''}>아르바이트</option>
                        </select>
                    </div>
                </div>

                <!-- 지역 -->
                <div class="mb-3">
                    <label class="form-label required">근무지역</label>

                    <!-- 지역 대분류 -->
                    <select id="mainRegionCategory" name="region_sort" class="form-select mb-2">
                        <option value="">지역 대분류 선택</option>
                        <c:forEach var="regionMain" items="${regionMainList}">
                            <option value="${regionMain.region_sort}">${regionMain.region_name}</option>
                        </c:forEach>
                    </select>

                    <!-- 지역 소분류 -->
                    <select id="subRegionCategory" name="region_num" class="form-select">
                        <option value="">지역 소분류 선택</option>
                        <c:forEach var="r" items="${regionList}">
                            <option value="${r.region_num}"
                                    data-sort="${r.region_sort}"
                                    style="display:none;">${r.region_details_name}</option>
                        </c:forEach>
                    </select>
                </div>

                <!-- 급여 / 근무시간 -->
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label required">급여</label>
                        <div class="salary-wrap">
                            <input type="number" class="form-control" id="post_salary"
                                   name="post_salary" min="0" max="999999999"
                                   value="${job.post_salary}"
                                   placeholder="숫자만 입력">
                            <span class="salary-unit">원</span>
                        </div>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label class="form-label">근무시간</label>
                        <div class="work-time-wrap">
                            <input type="number" class="form-control" id="work_start_time"
                                   name="work_start_time" min="0" max="23"
                                   value="${job.work_start_time}"
                                   placeholder="시작">
                            <span class="time-divider">~</span>
                            <input type="number" class="form-control" id="work_end_time"
                                   name="work_end_time" min="0" max="23"
                                   value="${job.work_end_time}"
                                   placeholder="종료">
                        </div>
                    </div>
                </div>

                <!-- 복리후생 -->
                <div class="mb-3">
                    <label class="form-label">복리후생</label>
                    <input type="text" class="form-control" id="benefit" name="benefit"
                           value="${job.benefit}"
                           placeholder="예 : 식사제공, 교통비 지원">
                </div>

                <!-- 모집 기간 -->
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label required">모집 시작일</label>
                        <input type="date" class="form-control" id="startdate" name="startdate"
                               value="${job.start_date}">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label required">모집 종료일</label>
                        <input type="date" class="form-control" id="enddate" name="enddate"
                               value="${job.end_date}">
                    </div>
                </div>

                <!-- 상세내용 -->
                <div class="mb-4">
                    <label class="form-label required">상세 내용</label>
                    <textarea class="form-control recruit-textarea" id="post_content"
                              name="post_content"
                              placeholder="채용 공고의 상세 내용을 작성해주세요">${job.post_content}</textarea>
                </div>

                <!-- 버튼 -->
                <div class="recruit-btn-wrap">
                    <button type="button" class="btn btn-secondary cancel-btn"
                            onclick="location.href='${pageContext.request.contextPath}/company/companyMyJobList.do'">
                        취소
                    </button>
                    <input type="submit" class="btn btn-primary recruit-btn" value="수정 완료">
                </div>

            </form>
        </div>

    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />
</body>
</html>
