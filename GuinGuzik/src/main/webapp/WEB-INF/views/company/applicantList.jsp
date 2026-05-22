<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>잡아따 - 기업 마이페이지</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/MY.css">
</head>
<body>
<jsp:include page="/WEB-INF/views/common/header.jsp" />

<div class="page-wrap">
	<c:set var="menu" value="joblist" scope="request"/>
	<jsp:include page="companySidebar.jsp" />

	<!-- 메인 콘텐츠 -->
	<div class="content-area">

		<!-- 헤더 -->
		<div class="myjob-header">
			<div class="myjob-title">
				<i class="bi bi-clipboard2-check"></i>
				내 공고 관리
			</div>
		</div>

		<!-- 테이블 -->
		<div class="myjob-table-wrap">
			<table class="myjob-table">
				<thead>
					<tr>
						<th>이름</th>
						<th>지원일</th>
						<th>상태</th>
						<th>이력서</th>
						<th>북마크</th>
						<th>채팅</th>
						<th>상태변경</th>
					</tr>
				</thead>
				<tbody>
					<c:choose>
						<c:when test="${empty list}">
							<tr>
								<td colspan="6" class="empty-cell">
									<i class="bi bi-inbox"></i>
									현재 지원자가 없습니다.
								</td>
							</tr>
						</c:when>
						<c:otherwise>

						</c:otherwise>
					</c:choose>
				</tbody>
			</table>
		</div>

		<%-- 페이지네이션 --%>
		<c:if test="${totalPage > 1}">
		<div class="myjob-pagination">
			<c:if test="${page > 1}">
				<a href="?page=${page - 1}"><i class="bi bi-chevron-left"></i></a>
			</c:if>
			<c:forEach begin="1" end="${totalPage}" var="p">
				<c:choose>
					<c:when test="${p == page}"><span>${p}</span></c:when>
					<c:otherwise><a href="?page=${p}">${p}</a></c:otherwise>
				</c:choose>
			</c:forEach>
			<c:if test="${page < totalPage}">
				<a href="?page=${page + 1}"><i class="bi bi-chevron-right"></i></a>
			</c:if>
		</div>
		</c:if>

	</div><%-- /content-area --%>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp" />

<!-- 상태 변경 hidden form -->
<form id="statusForm"
	  action="${pageContext.request.contextPath}/company/jobStatusChange.do"
	  method="post">
	<input type="hidden" name="post_num" id="statusPostNum">
	<input type="hidden" name="action"   id="statusAction">
</form>


</body>
</html>
