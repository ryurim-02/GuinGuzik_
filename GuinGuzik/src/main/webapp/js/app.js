// ===== 로그인 상태 시뮬레이션 =====
const USERS = {
  jobseeker: { name: "김구직", role: "JOBSEEKER", id: "jobseeker1" },
  company: { name: "(주)좋은회사", role: "COMPANY", id: "company1" },
  admin: { name: "관리자", role: "ADMIN", id: "admin" },
};

let chatSocket = null;
let currentRoomNum = null;
let noticeSocket = null;
let notificationSocket = null;
let lastNotificationSource = "notice";

function closeChatSocket() {
  if (chatSocket) {
    chatSocket.close();
    chatSocket = null;
    currentRoomNum = null;
  }
}

/* 헤더 종 뱃지 숫자 변경 */
function updateNotificationBadge(count) {
  const notificationBtns = document.querySelectorAll(".notification-btn");

  notificationBtns.forEach(function (btn) {
    let badge = btn.querySelector(".notification-badge");

    if (Number(count) > 0) {
      if (!badge) {
        badge = document.createElement("span");
        badge.className = "notification-badge";
        btn.appendChild(badge);
      }

      badge.innerText = count;
    } else {
      if (badge) {
        badge.remove();
      }
    }
  });
}
/* 알림 소켓 */
function connectNotificationSocket() {

	if (notificationSocket &&
		notificationSocket.readyState === WebSocket.OPEN) {
		return;
	}

	const userNumInput = document.getElementById("sessionUserNum");

	if (!userNumInput) return;

	const user_num = userNumInput.value;

	if (!user_num) return;

	const protocol = location.protocol === "https:" ? "wss:" : "ws:";

	notificationSocket = new WebSocket(
		protocol + "//" + location.host +
		contextPath +
		"/notificationSocket?user_num=" + user_num
	);

	notificationSocket.onopen = function() {
		console.log("[알림소켓 연결 성공]");
	};

	notificationSocket.onmessage = function(event) {

		const data = JSON.parse(event.data);

		if (data.type === "NOTIFICATION_REFRESH") {
			
			lastNotificationSource = "notice";

			console.log("[실시간 알림 수신]");

			updateNotificationBadge();

			const modal = document.getElementById("notificationModal");

			if (modal) {
				loadNotificationList(modal);
			}

			const notificationBtn = document.getElementById("notificationBtn");

			if (notificationBtn) {
				notificationBtn.classList.remove("has-new-alert");

				void notificationBtn.offsetWidth;

				notificationBtn.classList.add("has-new-alert");
			}
		}
	};

	notificationSocket.onclose = function() {
		console.log("[알림소켓 종료]");
	};
}

/* 안읽은 전체 채팅 수 조회 */
function loadTotalNotificationCount() {
  if (!loginUserNum || Number(loginUserNum) === 0) {
    return;
  }

  fetch(contextPath + "/chat/unreadTotalCount.do")
    .then(function (response) {
      return response.json();
    })
    .then(function (data) {
      if (data.result === "success") {
        updateNotificationBadge(data.total_count);
      }

      if (data.result === "logout") {
        updateNotificationBadge(0);
      }
    })
    .catch(function (error) {
      console.error("알림 뱃지 조회 오류", error);
    });
}

