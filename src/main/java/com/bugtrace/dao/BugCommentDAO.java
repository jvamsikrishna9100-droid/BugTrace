package com.bugtrace.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.bugtrace.model.BugComment;
import com.bugtrace.util.DBConnection;

public class BugCommentDAO {

	// Add a new comment
	public boolean addComment(BugComment bugComment) {

		String sql = "INSERT INTO bug_comments (bug_id, user_id, comment) " + "VALUES (?, ?, ?)";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, bugComment.getBugId());
			ps.setInt(2, bugComment.getUserId());
			ps.setString(3, bugComment.getComment());

			return ps.executeUpdate() > 0;

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return false;
	}

	// Get all comments for a particular bug
	public List<BugComment> getCommentsByBug(int bugId) {

		List<BugComment> comments = new ArrayList<>();

		String sql = "SELECT bc.*, u.full_name " + "FROM bug_comments bc " + "JOIN users u ON bc.user_id = u.user_id "
				+ "WHERE bc.bug_id = ? " + "ORDER BY bc.created_at ASC";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, bugId);

			try (ResultSet rs = ps.executeQuery()) {

				while (rs.next()) {

					BugComment comment = new BugComment();

					comment.setCommentId(rs.getInt("comment_id"));
					comment.setBugId(rs.getInt("bug_id"));
					comment.setUserId(rs.getInt("user_id"));
					comment.setComment(rs.getString("comment"));
					comment.setCreatedAt(rs.getTimestamp("created_at"));
					comment.setUserName(rs.getString("full_name"));

					comments.add(comment);
				}
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return comments;
	}
}