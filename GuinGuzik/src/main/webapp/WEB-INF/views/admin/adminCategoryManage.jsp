<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:set var="activeMenu" value="category" scope="request" />

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>카테고리 관리</title>

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/header.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/footer.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/adminsidebar.css">
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/adminCategory.css">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
</head>
<body>

<div class="page-wrapper">

	<jsp:include page="/WEB-INF/views/common/header.jsp" />

	<main class="admin-category-page">
		<div class="admin-layout">

			<jsp:include page="/WEB-INF/views/admin/adminSidebar.jsp" />

			<section class="admin-category-content">
				<h2>
					<i class="bi bi-folder-fill"></i> 카테고리 관리
				</h2>

				<div class="category-tab-box">
					<a href="${pageContext.request.contextPath}/admin/adminCategoryManage.do?category_type=job"
						class="${category_type == 'job' ? 'active' : ''}">
						직무 카테고리
					</a>

					<a href="${pageContext.request.contextPath}/admin/adminCategoryManage.do?category_type=region"
						class="${category_type == 'region' ? 'active' : ''}">
						지역 카테고리
					</a>
				</div>

				<c:if test="${category_type == 'job'}">

					<div class="category-add-box">
						<h3>
							<i class="bi bi-plus-circle-fill"></i> 직무 카테고리 추가
						</h3>

						<form action="${pageContext.request.contextPath}/admin/adminCategoryAdd.do"
							method="post" class="category-add-form">

							<input type="hidden" name="category_type" value="job">

							<div>
								<label>대분류명</label>
								<input type="text" name="main_name" placeholder="예: IT개발">
							</div>

							<div>
								<label>소분류명</label>
								<input type="text" name="detail_name" placeholder="예: 웹개발">
							</div>

							<div>
								<label>분류번호</label>
								<input type="number" name="sort" placeholder="예: 1">
							</div>

							<button type="submit">추가</button>
						</form>
					</div>

					<div class="category-list-box">
						<div class="category-list-header">
							<h3>직무 카테고리 목록</h3>
							<span>${jobList.size()}개</span>
						</div>

						<table class="category-table">
							<thead>
								<tr>
									<th class="num-col">번호</th>
									<th>대분류명</th>
									<th>소분류명</th>
									<th class="sort-col">분류번호</th>
									<th class="manage-col">관리</th>
								</tr>
							</thead>

							<tbody>
								<c:choose>
									<c:when test="${empty jobList}">
										<tr>
											<td colspan="5" class="empty-row">등록된 직무 카테고리가 없습니다.</td>
										</tr>
									</c:when>

									<c:otherwise>
										<c:forEach var="job" items="${jobList}">
											<tr>
												<form action="${pageContext.request.contextPath}/admin/adminCategoryUpdate.do"
													method="post">
													<input type="hidden" name="category_type" value="job">
													<input type="hidden" name="target_num" value="${job.job_num}">

													<td>${job.job_num}</td>

													<td>
														<input type="text" name="main_name"
															value="${job.job_name}" class="table-input">
													</td>

													<td>
														<input type="text" name="detail_name"
															value="${job.job_details_name}" class="table-input">
													</td>

													<td>
														<input type="number" name="sort"
															value="${job.job_sort}" class="table-input small">
													</td>

													<td>
														<div class="category-btn-group">
															<button type="submit" class="category-btn edit">
																수정
															</button>

															<button type="button" class="category-btn delete"
																onclick="deleteCategory('job', ${job.job_num})">
																삭제
															</button>
														</div>
													</td>
												</form>
											</tr>
										</c:forEach>
									</c:otherwise>
								</c:choose>
							</tbody>
						</table>
					</div>

				</c:if>

				<c:if test="${category_type == 'region'}">

					<div class="category-add-box">
						<h3>
							<i class="bi bi-plus-circle-fill"></i> 지역 카테고리 추가
						</h3>

						<form action="${pageContext.request.contextPath}/admin/adminCategoryAdd.do"
							method="post" class="category-add-form">

							<input type="hidden" name="category_type" value="region">

							<div>
								<label>대분류명</label>
								<input type="text" name="main_name" placeholder="예: 서울">
							</div>

							<div>
								<label>소분류명</label>
								<input type="text" name="detail_name" placeholder="예: 강남구">
							</div>

							<div>
								<label>분류번호</label>
								<input type="number" name="sort" placeholder="예: 1">
							</div>

							<button type="submit">추가</button>
						</form>
					</div>

					<div class="category-list-box">
						<div class="category-list-header">
							<h3>지역 카테고리 목록</h3>
							<span>${regionList.size()}개</span>
						</div>

						<table class="category-table">
							<thead>
								<tr>
									<th class="num-col">번호</th>
									<th>대분류명</th>
									<th>소분류명</th>
									<th class="sort-col">분류번호</th>
									<th class="manage-col">관리</th>
								</tr>
							</thead>

							<tbody>
								<c:choose>
									<c:when test="${empty regionList}">
										<tr>
											<td colspan="5" class="empty-row">등록된 지역 카테고리가 없습니다.</td>
										</tr>
									</c:when>

									<c:otherwise>
										<c:forEach var="region" items="${regionList}">
											<tr>
												<form action="${pageContext.request.contextPath}/admin/adminCategoryUpdate.do"
													method="post">
													<input type="hidden" name="category_type" value="region">
													<input type="hidden" name="target_num" value="${region.region_num}">

													<td>${region.region_num}</td>

													<td>
														<input type="text" name="main_name"
															value="${region.region_name}" class="table-input">
													</td>

													<td>
														<input type="text" name="detail_name"
															value="${region.region_details_name}" class="table-input">
													</td>

													<td>
														<input type="number" name="sort"
															value="${region.region_sort}" class="table-input small">
													</td>

													<td>
														<div class="category-btn-group">
															<button type="submit" class="category-btn edit">
																수정
															</button>

															<button type="button" class="category-btn delete"
																onclick="deleteCategory('region', ${region.region_num})">
																삭제
															</button>
														</div>
													</td>
												</form>
											</tr>
										</c:forEach>
									</c:otherwise>
								</c:choose>
							</tbody>
						</table>
					</div>

				</c:if>

			</section>

		</div>
	</main>

	<jsp:include page="/WEB-INF/views/common/footer.jsp" />

</div>

<script>
function deleteCategory(categoryType, targetNum) {
	if(!confirm('이 카테고리를 삭제하시겠습니까? 이미 사용 중이면 삭제되지 않을 수 있습니다.')) {
		return;
	}

	location.href = '${pageContext.request.contextPath}/admin/adminCategoryDelete.do'
		+ '?category_type=' + categoryType
		+ '&target_num=' + targetNum;
}
</script>

</body>
</html>