/* 채팅 목록 갱신용 WebSocket */
function connectNoticeSocket(modal) {
  if (!loginUserNum || Number(loginUserNum) === 0) {
    return;
  }

  if (noticeSocket && noticeSocket.readyState === WebSocket.OPEN) {
    return;
  }

  const protocol = location.protocol === "https:" ? "wss://" : "ws://";
  const socketUrl =
    protocol +
    location.host +
    contextPath +
    "/chatNoticeSocket/" +
    loginUserNum;

  noticeSocket = new WebSocket(socketUrl);

  noticeSocket.onmessage = function (event) {
    const data = JSON.parse(event.data);

    if (data.type === "roomUpdate") {
		lastNotificationSource = "chat";	
      loadTotalNotificationCount();

      const chatContent = modal.querySelector("#chatContent");
      const chatListWrap = modal.querySelector("#chatListWrap");
      const chatDetailWrap = modal.querySelector("#chatDetailWrap");

      if (
        chatContent &&
        chatContent.classList.contains("active") &&
        chatListWrap &&
        chatListWrap.style.display === "block" &&
        chatDetailWrap &&
        chatDetailWrap.style.display === "none"
      ) {
        loadChatRoomList(modal);
      }
    }
  };

  noticeSocket.onclose = function () {
    console.log("채팅 목록 알림 WebSocket 종료");
  };

  noticeSocket.onerror = function (error) {
    console.error("채팅 목록 알림 WebSocket 오류", error);
  };
}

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

  loadTotalNotificationCount();

  const firstModal = document.querySelector(".notification-modal");
  if (firstModal) {
    connectNoticeSocket(firstModal);
  }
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
	  
	  const tabs = modal.querySelectorAll(".notification-tab");
	  const noticeContent = modal.querySelector("#noticeContent");
	  const chatContent = modal.querySelector("#chatContent");

	  tabs.forEach(function(tab) {
	  	tab.classList.remove("active");

	  	if (tab.dataset.tab === lastNotificationSource) {
	  		tab.classList.add("active");
	  	}
	  });

	  if (lastNotificationSource === "notice") {
	  	noticeContent.classList.add("active");
	  	chatContent.classList.remove("active");

	  	loadNotificationList(modal);
	  	updateNotificationBadge();
	  }

	  if (lastNotificationSource === "chat") {
	  	chatContent.classList.add("active");
	  	noticeContent.classList.remove("active");

	  	const chatListWrap = modal.querySelector("#chatListWrap");
	  	const chatDetailWrap = modal.querySelector("#chatDetailWrap");

	  	chatListWrap.style.display = "block";
	  	chatDetailWrap.style.display = "none";

	  	loadChatRoomList(modal);
	  	loadTotalNotificationCount();
	  }

      const chatDetailWrap = modal.querySelector("#chatDetailWrap");
      const chatListWrap = modal.querySelector("#chatListWrap");

      if (!modal.classList.contains("active")) {
        closeChatSocket();
        return;
      }

      connectNoticeSocket(modal);
	  connectNotificationSocket();
      loadTotalNotificationCount();
	  loadNotificationList(modal);

      if (
        chatDetailWrap &&
        chatDetailWrap.style.display === "block" &&
        chatDetailWrap.dataset.roomId
      ) {
        const roomNum = chatDetailWrap.dataset.roomId;

        loadChatMessages(modal, roomNum);
        connectChatSocket(modal, roomNum);
        readChatMessages(roomNum);
        return;
      }

      if (chatListWrap && chatListWrap.style.display === "block") {
        loadChatRoomList(modal);
      }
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

			loadNotificationList(modal);
			updateNotificationBadge();
		}

        if (selectedTab === "chat") {
          chatContent.classList.add("active");
          noticeContent.classList.remove("active");

          chatListWrap.style.display = "block";
          chatDetailWrap.style.display = "none";

          loadChatRoomList(modal);
          loadTotalNotificationCount();
        }
      });
    });

    chatBackBtn.addEventListener("click", function () {
      chatDetailWrap.style.display = "none";
      chatListWrap.style.display = "block";

      closeChatSocket();

      loadChatRoomList(modal);
      loadTotalNotificationCount();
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

    closeChatSocket();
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

        const timeDiv = document.createElement("div");
        timeDiv.className = "chat-time";
        timeDiv.innerText = message.send_time || "";

        const unreadDiv = document.createElement("div");
        unreadDiv.className = "chat-read-count";

        if (
          Number(message.sender_num) === Number(loginUserNum) &&
          Number(message.unread_count) > 0
        ) {
          unreadDiv.innerText = "1";
        }

        if (Number(message.sender_num) === Number(loginUserNum)) {
          const sideDiv = document.createElement("div");
          sideDiv.className = "chat-side-info";

          sideDiv.appendChild(unreadDiv);
          sideDiv.appendChild(timeDiv);

          messageDiv.appendChild(sideDiv);
          messageDiv.appendChild(bubbleDiv);
        } else {
          const sideDiv = document.createElement("div");
          sideDiv.className = "chat-side-info";

          sideDiv.appendChild(timeDiv);

          messageDiv.appendChild(bubbleDiv);
          messageDiv.appendChild(sideDiv);
        }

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

        let unreadBadge = "";

        if (Number(room.unread_count) > 0) {
          unreadBadge =
            '<span class="chat-unread-badge">' +
            room.unread_count +
            "</span>";
        }

        roomDiv.innerHTML =
          '<div class="chat-room-info">' +

            '<div class="chat-room-name">' +
              escapeHtml(room.name) +
            "</div>" +

            '<div class="chat-room-post">' +
              escapeHtml(room.post_title || "") +
            "</div>" +

            '<div class="chat-room-last-msg">' +
              escapeHtml(room.last_message || "아직 메시지가 없습니다.") +
            "</div>" +

          "</div>" +

          '<div class="chat-room-side">' +
            '<div class="chat-room-time">' +
              escapeHtml(room.last_send_time || "") +
            "</div>" +
            unreadBadge +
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
          readChatMessages(room.room_num);
        });

        chatListWrap.appendChild(roomDiv);
      });

      loadTotalNotificationCount();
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

    if (message.type === "read") {
      document
        .querySelectorAll(".chat-message.mine .chat-read-count")
        .forEach(function (el) {
          el.innerText = "";
        });

      loadChatRoomList(modal);
      loadTotalNotificationCount();
      return;
    }

    const messageDiv = document.createElement("div");

    if (Number(message.sender_num) === Number(loginUserNum)) {
      messageDiv.className = "chat-message mine";
    } else {
      messageDiv.className = "chat-message other";
    }

    const bubbleDiv = document.createElement("div");
    bubbleDiv.className = "chat-bubble";
    bubbleDiv.innerText = message.msg_content;

    const timeDiv = document.createElement("div");
    timeDiv.className = "chat-time";
    timeDiv.innerText = message.send_time || "";

    const unreadDiv = document.createElement("div");
    unreadDiv.className = "chat-read-count";

    if (
      Number(message.sender_num) === Number(loginUserNum) &&
      Number(message.unread_count) > 0
    ) {
      unreadDiv.innerText = "1";
    }

    const sideDiv = document.createElement("div");
    sideDiv.className = "chat-side-info";

    if (Number(message.sender_num) === Number(loginUserNum)) {
      sideDiv.appendChild(unreadDiv);
      sideDiv.appendChild(timeDiv);

      messageDiv.appendChild(sideDiv);
      messageDiv.appendChild(bubbleDiv);
    } else {
      sideDiv.appendChild(timeDiv);

      messageDiv.appendChild(bubbleDiv);
      messageDiv.appendChild(sideDiv);
    }

    chatMessageArea.appendChild(messageDiv);

    chatMessageArea.scrollTop = chatMessageArea.scrollHeight;

    if (Number(message.sender_num) !== Number(loginUserNum)) {
      readChatMessages(roomNum);
    }

    loadChatRoomList(modal);
    loadTotalNotificationCount();
  };

  chatSocket.onclose = function () {
    console.log("채팅 WebSocket 연결 종료");
  };

  chatSocket.onerror = function (error) {
    console.error("채팅 WebSocket 오류", error);
  };
}

