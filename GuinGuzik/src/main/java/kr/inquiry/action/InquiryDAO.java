package kr.inquiry.action;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import kr.util.DBUtil;

public class InquiryDAO {
    private static InquiryDAO instance = new InquiryDAO();

    public static InquiryDAO getInstance() {
        return instance;
    }

    private InquiryDAO() {}

    // 문의 등록
    public void insertInquiry(InquiryVO inquiry) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        String sql = null;

        try {
            conn = DBUtil.getConnection();

            sql = "INSERT INTO inquiry "
                + "(inq_no, user_num, inq_title, inq_content, inq_status, inq_created_at) "
                + "VALUES (inquiry_seq.nextval, ?, ?, ?, 'PENDING', SYSDATE)";

            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, inquiry.getUser_num());
            pstmt.setString(2, inquiry.getInq_title());
            pstmt.setString(3, inquiry.getInq_content());

            pstmt.executeUpdate();

        } finally {
            DBUtil.executeClose(null, pstmt, conn);
        }
    }

    // 회원별 문의 개수
    public int getCountByUser(int user_num) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        String sql = null;
        int count = 0;

        try {
            conn = DBUtil.getConnection();

            sql = "SELECT COUNT(*) FROM inquiry WHERE user_num=?";

            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, user_num);

            rs = pstmt.executeQuery();

            if(rs.next()) {
                count = rs.getInt(1);
            }

        } finally {
            DBUtil.executeClose(rs, pstmt, conn);
        }

        return count;
    }

    // 관리자용 전체 문의 개수
    public int getCountAll() throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        String sql = null;
        int count = 0;

        try {
            conn = DBUtil.getConnection();

            sql = "SELECT COUNT(*) FROM inquiry";

            pstmt = conn.prepareStatement(sql);
            rs = pstmt.executeQuery();

            if(rs.next()) {
                count = rs.getInt(1);
            }

        } finally {
            DBUtil.executeClose(rs, pstmt, conn);
        }

        return count;
    }

    // 내 문의 목록 조회 + 페이징
    public List<InquiryVO> getListByUser(int user_num, int start, int end) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        List<InquiryVO> list = new ArrayList<>();
        String sql = null;

        try {
            conn = DBUtil.getConnection();

            sql = "SELECT * FROM ( "
                + "    SELECT a.*, ROWNUM rnum FROM ( "
                + "        SELECT * FROM inquiry "
                + "        WHERE user_num=? "
                + "        ORDER BY inq_no DESC "
                + "    ) a WHERE ROWNUM <= ? "
                + ") WHERE rnum >= ?";

            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, user_num);
            pstmt.setInt(2, end);
            pstmt.setInt(3, start);

            rs = pstmt.executeQuery();

            while(rs.next()) {
                InquiryVO inquiry = new InquiryVO();

                inquiry.setInq_no(rs.getInt("inq_no"));
                inquiry.setUser_num(rs.getInt("user_num"));
                inquiry.setInq_title(rs.getString("inq_title"));
                inquiry.setInq_content(rs.getString("inq_content"));
                inquiry.setInq_status(rs.getString("inq_status"));
                inquiry.setAns_content(rs.getString("ans_content"));
                inquiry.setAns_admin_num(rs.getInt("ans_admin_num"));
                inquiry.setAns_at(rs.getDate("ans_at"));
                inquiry.setInq_created_at(rs.getDate("inq_created_at"));

                list.add(inquiry);
            }

        } finally {
            DBUtil.executeClose(rs, pstmt, conn);
        }

        return list;
    }

 // 문의 1개 조회
    public InquiryVO getInquiry(int inq_no) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        InquiryVO inquiry = null;

        String sql = null;

        try {
            conn = DBUtil.getConnection();

            sql = "SELECT i.*, NVL(ud.user_name, cp.company_name) AS user_name "
            	    + "FROM inquiry i "
            	    + "LEFT JOIN user_detail ud ON i.user_num = ud.user_num "
            	    + "LEFT JOIN company_profile cp ON i.user_num = cp.company_num "
            	    + "WHERE i.inq_no=?";

            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, inq_no);

            rs = pstmt.executeQuery();

            if(rs.next()) {
                inquiry = new InquiryVO();

                inquiry.setInq_no(rs.getInt("inq_no"));
                inquiry.setUser_num(rs.getInt("user_num"));
                inquiry.setUser_name(rs.getString("user_name"));
                inquiry.setInq_title(rs.getString("inq_title"));
                inquiry.setInq_content(rs.getString("inq_content"));
                inquiry.setInq_status(rs.getString("inq_status"));
                inquiry.setAns_content(rs.getString("ans_content"));
                inquiry.setAns_admin_num(rs.getInt("ans_admin_num"));
                inquiry.setAns_at(rs.getDate("ans_at"));
                inquiry.setInq_created_at(rs.getDate("inq_created_at"));
            }

        } finally {
            DBUtil.executeClose(rs, pstmt, conn);
        }

        return inquiry;
    }

    // 문의 수정
    public void updateInquiry(InquiryVO inquiry) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        String sql = null;

        try {
            conn = DBUtil.getConnection();

            sql = "UPDATE inquiry "
                + "SET inq_title=?, inq_content=? "
                + "WHERE inq_no=? AND user_num=? AND inq_status='PENDING'";

            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, inquiry.getInq_title());
            pstmt.setString(2, inquiry.getInq_content());
            pstmt.setInt(3, inquiry.getInq_no());
            pstmt.setInt(4, inquiry.getUser_num());

            pstmt.executeUpdate();

        } finally {
            DBUtil.executeClose(null, pstmt, conn);
        }
    }

 
 // 관리자용 전체 문의 목록 조회 + 페이징 + 상태 정렬
    public List<InquiryVO> getListAll(int start, int end, String statusSort) throws Exception {
    	Connection conn = null;
    	PreparedStatement pstmt = null;
    	ResultSet rs = null;

    	List<InquiryVO> list = new ArrayList<>();
    	String sql = null;

    	try {
    		conn = DBUtil.getConnection();

    		String orderBy = " ORDER BY i.inq_no DESC ";

    		if ("pending".equals(statusSort)) {
    			orderBy = " ORDER BY CASE "
    					+ " WHEN i.inq_status = 'PENDING' THEN 1 "
    					+ " WHEN i.inq_status = 'COMPLETE' THEN 2 "
    					+ " ELSE 3 END, i.inq_no DESC ";
    		} else if ("complete".equals(statusSort)) {
    			orderBy = " ORDER BY CASE "
    					+ " WHEN i.inq_status = 'COMPLETE' THEN 1 "
    					+ " WHEN i.inq_status = 'PENDING' THEN 2 "
    					+ " ELSE 3 END, i.inq_no DESC ";
    		}

    		sql = "SELECT * FROM ( "
    			    + "    SELECT a.*, ROWNUM rnum FROM ( "
    			    + "        SELECT i.*, NVL(ud.user_name, cp.company_name) AS user_name "
    			    + "        FROM inquiry i "
    			    + "        LEFT JOIN user_detail ud ON i.user_num = ud.user_num "
    			    + "        LEFT JOIN company_profile cp ON i.user_num = cp.company_num "
    			    + orderBy
    			    + "    ) a WHERE ROWNUM <= ? "
    			    + ") WHERE rnum >= ?";

    		pstmt = conn.prepareStatement(sql);
    		pstmt.setInt(1, end);
    		pstmt.setInt(2, start);

    		rs = pstmt.executeQuery();

    		while(rs.next()) {
    			InquiryVO inquiry = new InquiryVO();

    			inquiry.setInq_no(rs.getInt("inq_no"));
    			inquiry.setUser_num(rs.getInt("user_num"));
    			inquiry.setUser_name(rs.getString("user_name"));
    			inquiry.setInq_title(rs.getString("inq_title"));
    			inquiry.setInq_content(rs.getString("inq_content"));
    			inquiry.setInq_status(rs.getString("inq_status"));
    			inquiry.setAns_content(rs.getString("ans_content"));
    			inquiry.setAns_admin_num(rs.getInt("ans_admin_num"));
    			inquiry.setAns_at(rs.getDate("ans_at"));
    			inquiry.setInq_created_at(rs.getDate("inq_created_at"));

    			list.add(inquiry);
    		}

    	} finally {
    		DBUtil.executeClose(rs, pstmt, conn);
    	}

    	return list;
    }

    // 관리자 답변 등록
    public void answerInquiry(InquiryVO inquiry) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        String sql = null;

        try {
            conn = DBUtil.getConnection();

            sql = "UPDATE inquiry "
                + "SET ans_content=?, ans_admin_num=?, ans_at=SYSDATE, inq_status='COMPLETE' "
                + "WHERE inq_no=?";

            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, inquiry.getAns_content());
            pstmt.setInt(2, inquiry.getAns_admin_num());
            pstmt.setInt(3, inquiry.getInq_no());

            pstmt.executeUpdate();

        } finally {
            DBUtil.executeClose(null, pstmt, conn);
        }
    }
    // 관리자 대시보드용 미답변 문의 수
    public int getPendingInquiryCount() throws Exception {
    	Connection conn = null;
    	PreparedStatement pstmt = null;
    	ResultSet rs = null;
    	String sql = null;
    	int count = 0;

    	try {
    		conn = DBUtil.getConnection();

    		sql = "SELECT COUNT(*) FROM inquiry WHERE inq_status='PENDING'";

    		pstmt = conn.prepareStatement(sql);

    		rs = pstmt.executeQuery();

    		if (rs.next()) {
    			count = rs.getInt(1);
    		}

    	} finally {
    		DBUtil.executeClose(rs, pstmt, conn);
    	}

    	return count;
    }
    
 // 관리자 대시보드 - 미답변 문의 수
    public int getUnansweredInquiryCount() throws Exception {
    	Connection conn = null;
    	PreparedStatement pstmt = null;
    	ResultSet rs = null;
    	int count = 0;
    	String sql = null;

    	try {
    		conn = DBUtil.getConnection();

    		sql = """
    				SELECT COUNT(*)
    				FROM inquiry
    				WHERE ans_content IS NULL
    				""";

    		pstmt = conn.prepareStatement(sql);
    		rs = pstmt.executeQuery();

    		if(rs.next()) {
    			count = rs.getInt(1);
    		}

    	} finally {
    		DBUtil.executeClose(rs, pstmt, conn);
    	}

    	return count;
    }
}