package com.bugtrace.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.bugtrace.model.BugDetails;
import com.bugtrace.util.DBConnection;

public class BugDetailsDAO {

	public BugDetails getDetailsByBugId(int bugId) {

		BugDetails details = null;

		String sql = """
				SELECT
				    p.project_name,
				    reporter.full_name AS reporter_name,
				    developer.full_name AS developer_name

				FROM bugs b

				JOIN projects p
				    ON b.project_id = p.project_id

				JOIN users reporter
				    ON b.reported_by = reporter.user_id

				LEFT JOIN bug_assignments ba
				    ON ba.assignment_id = (
				        SELECT MAX(ba2.assignment_id)
				        FROM bug_assignments ba2
				        WHERE ba2.bug_id = b.bug_id
				    )

				LEFT JOIN users developer
				    ON ba.assigned_to = developer.user_id

				WHERE b.bug_id = ?
				""";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, bugId);

			try (ResultSet rs = ps.executeQuery()) {

				if (rs.next()) {

					details = new BugDetails();

					details.setProjectName(rs.getString("project_name"));

					details.setReporterName(rs.getString("reporter_name"));

					details.setDeveloperName(rs.getString("developer_name"));
				}
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return details;
	}
}