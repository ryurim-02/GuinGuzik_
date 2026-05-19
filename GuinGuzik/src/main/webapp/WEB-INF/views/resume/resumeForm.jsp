<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>잡아따 - 이력서 작성</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/MB.css" type="text/css">
<style>
  .career-error { border-color: #ef4444 !important; }
  .career-error-msg { font-size: 12px; color: #ef4444; margin-top: 4px; display: none; }
</style>
</head>
<body>
<div class="page-main">
  <jsp:include page="/WEB-INF/views/common/header.jsp"/>

  <div class="container py-5">
    <div class="row justify-content-center">
      <div class="col-lg-10">
        <div class="card shadow-sm border-0" style="border-radius: 20px; background: #ffffff;">
          <div class="card-body p-4 p-md-5">

            <div class="form-card-title mb-5" style="font-size: 24px; font-weight: 700; color: #1e293b;">
              <i class="bi bi-pencil-square" style="color:#2c5fff; margin-right: 10px;"></i>
              ${resume != null ? '이력서 수정' : '이력서 작성'}
            </div>

            <form id="resumeForm" action="${pageContext.request.contextPath}/resume/resumeSave.do" method="post">
              <c:if test="${resume != null}">
                <input type="hidden" name="resume_num" value="${resume.resume_num}">
              </c:if>

              <!-- ── 기본 정보 ── -->
              <div class="resume-section mb-5">
                <h5 class="fw-bold mb-4" style="color: #1e293b; border-left: 5px solid #2c5fff; padding-left: 15px;">기본 정보</h5>

                <div class="form-group mb-4">
                  <label class="form-label fw-semibold">이력서 제목 <span class="text-danger">*</span></label>
                  <input type="text" name="resume_title" id="resume_title" class="form-control form-control-lg"
                    placeholder="예 : 서비스 전문 이력서" value="${resume.resume_title}"
                    style="border-radius: 12px; background-color: #f8fafc; border: 1.5px solid #e2e8f0;">
                  <span id="msg_title" style="font-size:12px; color:#ef4444; margin-top:5px; display:block;"></span>
                </div>

                <div class="row g-4">
                  <div class="col-md-6">
                    <label>직무 카테고리 <span class="star">★</span></label>
                    <div class="category-flex">
                        <select id="mainJobCategory" name="job_sort">
                            <option value="">대분류 선택</option>
                            <c:forEach var="jobMain" items="${jobMainList}">
                                <option value="${jobMain.job_sort}">${jobMain.job_name}</option>
                            </c:forEach>
                        </select>
                        <select id="subJobCategory" name="job_num">
                            <option value="">소분류 선택</option>
                            <c:forEach var="job" items="${jobList}">
                                <option value="${job.job_num}" data-sort="${job.job_sort}" style="display:none;">${job.job_details_name}</option>
                            </c:forEach>
                        </select>
                    </div>
                
                  </div>
                  <div class="col-md-6">
                    <label class="form-label fw-semibold">최종 학력</label>
                    <input type="text" name="resume_education" class="form-control form-control-lg"
                      placeholder="예: 대학교 졸업"
                      style="border-radius: 12px; background-color: #f8fafc; border: 1.5px solid #e2e8f0;">
                  </div>
                  <div class="col-md-6">
                    <label class="form-label fw-semibold">스킬</label>
                    <input type="text" name="resume_skill" class="form-control form-control-lg"
                      style="border-radius: 12px; background-color: #f8fafc; border: 1.5px solid #e2e8f0;">
                  </div>
                </div>
              </div>

              <!-- ── 경력 사항 ── -->
              <div class="resume-section mb-5">
                <h5 class="fw-bold mb-4" style="color: #1e293b; border-left: 5px solid #2c5fff; padding-left: 15px;">
                  경력 사항
                  <small class="fw-normal ms-2" style="font-size:13px; color:#94a3b8;">
                    (한 칸이라도 입력 시 해당 경력 항목 전체 필수)
                  </small>
                </h5>

                <div id="career-container">
                     <div class="career-box p-4 mb-4 border rounded-4 bg-light position-relative" id="career-0">
                        <button type="button" class="btn-close position-absolute top-0 end-0 m-3" onclick="removeCareer(this)"></button>
                        <div class="row g-3">
                          <div class="col-md-12">
                            <label class="form-label small fw-bold">회사명 <span class="text-danger">*</span></label>
                            <input type="text" name="company_name" class="form-control career-field" placeholder="회사명">
                          </div>
                          <div class="col-md-12">
                          <label class="form-label small fw-bold">담당 직무 <span class="text-danger">*</span></label>
                           <div class="category-flex">
		                        <select class="mainJobCategory2" name="job_sort">
		                            <option value="">대분류 선택</option>
		                            <c:forEach var="jobMain" items="${jobMainList}">
		                                <option value="${jobMain.job_sort}">${jobMain.job_name}</option>
		                            </c:forEach>
		                        </select>
		                        <select class="subJobCategory2" name="old_job_num">
		                            <option value="">소분류 선택</option>
		                            <c:forEach var="job" items="${jobList}">
		                                <option value="${job.job_num}" data-sort="${job.job_sort}" style="display:none;">${job.job_details_name}</option>
		                            </c:forEach>
		                        </select>
		                    </div>
                          </div>
                          <div class="col-md-6">
                            <label class="form-label small fw-bold">시작일 <span class="text-danger">*</span></label>
                            <input type="date" name="start_date" class="form-control career-field">
                          </div>
                          <div class="col-md-6">
                            <label class="form-label small fw-bold">종료일 <span class="text-danger">*</span></label>
                            <input type="date" name="end_date" class="form-control career-field">
                          </div>
                          <div class="col-12">
                            <label class="form-label small fw-bold">업무 내용 <span class="text-danger">*</span></label>
                            <textarea name="job_desc" rows="3" class="form-control career-field" placeholder="담당 업무를 입력하세요"></textarea>
                          </div>
                        </div>
                        <div class="career-error-msg mt-2" style="font-size:12px; color:#ef4444;"></div>
                      </div>
                </div>

                <button type="button" class="btn btn-outline-primary w-100 py-3 fw-bold" onclick="addCareer()"
                  style="border-radius: 12px; border-style: dashed; background: #f0f4ff;">
                  <i class="bi bi-plus-lg"></i> 경력 추가
                </button>
              </div>

              <!-- ── 자기소개 ── -->
              <div class="resume-section mb-5">
                <h5 class="fw-bold mb-4" style="color: #1e293b; border-left: 5px solid #2c5fff; padding-left: 15px;">자기소개</h5>
                <div class="form-group">
                  <textarea name="resume_introduce" rows="8" class="form-control"
                    placeholder="나의 강점과 경험을 자유롭게 적어주세요"
                    style="border-radius: 15px; background-color: #f8fafc; border: 1.5px solid #e2e8f0; resize: none;">${resume.resume_introduce}</textarea>
                </div>
              </div>

              <!-- ── 공개 설정 ── -->
              <div class="resume-section mb-5">
                <h5 class="fw-bold mb-4" style="color: #1e293b; border-left: 5px solid #2c5fff; padding-left: 15px;">공개 설정</h5>
                <div class="d-flex gap-4">
                  <label class="d-flex align-items-center gap-2" style="cursor:pointer; font-size:14px;">
                    <input type="radio" name="is_opened" value="N"
                      style="accent-color:#2c5fff; width:16px; height:16px;">
                    비공개
                  </label>
                  <label class="d-flex align-items-center gap-2" style="cursor:pointer; font-size:14px;">
                    <input type="radio" name="is_opened" value="Y"
                      style="accent-color:#2c5fff; width:16px; height:16px;">
                    ★ 공개
                  </label>
                </div>
              </div>

              <!-- ── 저장 / 취소 ── -->
              <div class="d-flex gap-3 pt-4 border-top">
                <button type="submit" class="btn btn-primary flex-grow-1 py-3 fw-bold"
                  style="background: #2c5fff; border: none; border-radius: 15px; font-size: 18px;">
                  저장하기
                </button>
                <button type="button" class="btn btn-light px-5 py-3 fw-bold"
                  style="border-radius: 15px; background: #f1f5f9; color: #475569;"
                  onclick="location.href='${pageContext.request.contextPath}/resume/resumeList.do'">
                  취소
                </button>
              </div>
            </form>

          </div>
        </div>
      </div>
    </div>
  </div>

  <jsp:include page="/WEB-INF/views/common/footer.jsp"/>
</div>
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script>
var careerCount = document.querySelectorAll('.career-box').length;

// ── 경력 추가
function addCareer() {
  var html =
    `<div class="career-box p-4 mb-4 border rounded-4 bg-light position-relative">
      <button type="button" class="btn-close position-absolute top-0 end-0 m-3" onclick="removeCareer(this)"></button>
      <div class="row g-3">
        <div class="col-md-12"><label class="form-label small fw-bold">회사명 <span class="text-danger">*</span></label>
          <input type="text" name="company_name" class="form-control career-field" placeholder="회사명"></div> 
          <div class="col-md-12">
          <label class="form-label small fw-bold">담당 직무 <span class="text-danger">*</span></label>
           <div class="category-flex">
                <select class="mainJobCategory2" name="job_sort">
                    <option value="">대분류 선택</option>
                    <c:forEach var="jobMain" items="${jobMainList}">
                        <option value="${jobMain.job_sort}">${jobMain.job_name}</option>
                    </c:forEach>
                </select>
                <select class="subJobCategory2" name="old_job_num">
                    <option value="">소분류 선택</option>
                    <c:forEach var="job" items="${jobList}">
                        <option value="${job.job_num}" data-sort="${job.job_sort}" style="display:none;">${job.job_details_name}</option>
                    </c:forEach>
                </select>
            </div>
          </div>
        <div class="col-md-6"><label class="form-label small fw-bold">시작일 <span class="text-danger">*</span></label>
          <input type="date" name="start_date" class="form-control career-field"></div>
        <div class="col-md-6"><label class="form-label small fw-bold">종료일 <span class="text-danger">*</span></label>
          <input type="date" name="end_date" class="form-control career-field"></div>
        <div class="col-12"><label class="form-label small fw-bold">업무 내용 <span class="text-danger">*</span></label>
          <textarea name="job_desc" rows="3" class="form-control career-field" placeholder="담당 업무를 입력하세요"></textarea></div>
      </div>
      <div class="career-error-msg mt-2" style="font-size:12px; color:#ef4444;"></div>
    </div>`;
  document.getElementById('career-container').insertAdjacentHTML('beforeend', html);
  careerCount++;
}

// ── 경력 삭제
function removeCareer(btn) {
  var box = btn.closest('.career-box');
  if (document.querySelectorAll('.career-box').length <= 1) {
    // 마지막 하나는 내용만 초기화
    box.querySelectorAll('input, textarea').forEach(function(el) { el.value = ''; });
    box.querySelectorAll('.career-field').forEach(function(el) { el.classList.remove('career-error'); });
    box.querySelector('.career-error-msg').style.display = 'none';
    return;
  }
  box.remove();
}

/** 1. 직무/지역 카테고리 동적 제어 **/
// 직무 필터링
$('#mainJobCategory').change(function() {
    const selectedSort = $(this).val();
    $('#subJobCategory').val('').find('option').each(function() {
        if ($(this).val() === '' || $(this).data('sort') == selectedSort) {
            $(this).show();
        } else {
            $(this).hide();
        }
    });
});

//기존 직무 필터링
$(document).on('change','.mainJobCategory2',function() {
    const selectedSort = $(this).val();
    $(this).parent().find('.subJobCategory2').val('').find('option').each(function() {
        if ($(this).val() === '' || $(this).data('sort') == selectedSort) {
            $(this).show();
        } else {
            $(this).hide();
        }
    });
});

// ── 폼 제출 유효성 검사
document.getElementById('resumeForm').addEventListener('submit', function(e) {
  var isValid = true;

  // 1. 이력서 제목 필수
  var title = document.getElementById('resume_title').value.trim();
  if (!title) {
    document.getElementById('msg_title').textContent = '이력서 제목을 입력하세요.';
    document.getElementById('resume_title').focus();
    isValid = false;
  } else {
    document.getElementById('msg_title').textContent = '';
  }

  // 2. 경력 항목 유효성: 한 칸이라도 입력 시 전체 필수 / 전부 비어있으면 통과
  var boxes = document.querySelectorAll('.career-box');
  boxes.forEach(function(box) {
    var fields  = box.querySelectorAll('.career-field');
    var errMsg  = box.querySelector('.career-error-msg');
    var anyFilled  = false;
    var allFilled  = true;

    fields.forEach(function(f) {
      if (f.value.trim() !== '') anyFilled = true;
      else allFilled = false;
    });

    // 에러 초기화
    fields.forEach(function(f) { f.classList.remove('career-error'); });
    errMsg.style.display = 'none';

    if (anyFilled && !allFilled) {
      // 한 칸이라도 입력했는데 전부 채우지 않은 경우
      fields.forEach(function(f) {
        if (f.value.trim() === '') f.classList.add('career-error');
      });
      errMsg.textContent = '경력 항목은 전체를 입력하거나 전체를 비워주세요.';
      errMsg.style.display = 'block';
      isValid = false;
    }
  });

  if (!isValid) e.preventDefault();
});
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
