package kr.category.action;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import kr.util.DBUtil;

public class CategoryDAO {
	
	//싱글턴 패턴
	private static CategoryDAO category = new CategoryDAO();
	
	public static CategoryDAO getCategory () {
		return category;
	}
	
	private CategoryDAO() {}
	
	
	//직무 가져오기
	public List<CategoryVO> getJobCategory () throws Exception{
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		List<CategoryVO> list = null;
		String sql = null;
		int cnt = 0;
		
		try {
			conn = DBUtil.getConnection();
			
			sql = "SELECT * FROM job_category";
			
			pstmt = conn.prepareStatement(sql);
			rs = pstmt.executeQuery();
			list = new ArrayList<CategoryVO>();
			while(rs.next()) {
				CategoryVO vo = new CategoryVO();
				vo.setJob_num(rs.getInt("job_num"));
				vo.setJob_name(rs.getString("job_name"));
				vo.setJob_details_name(rs.getString("job_details_name"));
				vo.setJob_sort(rs.getInt("job_sort"));
				
				list.add(vo);
			}
		}catch(Exception e) {
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}
		
		return list;
	}
	
	//직무 대분류만 가져오기
	public List<CategoryVO> getJobMainCategory () throws Exception{
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		List<CategoryVO> list = null;
		String sql = null;
		int cnt = 0;
		
		try {
			conn = DBUtil.getConnection();
			
			//직무 테이블에서 메인 분류, 메인 분류 번호 뽑아오고 job_sort를 기준으로 정렬하여 가져오기
			sql = """
					SELECT job_name, job_sort FROM job_category
				    GROUP BY job_name, job_sort
				    ORDER BY job_sort
					""";
			
			pstmt = conn.prepareStatement(sql);
			rs = pstmt.executeQuery();
			list = new ArrayList<CategoryVO>();
			while(rs.next()) {
				CategoryVO vo = new CategoryVO();
				vo.setJob_name(rs.getString("job_name"));
				vo.setJob_sort(rs.getInt("job_sort"));
				
				list.add(vo);
			}
		}catch(Exception e) {
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}
		
		return list;
	}
	//직무 추가하기
	//직무 삭제하기
	
	//지역 가져오기
	public List<CategoryVO> getRegionCategory () throws Exception{
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		List<CategoryVO> list = null;
		String sql = null;
		int cnt = 0;
		
		try {
			conn = DBUtil.getConnection();
			
			sql = "SELECT  * FROM region_category";
			
			pstmt = conn.prepareStatement(sql);
			rs = pstmt.executeQuery();
			list = new ArrayList<CategoryVO>();
			while(rs.next()) {
				CategoryVO vo = new CategoryVO();
				vo.setRegion_num(rs.getInt("region_num"));
				vo.setRegion_name(rs.getString("region_name"));
				vo.setRegion_details_name(rs.getString("region_details_name"));
				vo.setRegion_sort(rs.getInt("region_sort"));
				
				list.add(vo);
			}
		}catch(Exception e) {
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}
		
		return list;
	}
	//지역 메인만 가져오기
	public List<CategoryVO> getRegionMainCategory () throws Exception{
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		List<CategoryVO> list = null;
		String sql = null;
		int cnt = 0;
		
		try {
			conn = DBUtil.getConnection();
			
			//직무 테이블에서 메인 분류, 메인 분류 번호 뽑아오고 job_sort를 기준으로 정렬하여 가져오기
			sql = """
					SELECT region_name, region_sort FROM region_category
				    GROUP BY region_name, region_sort
				    ORDER BY region_sort
					""";
			
			pstmt = conn.prepareStatement(sql);
			rs = pstmt.executeQuery();
			list = new ArrayList<CategoryVO>();
			while(rs.next()) {
				CategoryVO vo = new CategoryVO();
				vo.setRegion_name(rs.getString("region_name"));
				vo.setRegion_sort(rs.getInt("region_sort"));
				
				list.add(vo);
			}
		}catch(Exception e) {
			throw new Exception(e);
		}finally {
			DBUtil.executeClose(rs, pstmt, conn);
		}
		
		return list;
	}
	
	// 관리자 - 카테고리 수정
	public void updateCategory(String category_type, int target_num, String category_name) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		String sql = null;

