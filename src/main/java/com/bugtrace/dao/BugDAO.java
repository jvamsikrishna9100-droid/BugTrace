package com.bugtrace.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.bugtrace.model.Bug;
import com.bugtrace.util.DBConnection;

public class BugDAO {

	public boolean reportBug(Bug bug) {

		String sql = "INSERT INTO bugs "
				+ "(title, description, steps_to_reproduce, severity, priority, project_id, reported_by) "
				+ "VALUES (?, ?, ?, ?, ?, ?, ?)";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, bug.getTitle());
			ps.setString(2, bug.getDescription());
			ps.setString(3, bug.getStepsToReproduce());
			ps.setString(4, bug.getSeverity());
			ps.setString(5, bug.getPriority());
			ps.setInt(6, bug.getProjectId());
			ps.setInt(7, bug.getReportedBy());

			return ps.executeUpdate() > 0;

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return false;
	}

	public List<Bug> getAllBugs() {

		List<Bug> bugList = new ArrayList<>();

		String sql = "SELECT * FROM bugs ORDER BY created_at DESC";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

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

	public Bug getBugById(int bugId) {

		Bug bug = null;

		String sql = "SELECT * FROM bugs WHERE bug_id = ?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, bugId);

			try (ResultSet rs = ps.executeQuery()) {

				if (rs.next()) {

					bug = new Bug();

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
				}
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return bug;
	}

	public List<Bug> getBugsByProject(int projectId) {

		List<Bug> bugList = new ArrayList<>();

		String sql = "SELECT * FROM bugs WHERE project_id = ? ORDER BY created_at DESC";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, projectId);

			try (ResultSet rs = ps.executeQuery()) {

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
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return bugList;
	}

	public boolean updateBugStatus(int bugId, String status) {

		String sql = "UPDATE bugs SET status = ? WHERE bug_id = ?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, status);
			ps.setInt(2, bugId);

			return ps.executeUpdate() > 0;

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return false;
	}

	public boolean updateBugDetails(Bug bug) {

		String sql = "UPDATE bugs SET title = ?, description = ?, "
				+ "steps_to_reproduce = ?, severity = ?, priority = ? " + "WHERE bug_id = ?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, bug.getTitle());
			ps.setString(2, bug.getDescription());
			ps.setString(3, bug.getStepsToReproduce());
			ps.setString(4, bug.getSeverity());
			ps.setString(5, bug.getPriority());
			ps.setInt(6, bug.getBugId());

			return ps.executeUpdate() > 0;

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return false;
	}

	public List<Bug> getBugsByReporter(int reportedBy) {

		List<Bug> bugList = new ArrayList<>();

		String sql = "SELECT * FROM bugs WHERE reported_by = ? ORDER BY created_at DESC";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, reportedBy);

			try (ResultSet rs = ps.executeQuery()) {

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
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return bugList;
	}

	public List<Bug> getBugsForTesting(int testerId) {

		List<Bug> bugList = new ArrayList<>();

		String sql = """
				    SELECT DISTINCT b.*
				    FROM bugs b
				    JOIN project_members pm
				    ON b.project_id = pm.project_id
				    WHERE pm.user_id = ?
				    AND b.status = 'FIXED'
				    ORDER BY b.updated_at DESC
				""";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, testerId);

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

	public boolean updateBugStatusByTester(int bugId, int testerId, String newStatus) {

		if (bugId <= 0 || testerId <= 0 || (!"VERIFIED".equals(newStatus) && !"REOPENED".equals(newStatus))) {
			return false;
		}

		String checkSql = """
				    SELECT b.status
				    FROM bugs b
				    JOIN project_members pm ON b.project_id = pm.project_id
				    WHERE b.bug_id = ? AND pm.user_id = ?
				    FOR UPDATE
				""";

		String historySql = """
				    INSERT INTO bug_status_history
				    (bug_id, old_status, new_status, changed_by)
				    VALUES (?, ?, ?, ?)
				""";

		String updateSql = """
				    UPDATE bugs SET status = ?
				    WHERE bug_id = ?
				""";

		try (Connection con = DBConnection.getConnection()) {

			con.setAutoCommit(false);

			try {
				String oldStatus;

				try (PreparedStatement ps = con.prepareStatement(checkSql)) {
					ps.setInt(1, bugId);
					ps.setInt(2, testerId);

					try (ResultSet rs = ps.executeQuery()) {
						if (!rs.next()) {
							con.rollback();
							return false;
						}

						oldStatus = rs.getString("status");
					}
				}

				if (!"FIXED".equals(oldStatus)) {
					con.rollback();
					return false;
				}

				try (PreparedStatement ps = con.prepareStatement(historySql)) {
					ps.setInt(1, bugId);
					ps.setString(2, oldStatus);
					ps.setString(3, newStatus);
					ps.setInt(4, testerId);

					ps.executeUpdate();
				}

				try (PreparedStatement ps = con.prepareStatement(updateSql)) {
					ps.setString(1, newStatus);
					ps.setInt(2, bugId);

					if (ps.executeUpdate() == 0) {
						con.rollback();
						return false;
					}
				}

				con.commit();
				return true;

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

	public List<Bug> searchAndFilterBugs(String search, String severity, String priority, String status) {

		List<Bug> bugList = new ArrayList<>();

		StringBuilder sql = new StringBuilder("SELECT * FROM bugs WHERE 1=1");

		if (search != null && !search.trim().isEmpty()) {
			sql.append(" AND (CAST(bug_id AS CHAR) LIKE ? OR title LIKE ?)");
		}

		if (severity != null && !severity.isEmpty()) {
			sql.append(" AND severity = ?");
		}

		if (priority != null && !priority.isEmpty()) {
			sql.append(" AND priority = ?");
		}

		if (status != null && !status.isEmpty()) {
			sql.append(" AND status = ?");
		}

		sql.append(" ORDER BY created_at DESC");

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql.toString())) {

			int index = 1;

			if (search != null && !search.trim().isEmpty()) {
				String keyword = "%" + search.trim() + "%";

				ps.setString(index++, keyword);
				ps.setString(index++, keyword);
			}

			if (severity != null && !severity.isEmpty()) {
				ps.setString(index++, severity);
			}

			if (priority != null && !priority.isEmpty()) {
				ps.setString(index++, priority);
			}

			if (status != null && !status.isEmpty()) {
				ps.setString(index++, status);
			}

			try (ResultSet rs = ps.executeQuery()) {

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
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return bugList;
	}

}