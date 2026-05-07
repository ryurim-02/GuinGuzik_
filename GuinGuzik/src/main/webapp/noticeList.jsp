<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>공지사항</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/RR.css">
</head>
<body>

<div class="page-main">

    <!-- 상단 메뉴 -->
    <header class="header">
        <div class="logo">잡아따</div>

        <nav class="nav">
            <a href="#">채용공고</a>
            <a href="#">1:1 문의</a>
            <a href="#" class="active">공지사항</a>
        </nav>

        <div class="user-menu">
    		<button class="login-btn">로그인</button>
    		<button class="join-btn">회원가입</button>
		</div>
    </header>

    <main class="content">

        <h2 class="page-title">📢 공지사항</h2>

        <div class="notice-search-box">
            <input type="text" placeholder="검색어를 입력하세요">
            <button>검색</button>
        </div>

        <!-- 공지사항 테이블 -->
        <table class="notice-table">
            <thead>
                <tr>
                    <th>번호</th>
                    <th>제목</th>
                    <th>작성일</th>
                    <th>조회수</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>5</td>
                    <td class="title">잡아따 서비스 점검 안내</td>
                    <td>2026.04.25</td>
                    <td>120</td>
                </tr>
                <tr>
                    <td>4</td>
                    <td class="title">이력서 열람 정책 변경 안내</td>
                    <td>2026.04.23</td>
                    <td>98</td>
                </tr>
                <tr>
                    <td>3</td>
                    <td class="title">기업회원 이용 안내</td>
                    <td>2026.04.22</td>
                    <td>76</td>
                </tr>
                <tr>
                    <td>2</td>
                    <td class="title">채용공고 등록 가이드</td>
                    <td>2026.04.20</td>
                    <td>64</td>
                </tr>
                <tr>
                    <td>1</td>
                    <td class="title">잡아따 오픈 안내</td>
                    <td>2026.04.18</td>
                    <td>150</td>
                </tr>
            </tbody>
        </table>

        <div class="pagination">
            <button>&lt;</button>
            <button class="active-page">1</button>
            <button>&gt;</button>
        </div>

    </main>

    <footer class="footer">
        <div>
            <strong>잡아따</strong><br>
            구직자와 기업을 연결하는 채용 플랫폼
        </div>
        <div>이용약관&nbsp;&nbsp;&nbsp; 개인정보처리방침&nbsp;&nbsp;&nbsp; 고객센터</div>
        <div>© 2026 잡아따(JobAdda). All Rights Reserved.</div>
    </footer>

</div>

</body>
</html>