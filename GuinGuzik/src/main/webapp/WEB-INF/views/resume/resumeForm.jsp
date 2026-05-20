<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
  .field-error { border-color: #ef4444 !important; }
  .err-msg { font-size: 12px; color: #ef4444; margin-top: 4px; display: none; }
  .category-stack { display: flex; flex-direction: column; gap: 8px; }
  .category-stack select {
    width: 100%; border-radius: 10px;
    background-color: #f8fafc; border: 1.5px solid #e2e8f0;
    padding: 10px 14px; font-size: 14px;
  }
  .category-stack select.field-error { border-color: #ef4444 !important; }
  .career-box {
    background: #f8fafc; border: 1.5px solid #e2e8f0;
    border-radius: 16px; padding: 20px; margin-bottom: 16px; position: relative;
  }
  .career-box input, .career-box textarea, .career-box select {
    border-radius: 10px; background-color: #ffffff;
    border: 1.5px solid #e2e8f0; padding: 10px 14px;
    font-size: 13px; width: 100%;
  }
  .career-box input.field-error,
  .career-box textarea.field-error,
  .career-box select.field-error { border-color: #ef4444 !important; }
  .career-err-msg { font-size: 12px; color: #ef4444; margin-top: 8px; display: none; }
</style>
</head>
<body>
<div class="page-main">
  <jsp:include page="/WEB-INF/views/common/header.jsp"/>

  <div class="container py-5">
    <div class="row justify-content-center">
      <div class="col-lg-10">
        <div class="card shadow-sm border-0" style="border-radius:20px; background:#ffffff;">
          <div class="card-body p-4 p-md-5">

            <div class="form-card-title mb-5" style="font-size:24px; font-weight:700; color:#1e293b;">
              <i class="bi bi-pencil-square" style="color:#2c5fff; margin-right:10px;"></i>
              ${resume != null ? '이력서 수정' : '이력서 작성'}
            </div>

            <form id="resumeForm" action="${pageContext.request.contextPath}/resume/resumeSave.do" method="post">
              <c:if test="${resume != null}">
                <input type="hidden" name="resume_num" value="${resume.resume_num}">
              </c:if>

              <!-- ── 기본 정보 ── -->
              <div class="resume-section mb-5">
                <h5 class="fw-bold mb-4" style="color:#1e293b; border-left:5px solid #2c5fff; padding-left:15px;">기본 정보</h5>

                <div class="form-group mb-4">
                  <label class="form-label fw-semibold">이력서 제목 <span class="text-danger">*</span></label>
                  <input type="text" name="resume_title" id="resume_title" class="form-control form-control-lg"
                    placeholder="예 : 서비스 전문 이력서" value="${resume.resume_title}"
                    style="border-radius:12px; background-color:#f8fafc; border:1.5px solid #e2e8f0;">
                  <span id="msg_title" class="err-msg"></span>
                </div>

                <div class="row g-4">
                  <!-- 직무 카테고리: 대분류 위 / 소분류 아래 -->
                  <div class="col-md-6">
                    <label class="form-label fw-semibold">직무 카테고리 <span class="text-danger">*</span></label>
                    <div class="category-stack">
                      <select id="mainJobCategory" name="job_sort">
                        <option value="">대분류 선택</option>
                        <c:forEach var="jobMain" items="${jobMainList}">
                          <option value="${jobMain.job_sort}">${jobMain.job_name}</option>
                        </c:forEach>
                      </select>
                      <select id="subJobCategory" name="job_num">
                        <option value="">소분류 선택</option>
                        <c:forEach var="job" items="${jobList}">
                          <option value="${job.job_num}" data-sort="${job.job_sort}"
                            style="display:none;"
                            ${resume.job_num == job.job_num ? 'selected' : ''}>${job.job_details_name}</option>
                        </c:forEach>
                      </select>
                    </div>
                    <span id="msg_job" class="err-msg"></span>
                  </div>

                  <!-- 최종 학력 → select -->
                  <div class="col-md-6">
                    <label class="form-label fw-semibold">최종 학력</label>
                    <select name="resume_education" class="form-select form-select-lg"
                      style="border-radius:12px; background-color:#f8fafc; border:1.5px solid #e2e8f0;">
                      <option value="">선택하세요</option>
                      <option value="중졸"         ${resume.resume_education == '중졸'         ? 'selected' : ''}>중졸</option>
                      <option value="고졸"         ${resume.resume_education == '고졸'         ? 'selected' : ''}>고졸</option>
                      <option value="초대졸(2년제)" ${resume.resume_education == '초대졸(2년제)' ? 'selected' : ''}>초대졸 (2년제)</option>
                      <option value="초대졸(3년제)" ${resume.resume_education == '초대졸(3년제)' ? 'selected' : ''}>초대졸 (3년제)</option>
                      <option value="대졸(4년제)"  ${resume.resume_education == '대졸(4년제)'  ? 'selected' : ''}>대졸 (4년제)</option>
                    </select>
                  </div>

                  <!-- 스킬 -->
                  <div class="col-md-6">
                    <label class="form-label fw-semibold">스킬</label>
                    <input type="text" name="resume_skill" class="form-control form-control-lg"
                      value="${resume.resume_skill}"
                      style="border-radius:12px; background-color:#f8fafc; border:1.5px solid #e2e8f0;">
                  </div>
                </div>
              </div>

              <!-- ── 경력 사항 ── -->
              <div class="resume-section mb-5">
                <h5 class="fw-bold mb-4" style="color:#1e293b; border-left:5px solid #2c5fff; padding-left:15px;">
                  경력 사항
                  <small class="fw-normal ms-2" style="font-size:13px; color:#94a3b8;">
                    (한 칸이라도 입력 시 해당 경력 항목 전체 필수)
                  </small>
                </h5>

                <div id="career-container">
                  <c:choose>
                    <%-- ★ 수정 모드: 기존 경력 데이터 표시 --%>
                    <c:when test="${not empty resume.careerList}">
                      <c:forEach var="career" items="${resume.careerList}" varStatus="s">
                        <div class="career-box" id="career-${s.index}">
                          <button type="button" class="btn-close position-absolute top-0 end-0 m-3" onclick="removeCareer(this)"></button>
                          <div class="row g-3">
                            <div class="col-md-12">
                              <label class="form-label small fw-bold">회사명 <span class="text-danger">*</span></label>
                              <input type="text" name="company_name" class="form-control career-text-field"
                                placeholder="회사명" value="${career.company_name}">
                            </div>
                            <div class="col-md-12">
                              <label class="form-label small fw-bold">담당 직무 <span class="text-danger">*</span></label>
                              <div class="category-stack">
                                <%-- 대분류: career.job_num으로 해당 job_sort 찾아서 selected --%>
                                <select class="mainJobCategory2 career-select-field" name="job_sort">
                                  <option value="">대분류 선택</option>
                                  <c:forEach var="jobMain" items="${jobMainList}">
                                    <option value="${jobMain.job_sort}">${jobMain.job_name}</option>
                                  </c:forEach>
                                </select>
                                <%-- 소분류: career.job_num 으로 selected --%>
                                <select class="subJobCategory2 career-select-field" name="old_job_num"
                                  data-selected="${career.job_num}">
                                  <option value="">소분류 선택</option>
                                  <c:forEach var="job" items="${jobList}">
                                    <option value="${job.job_num}" data-sort="${job.job_sort}"
                                      style="display:none;"
                                      ${career.job_num == job.job_num ? 'selected' : ''}>${job.job_details_name}</option>
                                  </c:forEach>
                                </select>
                              </div>
                            </div>
                            <div class="col-md-6">
                              <label class="form-label small fw-bold">시작일 <span class="text-danger">*</span></label>
                              <input type="date" name="start_date" class="form-control career-text-field start-date"
                                value="<fmt:formatDate value='${career.start_date}' pattern='yyyy-MM-dd'/>">
                            </div>
                            <div class="col-md-6">
                              <label class="form-label small fw-bold">종료일 <span class="text-danger">*</span></label>
                              <input type="date" name="end_date" class="form-control career-text-field end-date"
                                value="<fmt:formatDate value='${career.end_date}' pattern='yyyy-MM-dd'/>">
                            </div>
                            <div class="col-12">
                              <label class="form-label small fw-bold">업무 내용 <span class="text-danger">*</span></label>
                              <textarea name="job_desc" rows="3" class="form-control career-text-field"
                                placeholder="담당 업무를 입력하세요">${career.job_desc}</textarea>
                            </div>
                          </div>
                          <div class="career-err-msg"></div>
                        </div>
                      </c:forEach>
                    </c:when>
                    <%-- 신규 작성: 빈 경력 박스 1개 --%>
                    <c:otherwise>
                      <div class="career-box" id="career-0">
                        <button type="button" class="btn-close position-absolute top-0 end-0 m-3" onclick="removeCareer(this)"></button>
                        <div class="row g-3">
                          <div class="col-md-12">
                            <label class="form-label small fw-bold">회사명 <span class="text-danger">*</span></label>
                            <input type="text" name="company_name" class="form-control career-text-field" placeholder="회사명">
                          </div>
                          <div class="col-md-12">
                            <label class="form-label small fw-bold">담당 직무 <span class="text-danger">*</span></label>
                            <div class="category-stack">
                              <select class="mainJobCategory2 career-select-field" name="job_sort">
                                <option value="">대분류 선택</option>
                                <c:forEach var="jobMain" items="${jobMainList}">
                                  <option value="${jobMain.job_sort}">${jobMain.job_name}</option>
                                </c:forEach>
                              </select>
                              <select class="subJobCategory2 career-select-field" name="old_job_num">
                                <option value="">소분류 선택</option>
                                <c:forEach var="job" items="${jobList}">
                                  <option value="${job.job_num}" data-sort="${job.job_sort}" style="display:none;">${job.job_details_name}</option>
                                </c:forEach>
                              </select>
                            </div>
                          </div>
                          <div class="col-md-6">
                            <label class="form-label small fw-bold">시작일 <span class="text-danger">*</span></label>
                            <input type="date" name="start_date" class="form-control career-text-field start-date">
                          </div>
                          <div class="col-md-6">
                            <label class="form-label small fw-bold">종료일 <span class="text-danger">*</span></label>
                            <input type="date" name="end_date" class="form-control career-text-field end-date">
                          </div>
                          <div class="col-12">
                            <label class="form-label small fw-bold">업무 내용 <span class="text-danger">*</span></label>
                            <textarea name="job_desc" rows="3" class="form-control career-text-field" placeholder="담당 업무를 입력하세요"></textarea>
                          </div>
                        </div>
                        <div class="career-err-msg"></div>
                      </div>
                    </c:otherwise>
                  </c:choose>
                </div>

                <button type="button" class="btn btn-outline-primary w-100 py-3 fw-bold" onclick="addCareer()"
                  style="border-radius:12px; border-style:dashed; background:#f0f4ff;">
                  <i class="bi bi-plus-lg"></i> 경력 추가
                </button>
              </div>

              <!-- ── 자기소개 ── -->
              <div class="resume-section mb-5">
                <h5 class="fw-bold mb-4" style="color:#1e293b; border-left:5px solid #2c5fff; padding-left:15px;">자기소개</h5>
                <textarea name="resume_introduce" rows="8" class="form-control"
                  placeholder="나의 강점과 경험을 자유롭게 적어주세요"
                  style="border-radius:15px; background-color:#f8fafc; border:1.5px solid #e2e8f0; resize:none;">${resume.resume_introduce}</textarea>
              </div>

              <!-- ── 공개 설정 ── -->
              <div class="resume-section mb-5">
                <h5 class="fw-bold mb-4" style="color:#1e293b; border-left:5px solid #2c5fff; padding-left:15px;">공개 설정</h5>
                <div class="d-flex gap-4">
                  <label class="d-flex align-items-center gap-2" style="cursor:pointer; font-size:14px;">
                    <input type="radio" name="is_opened" value="N"
                      ${resume == null || resume.is_opened == 'N' ? 'checked' : ''}
                      style="accent-color:#2c5fff; width:16px; height:16px;">
                    비공개
                  </label>
                  <label class="d-flex align-items-center gap-2" style="cursor:pointer; font-size:14px;">
                    <input type="radio" name="is_opened" value="Y"
                      ${resume.is_opened == 'Y' ? 'checked' : ''}
                      style="accent-color:#2c5fff; width:16px; height:16px;">
                    ★ 공개
                  </label>
                </div>
              </div>

              <!-- ── 저장 / 취소 ── -->
              <div class="d-flex gap-3 pt-4 border-top">
                <button type="submit" class="btn btn-primary flex-grow-1 py-3 fw-bold"
                  style="background:#2c5fff; border:none; border-radius:15px; font-size:18px;">
                  저장하기
                </button>
                <button type="button" class="btn btn-light px-5 py-3 fw-bold"
                  style="border-radius:15px; background:#f1f5f9; color:#475569;"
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
/* ══════════════════════════════════════════
   페이지 로드 시 수정 모드: 기존 직무 카테고리 복원
══════════════════════════════════════════ */
$(function() {

  // ── 상단 이력서 직무 카테고리 복원 (수정 모드)
  var selectedJobNum = '${resume.job_num}';
  if (selectedJobNum && selectedJobNum !== '0') {
    // 소분류에서 selected된 option의 data-sort 찾기
    var selectedSort = $('#subJobCategory option[value="' + selectedJobNum + '"]').data('sort');
    if (selectedSort) {
      // 대분류 선택
      $('#mainJobCategory').val(selectedSort);
      // 소분류 옵션 표시
      $('#subJobCategory').find('option').each(function() {
        $(this).toggle($(this).val() === '' || $(this).data('sort') == selectedSort);
      });
      // 소분류 선택값 유지
      $('#subJobCategory').val(selectedJobNum);
    }
  }

  // ── 경력 소분류 복원 (수정 모드)
  $('.subJobCategory2').each(function() {
    var selectedVal = $(this).data('selected');
    if (!selectedVal || selectedVal == '0') return;

    var selectedSort = $(this).find('option[value="' + selectedVal + '"]').data('sort');
    if (selectedSort) {
      // 대분류 선택
      $(this).closest('.category-stack').find('.mainJobCategory2').val(selectedSort);
      // 소분류 옵션 표시
      var subSel = $(this);
      subSel.find('option').each(function() {
        $(this).toggle($(this).val() === '' || $(this).data('sort') == selectedSort);
      });
      subSel.val(selectedVal);
    }
  });
});

/* ══════════════════════════════════════════
   직무 카테고리 필터링
══════════════════════════════════════════ */
$('#mainJobCategory').change(function() {
  var sel = $(this).val();
  $('#subJobCategory').find('option').each(function() {
    $(this).toggle($(this).val() === '' || $(this).data('sort') == sel);
  });
  $('#subJobCategory').val('');
});

$(document).on('change', '.mainJobCategory2', function() {
  var sel = $(this).val();
  $(this).closest('.category-stack').find('.subJobCategory2').val('').find('option').each(function() {
    $(this).toggle($(this).val() === '' || $(this).data('sort') == sel);
  });
});

/* ══════════════════════════════════════════
   경력 추가
══════════════════════════════════════════ */
var careerCount = document.querySelectorAll('.career-box').length;
var mainOptions = $('#mainJobCategory').html();

function addCareer() {
  var subOptions = '';
  $('#subJobCategory option').each(function(){
    subOptions += '<option value="'+ $(this).val() +'" data-sort="'+ $(this).data('sort') +'" style="display:none;">'+ $(this).text() +'</option>';
  });

  var html =
    '<div class="career-box position-relative">' +
      '<button type="button" class="btn-close position-absolute top-0 end-0 m-3" onclick="removeCareer(this)"></button>' +
      '<div class="row g-3">' +
        '<div class="col-md-12"><label class="form-label small fw-bold">회사명 <span class="text-danger">*</span></label>' +
          '<input type="text" name="company_name" class="form-control career-text-field" placeholder="회사명"></div>' +
        '<div class="col-md-12"><label class="form-label small fw-bold">담당 직무 <span class="text-danger">*</span></label>' +
          '<div class="category-stack">' +
            '<select class="mainJobCategory2 career-select-field" name="job_sort">' + mainOptions + '</select>' +
            '<select class="subJobCategory2 career-select-field" name="old_job_num"><option value="">소분류 선택</option>' + subOptions + '</select>' +
          '</div></div>' +
        '<div class="col-md-6"><label class="form-label small fw-bold">시작일 <span class="text-danger">*</span></label>' +
          '<input type="date" name="start_date" class="form-control career-text-field start-date"></div>' +
        '<div class="col-md-6"><label class="form-label small fw-bold">종료일 <span class="text-danger">*</span></label>' +
          '<input type="date" name="end_date" class="form-control career-text-field end-date"></div>' +
        '<div class="col-12"><label class="form-label small fw-bold">업무 내용 <span class="text-danger">*</span></label>' +
          '<textarea name="job_desc" rows="3" class="form-control career-text-field" placeholder="담당 업무를 입력하세요"></textarea></div>' +
      '</div>' +
      '<div class="career-err-msg" style="font-size:12px; color:#ef4444; margin-top:8px; display:none;"></div>' +
    '</div>';
  document.getElementById('career-container').insertAdjacentHTML('beforeend', html);
  careerCount++;
}

/* ══════════════════════════════════════════
   경력 삭제
══════════════════════════════════════════ */
function removeCareer(btn) {
  var box = btn.closest('.career-box');
  if (document.querySelectorAll('.career-box').length <= 1) {
    box.querySelectorAll('input, textarea, select').forEach(function(el) {
      el.value = '';
      el.classList.remove('field-error');
    });
    var msg = box.querySelector('.career-err-msg');
    if (msg) msg.style.display = 'none';
    return;
  }
  box.remove();
}

/* ══════════════════════════════════════════
   종료일 < 시작일 실시간 체크
══════════════════════════════════════════ */
$(document).on('change', '.start-date, .end-date', function() {
  var box    = $(this).closest('.career-box');
  var start  = box.find('.start-date').val();
  var end    = box.find('.end-date').val();
  var errMsg = box.find('.career-err-msg');
  box.find('.start-date, .end-date').removeClass('field-error');
  errMsg.hide();
  if (start && end && end < start) {
    box.find('.end-date').addClass('field-error');
    errMsg.text('종료일은 시작일보다 빠를 수 없습니다.').show();
  }
});

/* ══════════════════════════════════════════
   폼 제출 유효성 검사
══════════════════════════════════════════ */
document.getElementById('resumeForm').addEventListener('submit', function(e) {
  var isValid = true;

  // 1. 이력서 제목
  var titleEl  = document.getElementById('resume_title');
  var titleMsg = document.getElementById('msg_title');
  if (!titleEl.value.trim()) {
    titleMsg.textContent = '이력서 제목을 입력하세요.';
    titleMsg.style.display = 'block';
    titleEl.classList.add('field-error');
    isValid = false;
  } else {
    titleMsg.style.display = 'none';
    titleEl.classList.remove('field-error');
  }

  // 2. 직무 카테고리 (대분류 + 소분류 모두 필수)
  var mainJob = document.getElementById('mainJobCategory');
  var subJob  = document.getElementById('subJobCategory');
  var jobMsg  = document.getElementById('msg_job');
  mainJob.classList.remove('field-error');
  subJob.classList.remove('field-error');
  jobMsg.style.display = 'none';
  if (!mainJob.value) {
    mainJob.classList.add('field-error');
    jobMsg.textContent = '직무 대분류를 선택하세요.';
    jobMsg.style.display = 'block';
    isValid = false;
  } else if (!subJob.value) {
    subJob.classList.add('field-error');
    jobMsg.textContent = '직무 소분류를 선택하세요.';
    jobMsg.style.display = 'block';
    isValid = false;
  }

  // 3. 경력 항목 유효성
  document.querySelectorAll('.career-box').forEach(function(box) {
    var textFields   = box.querySelectorAll('.career-text-field');
    var mainSel      = box.querySelector('.mainJobCategory2');
    var subSel       = box.querySelector('.subJobCategory2');
    var errMsg       = box.querySelector('.career-err-msg');

    textFields.forEach(function(f) { f.classList.remove('field-error'); });
    if (mainSel) mainSel.classList.remove('field-error');
    if (subSel)  subSel.classList.remove('field-error');
    errMsg.style.display = 'none';

    var textValues   = Array.from(textFields).map(function(f) { return f.value.trim(); });
    var anyFilled    = textValues.some(function(v) { return v !== ''; });
    var allFilled    = textValues.every(function(v) { return v !== ''; });
    var mainVal      = mainSel ? mainSel.value : '';
    var subVal       = subSel  ? subSel.value  : '';

    // 전부 비어있으면 통과
    if (!anyFilled && !mainVal && !subVal) return;

    var boxValid = true;

    if (!allFilled) {
      textFields.forEach(function(f) { if (!f.value.trim()) f.classList.add('field-error'); });
      boxValid = false;
    }
    if (mainSel && !mainVal) { mainSel.classList.add('field-error'); boxValid = false; }
    if (subSel  && !subVal)  { subSel.classList.add('field-error');  boxValid = false; }

    // 날짜 검사
    var startEl = box.querySelector('.start-date');
    var endEl   = box.querySelector('.end-date');
    if (startEl && endEl && startEl.value && endEl.value && endEl.value < startEl.value) {
      endEl.classList.add('field-error');
      errMsg.textContent = '종료일은 시작일보다 빠를 수 없습니다.';
      errMsg.style.display = 'block';
      isValid = false;
      return;
    }

    if (!boxValid) {
      errMsg.textContent = '경력 항목을 모두 입력하세요. (담당 직무 대분류·소분류 모두 선택 필수)';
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
