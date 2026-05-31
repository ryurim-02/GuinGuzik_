<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>잡아따 - 기업 정보 수정</title>
<script src="//t1.daumcdn.net/mapjsapi/bundle/postcode/prod/postcode.v2.js"></script>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/MY.css">
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
</head>
<body>
<jsp:include page="/WEB-INF/views/common/header.jsp" />

<%-- 설립일을 jsp 변수로 추출 --%>
<c:set var="foundedDateStr">
    <fmt:formatDate value="${company.founded_Date}" pattern="yyyy-MM-dd"/>
</c:set>
<fmt:formatDate value="${company.founded_Date}" pattern="yyyy-MM-dd" var="foundedDateStr"/>

<div class="page-wrap">
    <c:set var="menu" value="home" scope="request"/>
    <jsp:include page="companySidebar.jsp" />

    <div class="content-area">

        <div class="myjob-header">
            <div class="myjob-title">
                <i class="bi bi-pencil-square"></i>
                기업 정보 수정
            </div>
            <c:choose>
                <c:when test="${company.approval_status == '반려' && company.approved_once == 'N'}">
                    <span class="apply-badge apply-badge-failed">반려 상태 - 수정 후 재심사 요청</span>
                </c:when>
                <c:otherwise>
                    <span class="apply-badge apply-badge-reviewing">수정 요청 - 관리자 검토 후 반영</span>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="info-card">
            <form action="${pageContext.request.contextPath}/company/companyModify.do"
                  method="post" id="modifyForm">

                <div class="row g-4">

                    <!-- 회사명 -->
                    <div class="col-md-6">
                        <label class="form-label fw-bold">회사명 <span class="text-danger">*</span></label>
                        <input type="text" class="form-control" name="company_name"
                               id="company_name" value="${company.company_name}" required>
                    </div>

                    <!-- 사업자등록번호 -->
                    <div class="col-md-6">
                        <label class="form-label fw-bold">사업자등록번호 <span class="text-danger">*</span></label>
                        <input type="text" class="form-control" name="biz_reg_no"
                               id="biz_reg_no" value="${company.biz_reg_no}" maxlength="10" required>
                    </div>

                    <!-- 대표자명 -->
                    <div class="col-md-6">
                        <label class="form-label fw-bold">대표자명 <span class="text-danger">*</span></label>
                        <input type="text" class="form-control" name="ceo_name"
                               id="ceo_name" value="${company.ceo_name}" required>
                    </div>

                    <!-- 담당자명 -->
                    <div class="col-md-6">
                        <label class="form-label fw-bold">담당자명 <span class="text-danger">*</span></label>
                        <input type="text" class="form-control" name="rep_name"
                               id="rep_name" value="${company.rep_name}" required>
                    </div>

                    <!-- 우편번호 + 주소 -->
                    <div class="col-12">
                        <label class="form-label fw-bold">주소</label>
                        <div class="d-flex gap-2 mb-2">
                            <input type="text" class="form-control" name="company_zipcode"
                                   id="company_zipcode" value="${company.company_zipcode}"
                                   placeholder="우편번호" style="max-width:140px" readonly>
                            <button type="button" class="btn-zipcode"
                                    onclick="execDaumPostcode()">
                                <i class="bi bi-search"></i> 우편번호 검색
                            </button>
                        </div>
                        <input type="text" class="form-control mb-2" name="company_addr1"
                               id="company_addr1" value="${company.company_addr1}"
                               placeholder="기본 주소" readonly>
                        <input type="text" class="form-control" name="company_addr2"
                               id="company_addr2" value="${company.company_addr2}"
                               placeholder="상세 주소">
                    </div>

                    <!-- 재직인원 -->
                    <div class="col-md-4">
                        <label class="form-label fw-bold">재직인원</label>
                        <input type="number" class="form-control" name="emp_count"
                               id="emp_count" value="${company.emp_count}" min="0">
                    </div>

                    <!-- 순이익 -->
                    <div class="col-md-4">
                        <label class="form-label fw-bold">순이익</label>
                        <input type="number" class="form-control" name="net_profit"
                               id="net_profit" value="${company.net_profit}" min="0">
                    </div>

                    <!-- 매출이익 -->
                    <div class="col-md-4">
                        <label class="form-label fw-bold">매출이익</label>
                        <input type="number" class="form-control" name="sales_profit"
                               id="sales_profit" value="${company.sales_profit}" min="0">
                    </div>

                    <!-- 설립일 -->
                    <div class="col-md-6">
                        <label class="form-label fw-bold">설립일</label>
                        <input type="date" class="form-control" name="founded_date"
                               id="founded_date" value="${foundedDateStr}">
                    </div>

                    <!-- 직무 카테고리 -->
                    <div class="col-md-6">
                        <label class="form-label fw-bold">직무 카테고리</label>
                        <div class="d-flex gap-2">
                            <%-- 대분류: job_sort=0(기타) 제외, 맨 아래 기타 고정 --%>
                            <select id="mainJobCategory" class="form-select">
                                <option value="">대분류 선택</option>
                                <c:forEach var="jobMain" items="${jobMainList}">
                                    <c:if test="${jobMain.job_sort != 0}">
                                        <option value="${jobMain.job_sort}">${jobMain.job_name}</option>
                                    </c:if>
                                </c:forEach>
                                <option value="0">기타</option>
                            </select>
                            <%-- 소분류: 대분류 기타 선택 시 hide --%>
                            <select id="subJobCategory" name="job_num" class="form-select">
                                <option value="">소분류 선택</option>
                                <c:forEach var="job" items="${jobList}">
                                    <c:if test="${job.job_sort != 0}">
                                        <option value="${job.job_num}"
                                                data-sort="${job.job_sort}"
                                                style="display:none;">
                                            ${job.job_details_name}
                                        </option>
                                    </c:if>
                                </c:forEach>
                            </select>
                        </div>
                        <%-- 기타 선택 시 등장 영역 --%>
                        <div id="jobEtcBox" style="display:none; margin-top:8px;">
                            <div class="d-flex gap-2">
                                <select id="jobEtcMainSelect" class="form-select">
                                    <option value="">대분류 선택</option>
                                    <c:forEach var="jobMain" items="${jobMainList}">
                                        <c:if test="${jobMain.job_sort != 0}">
                                            <option value="${jobMain.job_sort}">${jobMain.job_name}</option>
                                        </c:if>
                                    </c:forEach>
                                    <option value="ETC_MAIN">기타 (직접입력)</option>
                                </select>
                                <input type="text" id="jobEtcDetailsInput" name="job_add_details_name"
                                       class="form-control" placeholder="소분류 직접 입력"
                                       style="display:none;" disabled>
                            </div>
                            <div id="jobEtcMainBox" style="display:none; margin-top:8px;">
                                <input type="text" id="jobEtcMainInput" name="job_add_name"
                                       class="form-control" placeholder="대분류 직접 입력" disabled>
                            </div>
                            <input type="hidden" id="jobAddNameHidden" name="job_add_name" disabled>
                            <input type="hidden" id="jobEtcNumHidden" name="job_num" value="101" disabled>
                            <input type="hidden" id="isJobEtcHidden" name="is_job_etc" value="Y" disabled>
                        </div>
                    </div>

                    <!-- 지역 카테고리 -->
                    <div class="col-md-6">
                        <label class="form-label fw-bold">지역 카테고리</label>
                        <div class="d-flex gap-2">
                            <select id="mainRegionCategory" class="form-select">
                                <option value="">대분류 선택</option>
                                <c:forEach var="regionMain" items="${regionMainList}">
                                    <option value="${regionMain.region_sort}">${regionMain.region_name}</option>
                                </c:forEach>
                            </select>
                            <select id="subRegionCategory" name="region_num" class="form-select">
                                <option value="">소분류 선택</option>
                                <c:forEach var="region" items="${regionList}">
                                    <option value="${region.region_num}"
                                            data-sort="${region.region_sort}"
                                            style="display:none;">
                                        ${region.region_details_name}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>

                    <!-- 회사 소개 -->
                    <div class="col-12">
                        <label class="form-label fw-bold">회사 소개</label>
                        <textarea class="form-control" name="company_desc" id="company_desc"
                                  rows="6">${company.company_desc}</textarea>
                    </div>

                </div><%-- /row --%>

                <div class="btn-area mt-4">
                    <button type="submit" class="btn-save">
                        <i class="bi bi-check-lg"></i>
                        <c:choose>
                            <c:when test="${company.approval_status == '반려' && company.approved_once == 'N'}">
                                수정 후 재심사 요청
                            </c:when>
                            <c:otherwise>수정 요청</c:otherwise>
                        </c:choose>
                    </button>
                    <button type="button" class="btn-cancel"
                            onclick="location.href='${pageContext.request.contextPath}/company/companyMypage.do'">
                        <i class="bi bi-x-lg"></i> 취소
                    </button>
                </div>

            </form>
        </div><%-- /info-card --%>

    </div><%-- /content-area --%>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />

