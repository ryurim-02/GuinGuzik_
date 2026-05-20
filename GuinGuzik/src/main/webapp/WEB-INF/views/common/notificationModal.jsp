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
  </div>

  <!-- 채팅 탭 -->
  <div class="notification-content" id="chatContent">

    <!-- 채팅방 목록 -->
    <div class="chat-list-wrap" id="chatListWrap">
      <div class="chat-empty">
        채팅 내역이 없습니다.
      </div>
    </div>

    <!-- 채팅 상세 -->
    <div class="chat-detail-wrap" id="chatDetailWrap">

      <div class="chat-detail-header">
        <button type="button" class="chat-back-btn" id="chatBackBtn">
          ←
        </button>

        <div class="chat-detail-title-box">
          <div class="chat-detail-name" id="chatDetailName"></div>
          <div class="chat-detail-post" id="chatDetailPost"></div>
        </div>
      </div>

      <div class="chat-message-area" id="chatMessageArea"></div>

      <div class="chat-input-area">
        <input type="text" id="chatInput" placeholder="메시지를 입력하세요.">
        <button type="button" id="chatSendBtn">전송</button>
      </div>

    </div>

  </div>

</div>