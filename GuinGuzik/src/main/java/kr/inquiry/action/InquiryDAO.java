package kr.inquiry.action;

import java.sql.Connection;
import java.sql.PreparedStatement;

import kr.util.DBUtil;

public class InquiryDAO {
    private static InquiryDAO instance = new InquiryDAO();

    public static InquiryDAO getInstance() {
        return instance;
    }

    private InquiryDAO() {}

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
}