		try {
			conn = DBUtil.getConnection();

			if("jobMain".equals(category_type)) {
				sql = "UPDATE job_category SET job_name = ? WHERE job_sort = ?";
			} else if("jobSub".equals(category_type)) {
				sql = "UPDATE job_category SET job_details_name = ? WHERE job_num = ?";
			} else if("regionMain".equals(category_type)) {
				sql = "UPDATE region_category SET region_name = ? WHERE region_sort = ?";
			} else if("regionSub".equals(category_type)) {
				sql = "UPDATE region_category SET region_details_name = ? WHERE region_num = ?";
			} else {
				throw new Exception("잘못된 카테고리 유형입니다.");
			}

			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, category_name);
			pstmt.setInt(2, target_num);

			pstmt.executeUpdate();

		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}

	
	// 관리자 - 직무 카테고리 추가
	public void insertJobCategory(String job_name, String job_details_name, int job_sort) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		String sql = null;

		try {
			conn = DBUtil.getConnection();

			sql = """
					INSERT INTO job_category (
						job_num,
						job_name,
						job_details_name,
						job_sort
					) VALUES (
						job_category_seq.NEXTVAL,
						?,
						?,
						?
					)
					""";

			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, job_name);
			pstmt.setString(2, job_details_name);
			pstmt.setInt(3, job_sort);

			pstmt.executeUpdate();

		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}

	// 관리자 - 지역 카테고리 추가
	public void insertRegionCategory(String region_name, String region_details_name, int region_sort) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		String sql = null;

		try {
			conn = DBUtil.getConnection();

			sql = """
					INSERT INTO region_category (
						region_num,
						region_name,
						region_details_name,
						region_sort
					) VALUES (
						region_category_seq.NEXTVAL,
						?,
						?,
						?
					)
					""";

			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, region_name);
			pstmt.setString(2, region_details_name);
			pstmt.setInt(3, region_sort);

			pstmt.executeUpdate();

		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}

	// 관리자 - 직무 카테고리 수정
	public void updateJobCategory(int job_num, String job_name, String job_details_name, int job_sort) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		String sql = null;

		try {
			conn = DBUtil.getConnection();

			sql = """
					UPDATE job_category
					SET job_name = ?,
						job_details_name = ?,
						job_sort = ?
					WHERE job_num = ?
					""";

			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, job_name);
			pstmt.setString(2, job_details_name);
			pstmt.setInt(3, job_sort);
			pstmt.setInt(4, job_num);

			pstmt.executeUpdate();

		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}

	// 관리자 - 지역 카테고리 수정
	public void updateRegionCategory(int region_num, String region_name, String region_details_name, int region_sort) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		String sql = null;

		try {
			conn = DBUtil.getConnection();

			sql = """
					UPDATE region_category
					SET region_name = ?,
						region_details_name = ?,
						region_sort = ?
					WHERE region_num = ?
					""";

			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, region_name);
			pstmt.setString(2, region_details_name);
			pstmt.setInt(3, region_sort);
			pstmt.setInt(4, region_num);

			pstmt.executeUpdate();

		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}

	// 관리자 - 직무 카테고리 삭제
	public void deleteJobCategory(int job_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		String sql = null;

		try {
			conn = DBUtil.getConnection();

			sql = "DELETE FROM job_category WHERE job_num = ?";

			pstmt = conn.prepareStatement(sql);
			pstmt.setInt(1, job_num);

			pstmt.executeUpdate();

		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}

	// 관리자 - 지역 카테고리 삭제
	public void deleteRegionCategory(int region_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		String sql = null;

		try {
			conn = DBUtil.getConnection();

			sql = "DELETE FROM region_category WHERE region_num = ?";

			pstmt = conn.prepareStatement(sql);
			pstmt.setInt(1, region_num);

			pstmt.executeUpdate();

		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}
	// 관리자 - 카테고리 삭제
	public void deleteCategory(String category_type, int target_num) throws Exception {
		Connection conn = null;
		PreparedStatement pstmt = null;
		String sql = null;

		try {
			conn = DBUtil.getConnection();

			if("jobMain".equals(category_type)) {
				sql = "DELETE FROM job_category WHERE job_sort = ?";
			} else if("jobSub".equals(category_type)) {
				sql = "DELETE FROM job_category WHERE job_num = ?";
			} else if("regionMain".equals(category_type)) {
				sql = "DELETE FROM region_category WHERE region_sort = ?";
			} else if("regionSub".equals(category_type)) {
				sql = "DELETE FROM region_category WHERE region_num = ?";
			} else {
				throw new Exception("잘못된 카테고리 유형입니다.");
			}

			pstmt = conn.prepareStatement(sql);
			pstmt.setInt(1, target_num);

			pstmt.executeUpdate();

		} finally {
			DBUtil.executeClose(null, pstmt, conn);
		}
	}
	
}
