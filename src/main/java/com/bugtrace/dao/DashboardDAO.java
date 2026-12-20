package com.bugtrace.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.bugtrace.model.DashboardStats;
import com.bugtrace.util.DBConnection;

public class DashboardDAO {

	public DashboardStats getDashboardStats() {

		DashboardStats stats = new DashboardStats();

		String sql = "SELECT " + "COUNT(*) AS total_bugs, "
				+ "SUM(CASE WHEN status = 'NEW' THEN 1 ELSE 0 END) AS new_bugs, "
				+ "SUM(CASE WHEN status = 'ASSIGNED' THEN 1 ELSE 0 END) AS assigned_bugs, "
				+ "SUM(CASE WHEN status = 'IN_PROGRESS' THEN 1 ELSE 0 END) AS in_progress_bugs, "
				+ "SUM(CASE WHEN status = 'FIXED' THEN 1 ELSE 0 END) AS fixed_bugs, "
				+ "SUM(CASE WHEN status = 'VERIFIED' THEN 1 ELSE 0 END) AS verified_bugs, "
				+ "SUM(CASE WHEN status = 'CLOSED' THEN 1 ELSE 0 END) AS closed_bugs " + "FROM bugs";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			if (rs.next()) {

				stats.setTotalBugs(rs.getInt("total_bugs"));
				stats.setNewBugs(rs.getInt("new_bugs"));
				stats.setAssignedBugs(rs.getInt("assigned_bugs"));
				stats.setInProgressBugs(rs.getInt("in_progress_bugs"));
				stats.setFixedBugs(rs.getInt("fixed_bugs"));
				stats.setVerifiedBugs(rs.getInt("verified_bugs"));
				stats.setClosedBugs(rs.getInt("closed_bugs"));
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return stats;
	}
}