package kr.member.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import kr.util.DBUtil;

public class UserSearchDAO {

    private static UserSearchDAO instance = new UserSearchDAO();
    public static UserSearchDAO getInstance() { return instance; }
    private UserSearchDAO() {}

    // ── 구직자 수 조회
    public int getUserSearchCount(int job_num, int region_num, String keyword) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        int count = 0;
        int cnt = 0;
        String sub_sql = "";

        try {
            conn = DBUtil.getConnection();

            if (job_num > 0) {
                sub_sql += " AND ud.job_num = ?";
            }
            if (region_num > 0) {
                sub_sql += " AND ud.region_num = ?";
            }
            if (keyword != null && !keyword.trim().isEmpty()) {
                sub_sql += " AND ud.user_name LIKE '%' || ? || '%'";
            }

            String sql = """
            	    SELECT COUNT(*)
            	    FROM user_detail ud
            	    JOIN user_account ua ON ud.user_num = ua.user_num
            	    WHERE ua.user_auth = 2
            	    AND ua.stop_type = 0
            	    """ + sub_sql;

            pstmt = conn.prepareStatement(sql);
            if (job_num > 0)    pstmt.setInt(++cnt, job_num);
            if (region_num > 0) pstmt.setInt(++cnt, region_num);
            if (keyword != null && !keyword.trim().isEmpty()) {
                pstmt.setString(++cnt, keyword.trim());
            }

            rs = pstmt.executeQuery();
            if (rs.next()) count = rs.getInt(1);

        } catch (Exception e) {
            throw new Exception(e);
        } finally {
            DBUtil.executeClose(rs, pstmt, conn);
        }
        return count;
    }

    // ── 구직자 목록 조회 (페이징 + 북마크 여부 포함)
    public List<UserSearchVO> getUserSearchList(int start, int end,
            int job_num, int region_num, String keyword, long company_num) throws Exception {

        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<UserSearchVO> list = new ArrayList<>();
        int cnt = 0;
        String sub_sql = "";

        try {
            conn = DBUtil.getConnection();

            if (job_num > 0) {
                sub_sql += " AND ud.job_num = ?";
            }
            if (region_num > 0) {
                sub_sql += " AND ud.region_num = ?";
            }
            if (keyword != null && !keyword.trim().isEmpty()) {
                sub_sql += " AND ud.user_name LIKE '%' || ? || '%'";
            }

            String sql = """
            	    SELECT ud.user_num, ud.user_name, ud.user_email, ud.user_phone,
            	           jc.job_details_name,
            	           rc.region_details_name,
            	           CASE WHEN cb.cbm_num IS NOT NULL THEN 'Y' ELSE 'N' END AS is_bookmarked
            	    FROM user_detail ud
            	    JOIN user_account ua         ON ud.user_num    = ua.user_num
            	    LEFT JOIN job_category jc    ON ud.job_num     = jc.job_num
            	    LEFT JOIN region_category rc ON ud.region_num  = rc.region_num
            	    LEFT JOIN company_bookmark cb
            	           ON cb.user_num    = ud.user_num
            	          AND cb.company_num = ?
            	    WHERE ua.user_auth = 2
            	    AND ua.stop_type = 0
            	    """ + sub_sql + """
            	    ORDER BY ud.user_num DESC
            	    OFFSET ? ROWS FETCH NEXT ? ROWS ONLY
            	    """;

            pstmt = conn.prepareStatement(sql);
            pstmt.setLong(++cnt, company_num);
            if (job_num > 0)    pstmt.setInt(++cnt, job_num);
            if (region_num > 0) pstmt.setInt(++cnt, region_num);
            if (keyword != null && !keyword.trim().isEmpty()) {
                pstmt.setString(++cnt, keyword.trim());
            }
            pstmt.setInt(++cnt, start - 1);
            pstmt.setInt(++cnt, end - start + 1);

            rs = pstmt.executeQuery();
            while (rs.next()) {
                UserSearchVO vo = new UserSearchVO();
                vo.setUser_num(rs.getLong("user_num"));
                vo.setUser_name(rs.getString("user_name"));
                vo.setUser_email(rs.getString("user_email"));
                vo.setUser_phone(rs.getString("user_phone"));
                vo.setJob_details_name(rs.getString("job_details_name"));
                vo.setRegion_details_name(rs.getString("region_details_name"));
                vo.setIs_bookmarked(rs.getString("is_bookmarked"));
                list.add(vo);
            }

        } catch (Exception e) {
            throw new Exception(e);
        } finally {
            DBUtil.executeClose(rs, pstmt, conn);
        }
        return list;
    }
}