<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>잡아따 - 이력서 작성</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/MB.css" type="text/css">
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
                                        <label class="form-label fw-semibold">희망 직무 (대분류)</label>
                                        <select name="desired_job" id="desired_job" class="form-select form-select-lg" 
                                                style="border-radius: 12px; background-color: #f8fafc; border: 1.5px solid #e2e8f0;">
                                            <option value="">직무 선택</option>
                                            <option value="IT·개발" ${resume.desired_job == 'IT·개발' ? 'selected' : ''}>IT·개발</option>
                                            <option value="경영·비즈니스" ${resume.desired_job == '경영·비즈니스' ? 'selected' : ''}>경영·비즈니스</option>
                                            <option value="서비스" ${resume.desired_job == '서비스' ? 'selected' : ''}>서비스</option>
                                            <option value="마케팅·광고" ${resume.desired_job == '마케팅·광고' ? 'selected' : ''}>마케팅·광고</option>
                                            <option value="디자인" ${resume.desired_job == '디자인' ? 'selected' : ''}>디자인</option>
                                            <option value="영업" ${resume.desired_job == '영업' ? 'selected' : ''}>영업</option>
                                            <option value="미디어" ${resume.desired_job == '미디어' ? 'selected' : ''}>미디어</option>
                                            <option value="건설·설계" ${resume.desired_job == '건설·설계' ? 'selected' : ''}>건설·설계</option>
                                        </select>
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label fw-semibold">최종 학력</label>
                                        <input type="text" name="education" class="form-control form-control-lg" 
                                               placeholder="예: 대학교 졸업" value="${resume.education}" 
                                               style="border-radius: 12px; background-color: #f8fafc; border: 1.5px solid #e2e8f0;">
                                    </div>
                                </div>
                            </div>

                            <div class="resume-section mb-5">
                                <h5 class="fw-bold mb-4" style="color: #1e293b; border-left: 5px solid #2c5fff; padding-left: 15px;">경력 사항</h5>
                                
                                <div id="career-container">
                                    <c:choose>
                                        <c:when test="${not empty resume.careerList}">
                                            <c:forEach var="career" items="${resume.careerList}" varStatus="s">
                                                <div class="career-box p-4 mb-4 border rounded-4 bg-light position-relative" id="career-${s.index}">
                                                    <button type="button" class="btn-close position-absolute top-0 end-0 m-3" onclick="removeCareer(this)"></button>
                                                    <div class="row g-3">
                                                        <div class="col-md-6">
                                                            <label class="form-label small fw-bold">회사명</label>
                                                            <input type="text" name="company_name" class="form-control" value="${career.company_name}">
                                                        </div>
                                                        <div class="col-md-6">
                                                            <label class="form-label small fw-bold">직무</label>
                                                            <input type="text" name="job_title" class="form-control" value="${career.job_title}">
                                                        </div>
                                                        <div class="col-md-6">
                                                            <label class="form-label small fw-bold">시작일</label>
                                                            <input type="date" name="start_date" class="form-control" value="${career.start_date}">
                                                        </div>
                                                        <div class="col-md-6">
                                                            <label class="form-label small fw-bold">종료일</label>
                                                            <input type="date" name="end_date" class="form-control" value="${career.end_date}">
                                                        </div>
                                                        <div class="col-12">
                                                            <label class="form-label small fw-bold">업무 내용</label>
                                                            <textarea name="job_desc" rows="3" class="form-control">${career.job_desc}</textarea>
                                                        </div>
                                                    </div>
                                                </div>
                                            </c:forEach>
                                        </c:when>
                                        <c:otherwise>
                                            <div class="career-box p-4 mb-4 border rounded-4 bg-light position-relative" id="career-0">
                                                <button type="button" class="btn-close position-absolute top-0 end-0 m-3" onclick="removeCareer(this)"></button>
                                                <div class="row g-3">
                                                    <div class="col-md-6">
                                                        <label class="form-label small fw-bold">회사명</label>
                                                        <input type="text" name="company_name" class="form-control">
                                                    </div>
                                                    <div class="col-md-6">
                                                        <label class="form-label small fw-bold">직무</label>
                                                        <input type="text" name="job_title" class="form-control">
                                                    </div>
                                                    <div class="col-md-6">
                                                        <label class="form-label small fw-bold">시작일</label>
                                                        <input type="date" name="start_date" class="form-control">
                                                    </div>
                                                    <div class="col-md-6">
                                                        <label class="form-label small fw-bold">종료일</label>
                                                        <input type="date" name="end_date" class="form-control">
                                                    </div>
                                                    <div class="col-12">
                                                        <label class="form-label small fw-bold">업무 내용</label>
                                                        <textarea name="job_desc" rows="3" class="form-control" placeholder="담당 업무를 입력하세요"></textarea>
                                                    </div>
                                                </div>
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                </div>

                                <button type="button" class="btn btn-outline-primary w-100 py-3 fw-bold" onclick="addCareer()" 
                                        style="border-radius: 12px; border-style: dashed; background: #f0f4ff;">
                                    <i class="bi bi-plus-lg"></i> 경력 추가
                                </button>
                            </div>

                            <div class="resume-section mb-5">
                                <h5 class="fw-bold mb-4" style="color: #1e293b; border-left: 5px solid #2c5fff; padding-left: 15px;">자기소개</h5>
                                <div class="form-group">
                                    <textarea name="self_intro" rows="8" class="form-control" 
                                              placeholder="나의 강점과 경험을 자유롭게 적어주세요" 
                                              style="border-radius: 15px; background-color: #f8fafc; border: 1.5px solid #e2e8f0; resize: none;">${resume.self_intro}</textarea>
                                </div>
                            </div>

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

