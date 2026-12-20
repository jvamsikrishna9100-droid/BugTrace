package com.bugtrace.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.bugtrace.model.BugStatusHistory;
import com.bugtrace.util.DBConnection;

public class BugStatusHistoryDAO {

	// Get complete status history of a particular bug
	public List<BugStatusHistory> getHistoryByBugId(int bugId) {

		List<BugStatusHistory> historyList = new ArrayList<>();

		String sql = "SELECT h.history_id, h.bug_id, h.old_status, " + "h.new_status, h.changed_by, h.changed_at, "
				+ "u.full_name AS changed_by_name " + "FROM bug_status_history h "
				+ "JOIN users u ON h.changed_by = u.user_id " + "WHERE h.bug_id = ? "
				+ "ORDER BY h.changed_at ASC, h.history_id ASC";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, bugId);

			try (ResultSet rs = ps.executeQuery()) {

				while (rs.next()) {

					BugStatusHistory history = new BugStatusHistory();

					history.setHistoryId(rs.getInt("history_id"));
					history.setBugId(rs.getInt("bug_id"));
					history.setOldStatus(rs.getString("old_status"));
					history.setNewStatus(rs.getString("new_status"));
					history.setChangedBy(rs.getInt("changed_by"));
					history.setChangedByName(rs.getString("changed_by_name"));
					history.setChangedAt(rs.getTimestamp("changed_at"));

					historyList.add(history);
				}
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return historyList;
	}
}