package kr.myPage.action;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import kr.util.DBUtil;

public class JobSeekerMyPageDAO {
    // 싱글턴
    private static JobSeekerMyPageDAO instance = new JobSeekerMyPageDAO();
    public static JobSeekerMyPageDAO getInstance() { return instance; }
    private JobSeekerMyPageDAO() {}

    // 1) 개수 카운트 (이력서, 지원현황, 북마크 공용)
    public int getCount(long user_num, String tableName) throws Exception {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        int count = 0;
        try {
            conn = DBUtil.getConnection();
            // 주의: 테이블 명은 변수로 처리할 때 인젝션 방지를 위해 내부적으로만 사용하세요.
            String sql = "SELECT COUNT(*) FROM " + tableName + " WHERE USER_NUM=?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setLong(1, user_num);
            rs = pstmt.executeQuery();
            if(rs.next()) count = rs.getInt(1);
        } finally {
            DBUtil.executeClose(rs, pstmt, conn);
        }
        return count;
    }
    
    // 2) 최근 지원 현황 (3건) - 필요시 나중에 추가
}