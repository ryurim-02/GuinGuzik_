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
}
