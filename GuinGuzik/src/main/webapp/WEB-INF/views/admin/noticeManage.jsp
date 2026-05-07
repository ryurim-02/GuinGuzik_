<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>관리자 공지사항 관리</title>
</head>
<body>

	<h2>관리자 공지사항 관리 페이지</h2>

	<table border="1">
		<tr>
			<th>번호</th>
			<th>제목</th>
			<th>작성일</th>
			<th>조회수</th>
		</tr>
		<tr>
			<td>3</td>
			<td>
				<a href="${pageContext.request.contextPath}/admin/noticeDetail.do">
					[공지] 잡아따 서비스 오픈 안내
				</a>
			</td>
			<td>2026.04.20</td>
			<td>152</td>
		</tr>
		<tr>
			<td>2</td>
			<td>
				<a href="${pageContext.request.contextPath}/admin/noticeDetail.do">
					[공지] 개인정보 처리방침 안내
				</a>
			</td>
			<td>2026.04.20</td>
			<td>91</td>
		</tr>
		<tr>
			<td>1</td>
			<td>
				<a href="${pageContext.request.contextPath}/admin/noticeDetail.do">
					[안내] 기업회원 가입 절차 안내
				</a>
			</td>
			<td>2026.04.19</td>
			<td>76</td>
		</tr>
	</table>

	<br>

	<a href="${pageContext.request.contextPath}/admin/adminMain.do">관리자 메인</a>

</body>
</html>