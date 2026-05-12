package kr.notice.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import kr.notice.vo.NoticeVO;
import kr.util.DBUtil;

public class NoticeDAO {
	private static NoticeDAO instance = new NoticeDAO();

	public static NoticeDAO getInstance() {
		return instance;
	}

	private NoticeDAO() {}

	// 공지사항 등록
	public void insertNotice(NoticeVO notice) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		String sql = null;

		try {
			conn = DBUtil.getConnection();

			sql = "INSERT INTO notice (nt_no, admin_num, nt_title, nt_content, nt_created_at) "
				+ "VALUES (notice_seq.nextval, ?, ?, ?, SYSDATE)";

			pstmt = conn.prepareStatement(sql);
			pstmt.setInt(1, notice.getAdmin_num());
			pstmt.setString(2, notice.getNt_title());
			pstmt.setString(3, notice.getNt_content());

			pstmt.executeUpdate();
		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}

	// 공지사항 목록
	public List<NoticeVO> getListNotice(String keyfield, String keyword) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		List<NoticeVO> list = null;
		String sql = null;
		int cnt = 0;
		boolean isSearch = false;

		try {
			conn = DBUtil.getConnection();

			sql = "SELECT * FROM notice";

			if (keyword != null && !"".equals(keyword.trim())) {
				if ("1".equals(keyfield)) {
					sql += " WHERE nt_title LIKE ?";
					isSearch = true;
				} else if ("2".equals(keyfield)) {
					sql += " WHERE nt_content LIKE ?";
					isSearch = true;
				}
			}

			sql += " ORDER BY nt_no DESC";

			pstmt = conn.prepareStatement(sql);

			if (isSearch) {
				pstmt.setString(++cnt, "%" + keyword.trim() + "%");
			}

			rs = pstmt.executeQuery();

			list = new ArrayList<NoticeVO>();

			while (rs.next()) {
				NoticeVO notice = new NoticeVO();
				notice.setNt_no(rs.getInt("nt_no"));
				notice.setAdmin_num(rs.getInt("admin_num"));
				notice.setNt_title(rs.getString("nt_title"));
				notice.setNt_content(rs.getString("nt_content"));
				notice.setNt_created_at(rs.getDate("nt_created_at"));

				list.add(notice);
			}
		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return list;
	}

	// 공지사항 상세
	public NoticeVO getNotice(int nt_no) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		NoticeVO notice = null;
		String sql = null;

		try {
			conn = DBUtil.getConnection();

			sql = "SELECT * FROM notice WHERE nt_no=?";

			pstmt = conn.prepareStatement(sql);
			pstmt.setInt(1, nt_no);

			rs = pstmt.executeQuery();

			if (rs.next()) {
				notice = new NoticeVO();
				notice.setNt_no(rs.getInt("nt_no"));
				notice.setAdmin_num(rs.getInt("admin_num"));
				notice.setNt_title(rs.getString("nt_title"));
				notice.setNt_content(rs.getString("nt_content"));
				notice.setNt_created_at(rs.getDate("nt_created_at"));
			}
		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}

		return notice;
	}

	// 공지사항 수정
	public void updateNotice(NoticeVO notice) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		String sql = null;

		try {
			conn = DBUtil.getConnection();

			sql = "UPDATE notice SET nt_title=?, nt_content=? WHERE nt_no=?";

			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, notice.getNt_title());
			pstmt.setString(2, notice.getNt_content());
			pstmt.setInt(3, notice.getNt_no());

			pstmt.executeUpdate();
		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}

	// 공지사항 삭제
	public void deleteNotice(int nt_no) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		String sql = null;

		try {
			conn = DBUtil.getConnection();

			sql = "DELETE FROM notice WHERE nt_no=?";

			pstmt = conn.prepareStatement(sql);
			pstmt.setInt(1, nt_no);

			pstmt.executeUpdate();
		} catch (Exception e) {
			throw new Exception(e);
		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}
}