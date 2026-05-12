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

    // 내 문의 목록 조회
    public List<InquiryVO> getListByUser(int user_num) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        List<InquiryVO> list = new ArrayList<>();

        String sql = null;

        try {
            conn = DBUtil.getConnection();

            sql = "SELECT * FROM inquiry "
                + "WHERE user_num=? "
                + "ORDER BY inq_no DESC";

            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, user_num);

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
    
    // 관리자용 전체 문의 목록 조회
    public List<InquiryVO> getListAll() throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<InquiryVO> list = new ArrayList<>();

        String sql = null;

        try {
            conn = DBUtil.getConnection();

            sql = "SELECT * FROM inquiry "
                + "ORDER BY inq_no DESC";

            pstmt = conn.prepareStatement(sql);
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
}