// ===== 로그인 상태 시뮬레이션 =====
const USERS = {
  jobseeker: { name: "김구직", role: "JOBSEEKER", id: "jobseeker1" },
  company: { name: "(주)좋은회사", role: "COMPANY", id: "company1" },
  admin: { name: "관리자", role: "ADMIN", id: "admin" },
};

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
  //renderHeader(); // JSP에서 헤더를 랜더링하므로 사용하지 않음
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

    const chatDetailName = modal.querySelector("#chatDetailName");
    const chatDetailPost = modal.querySelector("#chatDetailPost");

    const chatRoomItems = modal.querySelectorAll(".chat-room-item");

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
        }
      });
    });

    chatRoomItems.forEach(function (room) {
      room.addEventListener("click", function () {
        const roomName = room.querySelector(".chat-room-name").innerText;
        const roomPost = room.querySelector(".chat-room-post").innerText;

        chatDetailName.innerText = roomName;
        chatDetailPost.innerText = roomPost;

        chatListWrap.style.display = "none";
        chatDetailWrap.style.display = "block";
      });
    });

    chatBackBtn.addEventListener("click", function () {
      chatDetailWrap.style.display = "none";
      chatListWrap.style.display = "block";
    });
  });

  document.addEventListener("click", function () {
    modals.forEach(function (modal) {
      modal.classList.remove("active");
    });
  });

});