/* 채팅 메시지 읽음 처리 */
function readChatMessages(roomNum) {
  fetch(contextPath + "/chat/read.do", {
    method: "POST",
    headers: {
      "Content-Type": "application/x-www-form-urlencoded; charset=UTF-8",
    },
    body: "room_num=" + encodeURIComponent(roomNum),
  })
    .then(function () {
      loadTotalNotificationCount();
    })
    .catch(function (error) {
      console.error(error);
    });
}

let previousNotificationCount = 0;

function updateNotificationBadge() {
	fetch(contextPath + "/notification/count.do")
		.then(response => response.json())
		.then(data => {
			const badge = document.getElementById("notificationBadge");
			if (!badge) return;

			const count = Number(data.count);

			if (data.result === "success" && count > 0) {
				badge.textContent = count;
				badge.style.display = "flex";

				if (count > previousNotificationCount) {
					const notificationBtn = document.getElementById("notificationBtn");

					if (notificationBtn) {
						notificationBtn.classList.remove("has-new-alert");
						void notificationBtn.offsetWidth;
						notificationBtn.classList.add("has-new-alert");
					}
				}

				previousNotificationCount = count;
			} else {
				badge.textContent = "0";
				badge.style.display = "none";
				previousNotificationCount = 0;
			}
		})
		.catch(error => {
			console.log("알림 뱃지 조회 오류:", error);
		});
}

