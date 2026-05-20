// ===== 로그인 상태 시뮬레이션 =====
const USERS = {
  jobseeker: { name: "김구직", role: "JOBSEEKER", id: "jobseeker1" },
  company: { name: "(주)좋은회사", role: "COMPANY", id: "company1" },
  admin: { name: "관리자", role: "ADMIN", id: "admin" },
};

let chatSocket = null;
let currentRoomNum = null;

function getLoginUser() {
  const data = localStorage.getItem("loginUser");
  return data ? JSON.parse(data) : null;
}

function setLoginUser(user) {
  localStorage.setItem("loginUser", JSON.stringify(user));
}

function logout() {
  localStorage.removeItem("loginUser");
  location.href = "index.html";
}

// ===== 헤더 렌더링 =====
function renderHeader() {
  const user = getLoginUser();
  const nav = document.querySelector(".user-menu");
  if (!nav) return;

  if (!user) {
    nav.innerHTML = `
            <a href="login.html" class="btn btn-outline">로그인</a>
            <a href="signup.html" class="btn btn-primary">회원가입</a>
        `;
  } else {
    let links = `<span style="font-weight:600">${user.name}님</span>`;
    if (user.role === "JOBSEEKER") {
      links += `
                <a href="mypage.html" class="btn btn-outline btn-sm">마이페이지</a>
                <button class="btn-icon" onclick="location.href='notification.html'" title="알림">🔔<span class="noti-badge">3</span></button>
            `;
    } else if (user.role === "COMPANY") {
      links += `
                <a href="company-mypage.html" class="btn btn-outline btn-sm">기업관리</a>
                <button class="btn-icon" onclick="location.href='company-notification.html'" title="알림">🔔<span class="noti-badge">5</span></button>
            `;
    } else if (user.role === "ADMIN") {
      links += `<a href="admin-dashboard.html" class="btn btn-outline btn-sm">관리자</a>`;
    }
    links += `<a href="#" class="btn btn-secondary btn-sm" onclick="logout()">로그아웃</a>`;
    nav.innerHTML = links;
  }
}

// ===== 탭 기능 =====
function initTabs() {
  document.querySelectorAll(".tab-btn").forEach((btn) => {
    btn.addEventListener("click", function () {
      const group = this.closest(".tabs").parentElement;
      group
        .querySelectorAll(".tab-btn")
        .forEach((b) => b.classList.remove("active"));
      group
        .querySelectorAll(".tab-content")
        .forEach((c) => c.classList.remove("active"));
      this.classList.add("active");
      const target = group.querySelector("#" + this.dataset.tab);
      if (target) target.classList.add("active");
    });
  });
}

// ===== 모달 =====
function openModal(id) {
  document.getElementById(id).classList.add("active");
}

function closeModal(id) {
  document.getElementById(id).classList.remove("active");
}

// ===== 간단 Alert =====
function showAlert(msg, redirect) {
  alert(msg);
  if (redirect) location.href = redirect;
}

// ===== 페이지 로드 =====
document.addEventListener("DOMContentLoaded", function () {
  // renderHeader(); // JSP에서 헤더를 렌더링하므로 사용하지 않음
  initTabs();
});

/* =========================
   헤더 알림/채팅 기능
   - 알림 모달 열기
   - 탭 전환
   - 채팅방 상세 전환
========================= */