<script>
const currentJobNum    = ${company.job_num};
const currentRegionNum = ${company.region_num};

$(function() {

    /* ── 기타 영역 표시/숨김 ── */
    var showJobEtcBox = function() {
        $('#jobEtcBox').show();
        $('#jobEtcNumHidden').prop('disabled', false);
        $('#isJobEtcHidden').prop('disabled', false);
        $('#subJobCategory').prop('disabled', true);
    };
    var hideJobEtcBox = function() {
        $('#jobEtcBox').hide();
        $('#jobEtcNumHidden').prop('disabled', true);
        $('#isJobEtcHidden').prop('disabled', true);
        $('#subJobCategory').prop('disabled', false);
        $('#jobEtcMainSelect').val('');
        $('#jobEtcMainInput').val('').prop('disabled', true);
        $('#jobEtcMainBox').hide();
        $('#jobAddNameHidden').val('').prop('disabled', true);
        $('#jobEtcDetailsInput').val('').hide().prop('disabled', true);
    };
    hideJobEtcBox();

    /* ── 직무 대분류 변경 ── */
    $('#mainJobCategory').change(function() {
        const sort = $(this).val();
        if (sort === '0') {
            $('#subJobCategory').hide().val('');
            showJobEtcBox();
        } else {
            $('#subJobCategory').show();
            $('#subJobCategory option').hide();
            $('#subJobCategory option:first').show();
            $('#subJobCategory option[data-sort="' + sort + '"]').show();
            $('#subJobCategory').val('');
            hideJobEtcBox();
        }
    });

    /* ── 기타 영역 대분류 select 변경 ── */
    $('#jobEtcMainSelect').change(function() {
        const val = $(this).val();
        $('#jobEtcDetailsInput').val('');
        if (val === '') {
            $('#jobEtcDetailsInput').hide().prop('disabled', true);
            $('#jobEtcMainBox').hide();
            $('#jobEtcMainInput').val('').prop('disabled', true);
            $('#jobAddNameHidden').val('').prop('disabled', true);
        } else if (val === 'ETC_MAIN') {
            $('#jobEtcMainBox').show();
            $('#jobEtcMainInput').prop('disabled', false);
            $('#jobAddNameHidden').prop('disabled', true);
            $('#jobEtcDetailsInput').show().prop('disabled', false);
        } else {
            $('#jobEtcMainBox').hide();
            $('#jobEtcMainInput').val('').prop('disabled', true);
            $('#jobAddNameHidden').val($('#jobEtcMainSelect option:selected').text()).prop('disabled', false);
            $('#jobEtcDetailsInput').show().prop('disabled', false);
        }
    });

    /* ── 지역 대분류 변경 시 소분류 필터 ── */
    $('#mainRegionCategory').change(function() {
        const sort = $(this).val();
        $('#subRegionCategory option').hide();
        $('#subRegionCategory option:first').show();
        $('#subRegionCategory option[data-sort="' + sort + '"]').show();
        $('#subRegionCategory').val('');
    });

    /* ── 기존 직무 선택값 복원 ── */
    if (currentJobNum === 101) {
        // 기타 모드로 복원
        $('#mainJobCategory').val('0');
        $('#subJobCategory').hide().val('');
        showJobEtcBox();
    } else if (currentJobNum > 0) {
        const $opt = $('#subJobCategory option[value="' + currentJobNum + '"]');
        if ($opt.length) {
            const sort = $opt.data('sort');
            $('#mainJobCategory').val(sort);
            $('#subJobCategory option').hide();
            $('#subJobCategory option:first').show();
            $('#subJobCategory option[data-sort="' + sort + '"]').show();
            $('#subJobCategory').val(currentJobNum);
        }
    }

    /* ── 기존 지역 선택값 복원 ── */
    if (currentRegionNum > 0) {
        const $opt = $('#subRegionCategory option[value="' + currentRegionNum + '"]');
        if ($opt.length) {
            const sort = $opt.data('sort');
            $('#mainRegionCategory').val(sort);
            $('#subRegionCategory option').hide();
            $('#subRegionCategory option:first').show();
            $('#subRegionCategory option[data-sort="' + sort + '"]').show();
            $('#subRegionCategory').val(currentRegionNum);
        }
    }

    /* ── 설립일 JS로 직접 세팅 (JSTL 공백 이슈 방어) ── */
    const rawDate = '${foundedDateStr}'.trim();
    if (rawDate && rawDate !== '') {
        $('#founded_date').val(rawDate);
    }

    /* ── 유효성 검사 ── */
    $('#modifyForm').submit(function() {
        if ($('#company_name').val().trim() === '') {
            alert('회사명을 입력하세요');
            $('#company_name').focus();
            return false;
        }
        if ($('#biz_reg_no').val().trim() === '') {
            alert('사업자등록번호를 입력하세요');
            $('#biz_reg_no').focus();
            return false;
        }
        if ($('#ceo_name').val().trim() === '') {
            alert('대표자명을 입력하세요');
            $('#ceo_name').focus();
            return false;
        }
        if ($('#rep_name').val().trim() === '') {
            alert('담당자명을 입력하세요');
            $('#rep_name').focus();
            return false;
        }
        if ($('#company_desc').val().trim() === '') {
            alert('회사 소개를 입력하세요');
            $('#company_desc').focus();
            return false;
        }
        return true;
    });
});

/* ── 다음 우편번호 ── */
window.execDaumPostcode = function() {
    new daum.Postcode({
        oncomplete: function(data) {
            const addr = data.userSelectedType === 'R' ? data.roadAddress : data.jibunAddress;
            let extra = '';
            if (data.userSelectedType === 'R') {
                if (data.bname !== '' && /[동|로|가]$/.test(data.bname)) extra += data.bname;
                if (data.buildingName !== '' && data.apartment === 'Y')
                    extra += (extra !== '' ? ', ' : '') + data.buildingName;
                if (extra !== '') extra = ' (' + extra + ')';
            }
            $('#company_zipcode').val(data.zonecode);
            $('#company_addr1').val(addr + extra);
            $('#company_addr2').focus();
        }
    }).open();
};
</script>
</body>
</html>
