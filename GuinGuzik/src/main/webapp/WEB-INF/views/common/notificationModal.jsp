<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<div class="notification-modal" id="notificationModal">

  <!-- 탭 -->
  <div class="notification-tabs">
    <button type="button" class="notification-tab active" data-tab="notice">
      알림
    </button>

    <button type="button" class="notification-tab" data-tab="chat">
      채팅
    </button>
  </div>

  <!-- 알림 탭 -->
  <div class="notification-content active" id="noticeContent">

    <div class="notice-empty">
      아직 도착한 알림이 없습니다.
    </div>

    <!-- 나중에 알림 붙일 때 예시
    <div class="notice-item">
      <div class="notice-icon">📢</div>

      <div class="notice-text">
        <p class="notice-title">이력서 열람</p>
        <p class="notice-desc">잡아따기업에서 회원님의 이력서를 열람했습니다.</p>
      </div>

      <span class="notice-time">방금</span>
    </div>
    -->

  </div>

  <!-- 채팅 탭 -->
  <div class="notification-content" id="chatContent">

    <!-- 채팅방 목록 -->
    <div class="chat-list-wrap" id="chatListWrap">

      <div class="chat-room-item" data-room-id="1">
        <div class="chat-room-info">
          <div class="chat-room-top">
            <span class="chat-room-name">잡아따기업</span>
            <span class="chat-room-time">오후 3:23</span>
          </div>

          <div class="chat-room-post">
            백엔드 개발자 채용
          </div>

          <div class="chat-room-last-msg">
            안녕하세요. 이력서 보고 연락드립니다.
          </div>
        </div>

        <span class="chat-unread-badge">1</span>
      </div>

      <div class="chat-room-item" data-room-id="2">
        <div class="chat-room-info">
          <div class="chat-room-top">
            <span class="chat-room-name">도체그룹</span>
            <span class="chat-room-time">어제</span>
          </div>

          <div class="chat-room-post">
            Java 신입 개발자 모집
          </div>

          <div class="chat-room-last-msg">
            면접 일정 확인 부탁드립니다.
          </div>
        </div>

        <span class="chat-unread-badge">2</span>
      </div>

      <div class="chat-room-item" data-room-id="3">
        <div class="chat-room-info">
          <div class="chat-room-top">
            <span class="chat-room-name">코딩컴퍼니</span>
            <span class="chat-room-time">5월 16일</span>
          </div>

          <div class="chat-room-post">
            웹 개발자 채용공고
          </div>

          <div class="chat-room-last-msg">
            지원해주셔서 감사합니다.
          </div>
        </div>
      </div>

    </div>

    <!-- 채팅 상세 -->
    <div class="chat-detail-wrap" id="chatDetailWrap">

      <div class="chat-detail-header">
        <button type="button" class="chat-back-btn" id="chatBackBtn">
          ←
        </button>

        <div class="chat-detail-title-box">
          <div class="chat-detail-name" id="chatDetailName">
            잡아따기업
          </div>

          <div class="chat-detail-post" id="chatDetailPost">
            백엔드 개발자 채용
          </div>
        </div>
      </div>

      <div class="chat-message-area" id="chatMessageArea">

        <div class="chat-date">
          2026년 5월 17일
        </div>

        <div class="chat-message other">
          <div class="chat-bubble">
            안녕하세요. 이력서 보고 연락드립니다.
          </div>
        </div>

        <div class="chat-message mine">
          <div class="chat-bubble">
            네, 안녕하세요!
          </div>
        </div>

        <div class="chat-message other">
          <div class="chat-bubble">
            면접 가능하신 일정 있으실까요?
          </div>
        </div>

      </div>

      <div class="chat-input-area">
        <input type="text" id="chatInput" placeholder="메시지를 입력하세요.">
        <button type="button" id="chatSendBtn">전송</button>
      </div>

    </div>

  </div>

</div>