document.addEventListener("DOMContentLoaded", function () {
  const notificationBtns = document.querySelectorAll(".notification-btn");

  notificationBtns.forEach(function (btn) {
    btn.addEventListener("click", function (e) {
      e.stopPropagation();

      const wrap = btn.closest(".notification-wrap");
      const modal = wrap.querySelector(".notification-modal");

      modal.classList.toggle("active");
    });
  });

  const modals = document.querySelectorAll(".notification-modal");

  modals.forEach(function (modal) {
    modal.addEventListener("click", function (e) {
      e.stopPropagation();
    });

    const tabs = modal.querySelectorAll(".notification-tab");
    const noticeContent = modal.querySelector("#noticeContent");
    const chatContent = modal.querySelector("#chatContent");

    const chatListWrap = modal.querySelector("#chatListWrap");
    const chatDetailWrap = modal.querySelector("#chatDetailWrap");
    const chatBackBtn = modal.querySelector("#chatBackBtn");

    const chatInput = modal.querySelector("#chatInput");
    const chatSendBtn = modal.querySelector("#chatSendBtn");

    tabs.forEach(function (tab) {
      tab.addEventListener("click", function () {
        tabs.forEach(function (item) {
          item.classList.remove("active");
        });

        tab.classList.add("active");

        const selectedTab = tab.dataset.tab;

        if (selectedTab === "notice") {
          noticeContent.classList.add("active");
          chatContent.classList.remove("active");
        }

        if (selectedTab === "chat") {
          chatContent.classList.add("active");
          noticeContent.classList.remove("active");

          chatListWrap.style.display = "block";
          chatDetailWrap.style.display = "none";

          loadChatRoomList(modal);
        }
      });
    });

    chatBackBtn.addEventListener("click", function () {
      chatDetailWrap.style.display = "none";
      chatListWrap.style.display = "block";

      loadChatRoomList(modal);
    });

    chatSendBtn.addEventListener("click", function () {
      sendChatMessage(modal);
    });

    chatInput.addEventListener("keydown", function (e) {
      if (e.key === "Enter") {
        sendChatMessage(modal);
      }
    });
  });

  document.addEventListener("click", function () {
    modals.forEach(function (modal) {
      modal.classList.remove("active");
    });
  });
});

/* 채팅 메시지 목록 불러오기 */
function loadChatMessages(modal, roomNum) {
  const chatMessageArea = modal.querySelector("#chatMessageArea");

  chatMessageArea.innerHTML = "";

  fetch(contextPath + "/chat/messageList.do?room_num=" + roomNum)
    .then(function (response) {
      return response.json();
    })
    .then(function (data) {
      if (data.result !== "success") {
        alert("채팅 메시지를 불러오지 못했습니다.");
        return;
      }

      if (data.messages.length === 0) {
        chatMessageArea.innerHTML =
          '<div class="chat-date">아직 메시지가 없습니다.</div>';
        return;
      }

      data.messages.forEach(function (message) {
        const messageDiv = document.createElement("div");

        if (Number(message.sender_num) === Number(loginUserNum)) {
          messageDiv.className = "chat-message mine";
        } else {
          messageDiv.className = "chat-message other";
        }

        const bubbleDiv = document.createElement("div");
        bubbleDiv.className = "chat-bubble";
        bubbleDiv.innerText = message.msg_content;

        messageDiv.appendChild(bubbleDiv);
        chatMessageArea.appendChild(messageDiv);
      });

      chatMessageArea.scrollTop = chatMessageArea.scrollHeight;
    })
    .catch(function (error) {
      console.error(error);
      alert("채팅 메시지 조회 중 오류가 발생했습니다.");
    });
}

/* 채팅 메시지 전송 - WebSocket */
function sendChatMessage(modal) {
  const chatDetailWrap = modal.querySelector("#chatDetailWrap");
  const chatInput = modal.querySelector("#chatInput");

  const roomNum = chatDetailWrap.dataset.roomId;
  const msgContent = chatInput.value.trim();

  if (!roomNum) {
    alert("채팅방 정보가 없습니다.");
    return;
  }

  if (msgContent.length === 0) {
    return;
  }

  if (!chatSocket || chatSocket.readyState !== WebSocket.OPEN) {
    alert("채팅 서버와 연결되지 않았습니다.");
    return;
  }

  const message = {
    sender_num: Number(loginUserNum),
    msg_content: msgContent
  };

  chatSocket.send(JSON.stringify(message));

  chatInput.value = "";
}