function loadNotificationList(modal) {
	const noticeContent = modal.querySelector("#noticeContent");
	if (!noticeContent) return;

	fetch(contextPath + "/notification/list.do")
		.then(response => response.json())
		.then(data => {
			if (data.result === "logout") {
				noticeContent.innerHTML = `
					<div class="notice-empty">로그인 후 이용 가능합니다.</div>
				`;
				return;
			}

			if (data.result !== "success" || !data.list || data.list.length === 0) {
				noticeContent.innerHTML = `
					<div class="notice-empty">아직 도착한 알림이 없습니다.</div>
				`;
				return;
			}

			let html = "";

			data.list.forEach(function(noti) {
				const unreadClass = noti.is_read === "N" ? " unread" : "";
				
				let icon = "🔔";

				switch(noti.noti_type) {
					case "PROFILE_BOOKMARK":
						icon = "⭐";
						break;

					case "JOB_APPLY":
						icon = "📄";
						break;

					case "COMPANY_APPROVED":
						icon = "✅";
						break;

					case "INQUIRY_ANSWER":
						icon = "💬";
						break;

					case "REPORT_RESULT":
						icon = "🚨";
						break;
					
					case "COMPANY_REJECTED":
						icon = "❌";
						break;

					case "COMPANY_UPDATE_APPROVED":
						icon = "✅";
						break;

					case "COMPANY_UPDATE_REJECTED":
						icon = "❌";
						break;
					
					case "ADMIN_COMPANY_APPROVAL_REQUEST":
						icon = "🏢";
						break;
					
					case "ADMIN_INQUIRY":
						icon = "💬";
						break;
						
					case "ADMIN_JOB_REPORT":
						icon = "🚨";
						break;
						
					case "RESUME_VIEW":
						icon = "👀";
						break;
						
					case "NOTICE_CREATED":
						icon = "📢";
						break;
				}

				html += `
					<div class="notice-item${unreadClass}"
						 data-noti-num="${noti.noti_num}"
						 data-target-url="${noti.target_url || ''}">
						 
						<div class="notice-body">
							<div class="notice-title">
								<span class="notice-icon">${icon}</span>
								${noti.noti_title}
							</div>

							<div class="notice-content-text">
								${noti.noti_content || ''}
							</div>
						</div>

						<div class="notice-date">${noti.created_at || ''}</div>
					</div>
				`;
			});

			noticeContent.innerHTML = html;
			
			noticeContent.querySelectorAll(".notice-item").forEach(function(item) {
				item.addEventListener("click", function() {
					const notiNum = this.dataset.notiNum;
					const targetUrl = this.dataset.targetUrl;

					fetch(contextPath + "/notification/read.do", {
						method: "POST",
						headers: {
							"Content-Type": "application/x-www-form-urlencoded"
						},
						body: "noti_num=" + encodeURIComponent(notiNum)
					})
					.then(response => response.json())
					.then(data => {
						if (data.result === "success") {
							updateNotificationBadge();

							if (targetUrl && targetUrl !== "null") {
								location.href = contextPath + targetUrl;
							}
						}
					})
					.catch(error => {
						console.log("알림 읽음 처리 오류:", error);
					});
				});
			});
		})
		.catch(error => {
			console.log("알림 목록 조회 오류:", error);
		});
}

window.addEventListener("load", function() {

	updateNotificationBadge();

	connectNotificationSocket();

	const modal = document.getElementById("notificationModal");

	if (modal) {
		loadNotificationList(modal);
	}
});