<script>
var careerCount = document.querySelectorAll('.career-box').length;

function addCareer() {
    var html = '<div class="career-box p-4 mb-4 border rounded-4 bg-light position-relative" id="career-' + careerCount + '">' +
        '<button type="button" class="btn-close position-absolute top-0 end-0 m-3" onclick="removeCareer(this)"></button>' +
        '<div class="row g-3">' +
            '<div class="col-md-6"><label class="form-label small fw-bold">회사명</label><input type="text" name="company_name" class="form-control"></div>' +
            '<div class="col-md-6"><label class="form-label small fw-bold">직무</label><input type="text" name="job_title" class="form-control"></div>' +
            '<div class="col-md-6"><label class="form-label small fw-bold">시작일</label><input type="date" name="start_date" class="form-control"></div>' +
            '<div class="col-md-6"><label class="form-label small fw-bold">종료일</label><input type="date" name="end_date" class="form-control"></div>' +
            '<div class="col-12"><label class="form-label small fw-bold">업무 내용</label><textarea name="job_desc" rows="3" class="form-control"></textarea></div>' +
        '</div></div>';
    document.getElementById('career-container').insertAdjacentHTML('beforeend', html);
    careerCount++;
}

function removeCareer(btn) {
    var box = btn.closest('.career-box');
    if (document.querySelectorAll('.career-box').length <= 1) {
        box.querySelectorAll('input, textarea').forEach(function(el) { el.value = ''; });
        return;
    }
    box.remove();
}
</script>
	<footer class="jb-footer">
		<div>
			<div class="f-logo">잡아따</div>
			<div class="f-sub">구직자와 기업을 연결하는 채용 플랫폼</div>
		</div>
		<div class="f-links">
			<a href="#">이용약관</a> <a href="#">개인정보처리방침</a> <a href="#">고객센터</a>
		</div>
		<div>© 2026 잡아따(JobAdda). All Rights Reserved.</div>
	</footer>

	<script>
  var careerCount = document.querySelectorAll('.career-box').length;

  // 경력 추가
  function addCareer() {
    var html = '<div class="career-box" id="career-' + careerCount + '">' +
      '<button type="button" class="btn-remove-career" onclick="removeCareer(this)">' +
        '<i class="bi bi-x-circle"></i></button>' +
      '<div class="career-row">' +
        '<div class="form-group" style="margin:0;"><label>회사명</label>' +
          '<input type="text" name="company_name" placeholder="회사명"></div>' +
        '<div class="form-group" style="margin:0;"><label>직무</label>' +
          '<input type="text" name="job_title" placeholder="담당 직무"></div>' +
      '</div>' +
      '<div class="career-row">' +
        '<div class="form-group" style="margin:0;"><label>시작일</label>' +
          '<input type="date" name="start_date"></div>' +
        '<div class="form-group" style="margin:0;"><label>종료일</label>' +
          '<input type="date" name="end_date"></div>' +
      '</div>' +
      '<div class="form-group career-row full" style="margin:0;"><div>' +
        '<label>업무 내용</label>' +
        '<textarea name="job_desc" rows="3" placeholder="담당했던 업무 내용을 입력하세요"></textarea>' +
      '</div></div></div>';
    document.getElementById('career-container').insertAdjacentHTML('beforeend', html);
    careerCount++;
  }

  // 경력 삭제
  function removeCareer(btn) {
    var box = btn.closest('.career-box');
    if (document.querySelectorAll('.career-box').length <= 1) {
      // 마지막 하나는 내용만 초기화
      box.querySelectorAll('input, textarea').forEach(function(el) { el.value = ''; });
      return;
    }
    box.remove();
  }

  // 유효성 검사
  document.getElementById('resumeForm').addEventListener('submit', function(e) {
    var title = document.getElementById('resume_title').value.trim();
    if (!title) {
      document.getElementById('msg_title').textContent = '이력서 제목을 입력하세요.';
      document.getElementById('resume_title').focus();
      e.preventDefault();
    }
  });
  </script>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