/* 채팅방 목록 불러오기 */
function loadChatRoomList(modal) {
  const chatListWrap = modal.querySelector("#chatListWrap");

  fetch(contextPath + "/chat/roomList.do")
    .then(function (response) {
      return response.json();
    })
    .then(function (data) {
      if (data.result !== "success") {
        alert("채팅방 목록을 불러오지 못했습니다.");
        return;
      }

      chatListWrap.innerHTML = "";

      if (data.rooms.length === 0) {
        chatListWrap.innerHTML =
          '<div class="chat-empty">채팅 내역이 없습니다.</div>';
        return;
      }

      data.rooms.forEach(function (room) {
        const roomDiv = document.createElement("div");
        roomDiv.className = "chat-room-item";
        roomDiv.dataset.roomId = room.room_num;

        roomDiv.innerHTML =
          '<div class="chat-room-info">' +
          '<div class="chat-room-top">' +
          '<span class="chat-room-name">' +
          escapeHtml(room.name) +
          "</span>" +
          "</div>" +
          '<div class="chat-room-post">' +
          escapeHtml(room.post_title) +
          "</div>" +
          '<div class="chat-room-last-msg">' +
          escapeHtml(room.last_message || "아직 메시지가 없습니다.") +
          "</div>" +
          "</div>";

        roomDiv.addEventListener("click", function () {
          const chatDetailName = modal.querySelector("#chatDetailName");
          const chatDetailPost = modal.querySelector("#chatDetailPost");
          const chatDetailWrap = modal.querySelector("#chatDetailWrap");

          chatDetailWrap.dataset.roomId = room.room_num;

          chatDetailName.innerText = room.name;
          chatDetailPost.innerText = room.post_title;

          chatListWrap.style.display = "none";
          chatDetailWrap.style.display = "block";

          loadChatMessages(modal, room.room_num);
		  connectChatSocket(modal, room.room_num);
        });

        chatListWrap.appendChild(roomDiv);
      });
    })
    .catch(function (error) {
      console.error(error);
      alert("채팅방 목록 조회 중 오류가 발생했습니다.");
    });
}

/* HTML 특수문자 처리 */
function escapeHtml(value) {
  if (value == null) return "";

  return String(value)
    .replaceAll("&", "&amp;")
    .replaceAll("<", "&lt;")
    .replaceAll(">", "&gt;")
    .replaceAll('"', "&quot;")
    .replaceAll("'", "&#039;");
}
/* 채팅 WebSocket 연결 */
function connectChatSocket(modal, roomNum) {
  const chatMessageArea = modal.querySelector("#chatMessageArea");

  if (chatSocket && currentRoomNum === roomNum && chatSocket.readyState === WebSocket.OPEN) {
    return;
  }

  if (chatSocket) {
    chatSocket.close();
  }

  currentRoomNum = roomNum;

  const protocol = location.protocol === "https:" ? "wss://" : "ws://";
  const socketUrl =
    protocol +
    location.host +
    contextPath +
    "/chatSocket/" +
    roomNum;

  chatSocket = new WebSocket(socketUrl);

  chatSocket.onopen = function () {
    console.log("채팅 WebSocket 연결 성공 roomNum =", roomNum);
  };

  chatSocket.onmessage = function (event) {
    const message = JSON.parse(event.data);

    const messageDiv = document.createElement("div");

    if (Number(message.sender_num) === Number(loginUserNum)) {
      messageDiv.className = "chat-message mine";
    } else {
      messageDiv.className = "chat-message other";
    }

    const bubbleDiv = document.createElement("div");
    bubbleDiv.className = "chat-bubble";
    bubbleDiv.innerText = message.msg_content;

    messageDiv.appendChild(bubbleDiv);
    chatMessageArea.appendChild(messageDiv);

    chatMessageArea.scrollTop = chatMessageArea.scrollHeight;
  };

  chatSocket.onclose = function () {
    console.log("채팅 WebSocket 연결 종료");
  };

  chatSocket.onerror = function (error) {
    console.error("채팅 WebSocket 오류", error);
  };
}