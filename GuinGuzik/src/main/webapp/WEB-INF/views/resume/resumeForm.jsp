<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>잡아따 - 이력서 작성</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/MB.css" type="text/css">
</head>
<body>

  <jsp:include page="/WEB-INF/views/common/header.jsp"/>

  <div class="form-wrap">
    <div class="form-card">
      <div class="form-card-title">
        <i class="bi bi-file-earmark-person" style="color:#2c5fff;"></i>
        ${resume != null ? '이력서 수정' : '이력서 작성'}
      </div> 

      <form id="resumeForm"
            action="${pageContext.request.contextPath}/resume/resumeSave.do"
            method="post">

        <c:if test="${resume != null}">
          <input type="hidden" name="resume_num" value="${resume.resume_num}">
        </c:if>

        <!-- 이력서 제목 -->
        <div class="form-group">
          <label>이력서 제목 <span class="req">*</span></label>
          <input type="text" name="resume_title" id="resume_title"
            placeholder="예 : 서비스 전문 이력서"
            value="${resume.resume_title}">
          <span id="msg_title" style="font-size:11px; color:#e03c3c;"></span>
        </div>

        <!-- 희망 직무 -->
        <div class="form-group">
          <label>희망 직무</label>
          <select name="desired_job" id="desired_job">
            <option value="">선택하세요</option>
            <option value="IT·개발"    ${resume.desired_job == 'IT·개발' ? 'selected' : ''}>IT·개발</option>
            <option value="디자인"     ${resume.desired_job == '디자인' ? 'selected' : ''}>디자인</option>
            <option value="마케팅"     ${resume.desired_job == '마케팅' ? 'selected' : ''}>마케팅</option>
            <option value="영업"       ${resume.desired_job == '영업' ? 'selected' : ''}>영업</option>
            <option value="경영·사무"  ${resume.desired_job == '경영·사무' ? 'selected' : ''}>경영·사무</option>
            <option value="서비스"     ${resume.desired_job == '서비스' ? 'selected' : ''}>서비스</option>
            <option value="생산·제조"  ${resume.desired_job == '생산·제조' ? 'selected' : ''}>생산·제조</option>
            <option value="교육"       ${resume.desired_job == '교육' ? 'selected' : ''}>교육</option>
            <option value="기타"       ${resume.desired_job == '기타' ? 'selected' : ''}>기타</option>
          </select>
        </div>

        <!-- 학력 -->
        <div class="form-group">
          <label>학력</label>
          <input type="text" name="education"
            placeholder="최종 학력을 입력하세요"
            value="${resume.education}">
        </div>

        <!-- 기술/자격증 -->
        <div class="form-group">
          <label>기술/자격증</label>
          <input type="text" name="skills"
            placeholder="보유 기술, 자격증을 입력하세요 (쉼표로 구분)"
            value="${resume.skills}">
        </div>

        <!-- 자기소개 -->
        <div class="form-group">
          <label>자기소개</label>
          <textarea name="self_intro" rows="5"
            placeholder="간단한 자기소개를 작성해주세요">${resume.self_intro}</textarea>
        </div>

        <!-- 경력 섹션 -->
        <div class="section-title">경력</div>
        <div id="career-container">
          <c:choose>
            <c:when test="${not empty resume.careerList}">
              <c:forEach var="career" items="${resume.careerList}" varStatus="s">
                <div class="career-box" id="career-${s.index}">
                  <button type="button" class="btn-remove-career"
                    onclick="removeCareer(this)">
                    <i class="bi bi-x-circle"></i>
                  </button>
                  <div class="career-row">
                    <div class="form-group" style="margin:0;">
                      <label>회사명</label>
                      <input type="text" name="company_name" placeholder="회사명" value="${career.company_name}">
                    </div>
                    <div class="form-group" style="margin:0;">
                      <label>직무</label>
                      <input type="text" name="job_title" placeholder="담당 직무" value="${career.job_title}">
                    </div>
                  </div>
                  <div class="career-row">
                    <div class="form-group" style="margin:0;">
                      <label>시작일</label>
                      <input type="date" name="start_date" value="${career.start_date}">
                    </div>
                    <div class="form-group" style="margin:0;">
                      <label>종료일</label>
                      <input type="date" name="end_date" value="${career.end_date}">
                    </div>
                  </div>
                  <div class="form-group career-row full" style="margin:0;">
                    <div>
                      <label>업무 내용</label>
                      <textarea name="job_desc" rows="3"
                        placeholder="담당했던 업무 내용을 입력하세요">${career.job_desc}</textarea>
                    </div>
                  </div>
                </div>
              </c:forEach>
            </c:when>
            <c:otherwise>
              <!-- 기본 빈 경력 박스 1개 -->
              <div class="career-box" id="career-0">
                <button type="button" class="btn-remove-career" onclick="removeCareer(this)">
                  <i class="bi bi-x-circle"></i>
                </button>
                <div class="career-row">
                  <div class="form-group" style="margin:0;">
                    <label>회사명</label>
                    <input type="text" name="company_name" placeholder="회사명">
                  </div>
                  <div class="form-group" style="margin:0;">
                    <label>직무</label>
                    <input type="text" name="job_title" placeholder="담당 직무">
                  </div>
                </div>
                <div class="career-row">
                  <div class="form-group" style="margin:0;">
                    <label>시작일</label>
                    <input type="date" name="start_date">
                  </div>
                  <div class="form-group" style="margin:0;">
                    <label>종료일</label>
                    <input type="date" name="end_date">
                  </div>
                </div>
                <div class="form-group career-row full" style="margin:0;">
                  <div>
                    <label>업무 내용</label>
                    <textarea name="job_desc" rows="3" placeholder="담당했던 업무 내용을 입력하세요"></textarea>
                  </div>
                </div>
              </div>
            </c:otherwise>
          </c:choose>
        </div>

        <button type="button" class="btn-add-career" onclick="addCareer()">
          <i class="bi bi-plus-lg"></i> 경력 추가
        </button>

        <!-- 공개 설정 -->
        <div class="section-title" style="margin-top:24px;">공개 설정</div>
        <div class="radio-group">
          <label>
            <input type="radio" name="is_public" value="N"
              ${resume == null || resume.is_public == 'N' ? 'checked' : ''}>
            비공개
          </label>
          <label>
            <input type="radio" name="is_public" value="Y"
              ${resume.is_public == 'Y' ? 'checked' : ''}>
            ★ 공개
          </label>
        </div>

        <!-- 저장 / 취소 -->
        <div class="form-actions">
          <button type="submit" class="btn-save">저장</button>
          <button type="button" class="btn-cancel"
            onclick="location.href='${pageContext.request.contextPath}/resume/resumeList.do'">
            취소
          </button>
        </div>

      </form>
    </div>
  </div>

  <footer class="jb-footer">
    <div>
      <div class="f-logo">잡아따</div>
      <div class="f-sub">구직자와 기업을 연결하는 채용 플랫폼</div>
    </div>
    <div class="f-links">
      <a href="#">이용약관</a>
      <a href="#">개인정보처리방침</a>
      <a href="#">고객센터</a>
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
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
