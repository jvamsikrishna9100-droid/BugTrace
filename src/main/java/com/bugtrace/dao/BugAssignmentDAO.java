package com.bugtrace.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.bugtrace.model.Bug;
import com.bugtrace.model.User;
import com.bugtrace.util.DBConnection;

public class BugAssignmentDAO {

	// Get developers assigned to the bug's project
	public List<User> getDevelopersByBug(int bugId) {

		List<User> developers = new ArrayList<>();

		String sql = "SELECT DISTINCT u.user_id, u.full_name, u.email " + "FROM users u "
				+ "JOIN project_members pm ON u.user_id = pm.user_id " + "JOIN bugs b ON pm.project_id = b.project_id "
				+ "WHERE b.bug_id = ? AND u.role = 'DEVELOPER'";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, bugId);

			try (ResultSet rs = ps.executeQuery()) {

				while (rs.next()) {

					User user = new User();

					user.setUserId(rs.getInt("user_id"));
					user.setFullName(rs.getString("full_name"));
					user.setEmail(rs.getString("email"));

					developers.add(user);
				}
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return developers;
	}

	// Assign bug to developer
	public boolean assignBug(int bugId, int developerId, int adminId) {

		String insertSQL = "INSERT INTO bug_assignments " + "(bug_id, assigned_to, assigned_by) " + "VALUES (?, ?, ?)";

		String updateSQL = "UPDATE bugs SET status = 'ASSIGNED' " + "WHERE bug_id = ?";

		try (Connection con = DBConnection.getConnection()) {

			con.setAutoCommit(false);

			try (PreparedStatement ps1 = con.prepareStatement(insertSQL);
					PreparedStatement ps2 = con.prepareStatement(updateSQL)) {

				ps1.setInt(1, bugId);
				ps1.setInt(2, developerId);
				ps1.setInt(3, adminId);

				int inserted = ps1.executeUpdate();

				ps2.setInt(1, bugId);

				int updated = ps2.executeUpdate();

				if (inserted > 0 && updated > 0) {
					con.commit();
					return true;
				}

				con.rollback();
				return false;

			} catch (SQLException e) {
				con.rollback();
				throw e;

			} finally {
				con.setAutoCommit(true);
			}

		} catch (SQLException e) {
			e.printStackTrace();
			return false;
		}
	}

	public List<Bug> getAssignedBugs(int developerId) {

		List<Bug> bugList = new ArrayList<>();

		String sql = """
				    SELECT b.*
				    FROM bugs b
				    JOIN bug_assignments ba ON b.bug_id = ba.bug_id
				    WHERE ba.assigned_to = ?
				    ORDER BY ba.assigned_at DESC
				""";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, developerId);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {

				Bug bug = new Bug();

				bug.setBugId(rs.getInt("bug_id"));
				bug.setTitle(rs.getString("title"));
				bug.setDescription(rs.getString("description"));
				bug.setStepsToReproduce(rs.getString("steps_to_reproduce"));
				bug.setSeverity(rs.getString("severity"));
				bug.setPriority(rs.getString("priority"));
				bug.setStatus(rs.getString("status"));
				bug.setProjectId(rs.getInt("project_id"));
				bug.setReportedBy(rs.getInt("reported_by"));
				bug.setCreatedAt(rs.getTimestamp("created_at"));
				bug.setUpdatedAt(rs.getTimestamp("updated_at"));

				bugList.add(bug);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return bugList;
	}

	public boolean updateAssignedBugStatus(int bugId, int developerId, String status) {

		String sql = """
				UPDATE bugs b
				JOIN (
				    SELECT bug_id, MAX(assignment_id) AS latest_assignment_id
				    FROM bug_assignments
				    GROUP BY bug_id
				) latest ON latest.bug_id = b.bug_id
				JOIN bug_assignments ba
				    ON ba.assignment_id = latest.latest_assignment_id
				SET b.status = ?
				WHERE b.bug_id = ?
				AND ba.assigned_to = ?
				""";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, status);
			ps.setInt(2, bugId);
			ps.setInt(3, developerId);

			return ps.executeUpdate() > 0;

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return false;
	}

}