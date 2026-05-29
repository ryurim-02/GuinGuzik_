package kr.category.action;

import java.sql.Connection;
import java.sql.PreparedStatement;

import kr.util.DBUtil;

public class JobAddDAO {

    // 싱글턴 패턴
    private static JobAddDAO instance = new JobAddDAO();
    public static JobAddDAO getInstance() { return instance; }
    private JobAddDAO() {}

    // ══════════════════════════════════════════
    // 직무 추가 요청 INSERT
    // JOB_CATEGORY_ADD (JOB_ADD_NUM, JOB_ADD_NAME, JOB_ADD_DETAILS_NAME, USER_NUM)
    // ══════════════════════════════════════════
    public void insertJobAdd(JobAddVO vo) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        int cnt = 0;

        try {
            conn = DBUtil.getConnection();

            String sql = """
                    INSERT INTO JOB_CATEGORY_ADD
                        (JOB_ADD_NUM, JOB_ADD_NAME, JOB_ADD_DETAILS_NAME, USER_NUM)
                    VALUES
                        (JOB_ADD_SEQ.NEXTVAL, ?, ?, ?)
                    """;

            pstmt = conn.prepareStatement(sql);
            pstmt.setString(++cnt, vo.getJob_add_name());
            // 소분류는 null 허용 (대분류만 기타인 경우 소분류 없음)
            pstmt.setString(++cnt, vo.getJob_add_details_name());
            pstmt.setLong(++cnt, vo.getUser_num());
            pstmt.executeUpdate();

        } catch (Exception e) {
            throw new Exception(e);
        } finally {
            DBUtil.executeClose(null, pstmt, conn);
        }
    }
}
