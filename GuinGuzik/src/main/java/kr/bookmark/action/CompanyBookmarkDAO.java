package kr.bookmark.action;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
 
import kr.util.DBUtil;

public class CompanyBookmarkDAO {
	
	private static CompanyBookmarkDAO instance = new CompanyBookmarkDAO();
    public static CompanyBookmarkDAO getInstance() { return instance; }
    private CompanyBookmarkDAO() {}
    
 // ── 북마크 여부 체크
    public boolean isBookmarked(long company_num, long user_num) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        boolean result = false;
        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement("""
                SELECT COUNT(*)
                FROM company_bookmark
                WHERE company_num = ?
                AND user_num = ?
                """);
            pstmt.setLong(1, company_num);
            pstmt.setLong(2, user_num);
            rs = pstmt.executeQuery();
            if (rs.next() && rs.getInt(1) > 0) result = true;
        } catch (Exception e) {
            throw new Exception(e);
        } finally {
            DBUtil.executeClose(rs, pstmt, conn);
        }
        return result;
    }
 
    // ── 북마크 추가
    public void insertBookmark(long company_num, long user_num) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement("""
                INSERT INTO company_bookmark (cbm_num, company_num, user_num)
                VALUES (company_bookmark_seq.nextval, ?, ?)
                """);
            pstmt.setLong(1, company_num);
            pstmt.setLong(2, user_num);
            pstmt.executeUpdate();
        } catch (Exception e) {
            throw new Exception(e);
        } finally {
            DBUtil.executeClose(null, pstmt, conn);
        }
    }
 
    // ── 북마크 삭제
    public void deleteBookmark(long company_num, long user_num) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement("""
                DELETE FROM company_bookmark
                WHERE company_num = ?
                AND user_num = ?
                """);
            pstmt.setLong(1, company_num);
            pstmt.setLong(2, user_num);
            pstmt.executeUpdate();
        } catch (Exception e) {
            throw new Exception(e);
        } finally {
            DBUtil.executeClose(null, pstmt, conn);
        }
    }
 
    // ── 토글 (있으면 삭제, 없으면 추가) → true: 추가됨, false: 삭제됨
    public boolean toggleBookmark(long company_num, long user_num) throws Exception {
        if (isBookmarked(company_num, user_num)) {
            deleteBookmark(company_num, user_num);
            return false;
        } else {
            insertBookmark(company_num, user_num);
            return true;
        }
    }
 
    // ── 기업의 북마크한 구직자 수 조회
    public int getBookmarkCount(long company_num) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        int count = 0;
        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement("""
                SELECT COUNT(*)
                FROM company_bookmark
                WHERE company_num = ?
                """);
            pstmt.setLong(1, company_num);
            rs = pstmt.executeQuery();
            if (rs.next()) count = rs.getInt(1);
        } catch (Exception e) {
            throw new Exception(e);
        } finally {
            DBUtil.executeClose(rs, pstmt, conn);
        }
        return count;
    }
 
    // ── 기업의 북마크한 구직자 목록 조회
    public List<CompanyBookmarkVO> getBookmarkList(long company_num) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<CompanyBookmarkVO> list = new ArrayList<>();
        try {
            conn = DBUtil.getConnection();
            pstmt = conn.prepareStatement("""
                SELECT cb.cbm_num, cb.company_num, cb.user_num, cb.cbm_date,
                       ud.user_name, ud.user_email, ud.user_phone
                FROM company_bookmark cb
                JOIN user_detail ud ON cb.user_num = ud.user_num
                WHERE cb.company_num = ?
                ORDER BY cb.cbm_date DESC
                """);
            pstmt.setLong(1, company_num);
            rs = pstmt.executeQuery();
            while (rs.next()) {
                CompanyBookmarkVO vo = new CompanyBookmarkVO();
                vo.setCbm_num(rs.getLong("cbm_num"));
                vo.setCompany_num(rs.getLong("company_num"));
                vo.setUser_num(rs.getLong("user_num"));
                vo.setCbm_date(rs.getDate("cbm_date"));
                vo.setUser_name(rs.getString("user_name"));
                vo.setUser_email(rs.getString("user_email"));
                vo.setUser_phone(rs.getString("user_phone"));
                list.add(vo);
            }
        } catch (Exception e) {
            throw new Exception(e);
        } finally {
            DBUtil.executeClose(rs, pstmt, conn);
        }
        return list;
    }
    
    public String getCompanyName(long company_num) throws Exception {
    	Connection conn = null;
    	PreparedStatement pstmt = null;
    	ResultSet rs = null;
    	String companyName = "기업";

    	String sql = "SELECT COMPANY_NAME FROM COMPANY_PROFILE WHERE COMPANY_NUM=?";

    	try {
    		conn = DBUtil.getConnection();
    		pstmt = conn.prepareStatement(sql);
    		pstmt.setLong(1, company_num);

    		rs = pstmt.executeQuery();

    		if (rs.next()) {
    			companyName = rs.getString("COMPANY_NAME");
    		}
    	} finally {
    		DBUtil.executeClose(rs, pstmt, conn);
    	}

    	return companyName;
    }
}
