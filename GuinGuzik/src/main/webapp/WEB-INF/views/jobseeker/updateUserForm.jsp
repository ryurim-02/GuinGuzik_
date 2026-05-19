<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>회원정보 수정 - 잡아따</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/MB.css" type="text/css">
    <style>
        .nav-tabs .nav-link {
            font-weight: 600;
            color: #64748b;
        }
        .nav-tabs .nav-link.active {
            color: #2c5fff;
            border-bottom: 3px solid #2c5fff;
        }
        .form-label {
            font-weight: 600;
            color: #334155;
        }
        .tab-content {
            padding: 30px 0;
        }
    </style>
</head>
<body>
    <jsp:include page="/WEB-INF/views/common/header.jsp"/>
    
    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-lg-9">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h3 class="fw-bold mb-0">회원정보 수정</h3>
                </div>

                <!-- 탭 메뉴 -->
                <ul class="nav nav-tabs mb-4" id="myTab" role="tablist">
                    <li class="nav-item" role="presentation">
                        <button class="nav-link active" id="basic-tab" data-bs-toggle="tab" 
                                data-bs-target="#basic" type="button">기본정보</button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link" id="education-tab" data-bs-toggle="tab" 
                                data-bs-target="#education" type="button">학력정보</button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link" id="career-tab" data-bs-toggle="tab" 
                                data-bs-target="#career" type="button">경력정보</button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link" id="etc-tab" data-bs-toggle="tab" 
                                data-bs-target="#etc" type="button">기타정보</button>
                    </li>
                </ul>

                <form id="updateForm" action="${pageContext.request.contextPath}/member/updateUser.do" method="post">
                    <div class="tab-content">
                        
                        <!-- 기본정보 -->
                        <div class="tab-pane fade show active" id="basic">
                            <div class="card shadow-sm">
                                <div class="card-body p-5">
                                    <div class="row g-4">
                                        <div class="col-md-6">
                                            <label class="form-label">이름</label>
                                            <input type="text" class="form-control" value="${member.user_name}" readonly>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label">이메일 <span class="text-danger">*</span></label>
                                            <input type="email" name="user_email" class="form-control" 
                                                   value="${member.user_email}" required>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label">전화번호 <span class="text-danger">*</span></label>
                                            <input type="tel" name="user_phone" class="form-control" 
                                                   value="${member.user_phone}">
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label">생년월일</label>
                                            <input type="date" name="user_birth_dt" class="form-control" 
                                                   value="${member.user_birth_dt}">
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label">성별</label>
                                            <select name="user_gender_cd" class="form-select">
                                                <option value="M" ${member.user_gender_cd == 'M' ? 'selected' : ''}>남성</option>
                                                <option value="F" ${member.user_gender_cd == 'F' ? 'selected' : ''}>여성</option>
                                            </select>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- 학력정보 -->
                        <div class="tab-pane fade" id="education">
                            <div class="card shadow-sm">
                                <div class="card-body p-5">
                                    <p class="text-muted">학력정보 등록/수정 기능은 추후 구현 예정입니다.</p>
                                </div>
                            </div>
                        </div>

                        <!-- 경력정보 -->
                        <div class="tab-pane fade" id="career">
                            <div class="card shadow-sm">
                                <div class="card-body p-5">
                                    <p class="text-muted">경력정보 등록/수정 기능은 추후 구현 예정입니다.</p>
                                </div>
                            </div>
                        </div>

                        <!-- 기타정보 -->
                        <div class="tab-pane fade" id="etc">
                            <div class="card shadow-sm">
                                <div class="card-body p-5">
                                    <p class="text-muted">기타정보 (주소, 관심직무 등)는 추후 구현 예정입니다.</p>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="d-flex justify-content-end gap-3 mt-4">
                        <button type="button" class="btn btn-secondary px-5" onclick="history.back()">취소</button>
                        <button type="submit" class="btn btn-primary px-5">저장하기</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <jsp:include page="/WEB-INF/views/common/footer.jsp"/>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>