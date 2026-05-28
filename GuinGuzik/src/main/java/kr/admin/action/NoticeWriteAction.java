package kr.admin.action;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import kr.controller.Action;
import kr.member.dao.MemberDAO;
import kr.notice.dao.NoticeDAO;
import kr.notice.vo.NoticeVO;
import kr.notification.action.NotificationDAO;
import kr.notification.action.NotificationSocket;
import kr.notification.action.NotificationVO;

public class NoticeWriteAction implements Action {

	@Override
	public String execute(HttpServletRequest request,
			HttpServletResponse response) throws Exception {

		request.setCharacterEncoding("utf-8");

		NoticeVO notice = new NoticeVO();

		// 임시 관리자 번호
		notice.setAdmin_num(1);

		notice.setNt_title(request.getParameter("nt_title"));
		notice.setNt_content(request.getParameter("nt_content"));

		NoticeDAO dao = NoticeDAO.getInstance();

		// 공지 등록
		dao.insertNotice(notice);

		// 공지사항 등록 알림 - 구직자/기업 전체 발송
		NotificationDAO notiDAO = NotificationDAO.getInstance();
		MemberDAO memberDAO = MemberDAO.getInstance();

		List<Integer> users = memberDAO.getNotificationTargetUsers();

		for(int receiverNum : users) {
			NotificationVO noti = new NotificationVO();

			noti.setReceiver_num(receiverNum);
			noti.setReceiver_type("USER");
			noti.setSender_num(0);
			noti.setNoti_type("NOTICE_CREATED");
			noti.setNoti_title("새 공지사항이 등록되었습니다.");
			noti.setNoti_content("'" + notice.getNt_title() + "' 공지사항이 등록되었습니다.");
			noti.setTarget_type("NOTICE");
			noti.setTarget_num(0);
			noti.setTarget_url("/notice/noticeList.do");
			noti.setImportance("MID");

			notiDAO.insertNotification(noti);
			NotificationSocket.sendNotification(receiverNum);
		}

		return "redirect:/admin/noticeManage.do";
	}
}