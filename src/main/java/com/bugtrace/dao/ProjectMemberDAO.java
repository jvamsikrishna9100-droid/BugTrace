package com.bugtrace.dao;

import java.util.List;
import java.util.ArrayList;
import com.bugtrace.model.Project;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import com.bugtrace.model.ProjectMember;
import com.bugtrace.util.DBConnection;

public class ProjectMemberDAO {

	// 1. Assign a user to a project
	public boolean addMember(ProjectMember member) {

		String sql = "INSERT INTO project_members (project_id, user_id) " + "SELECT ?, user_id FROM users "
				+ "WHERE user_id = ? " + "AND role IN ('DEVELOPER', 'TESTER') " + "AND NOT EXISTS ("
				+ "SELECT 1 FROM project_members " + "WHERE project_id = ? AND user_id = ?)";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, member.getProjectId());
			ps.setInt(2, member.getUserId());
			ps.setInt(3, member.getProjectId());
			ps.setInt(4, member.getUserId());

			return ps.executeUpdate() > 0;

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return false;
	}

	// 2. Get available Developers and Testers
	public List<ProjectMember> getAvailableUsers(int projectId) {

		List<ProjectMember> users = new ArrayList<>();

		String sql = "SELECT user_id, full_name, email, role FROM users " + "WHERE role IN ('DEVELOPER', 'TESTER') "
				+ "AND user_id NOT IN " + "(SELECT user_id FROM project_members WHERE project_id = ?) "
				+ "ORDER BY full_name";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, projectId);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {

				ProjectMember member = new ProjectMember();

				member.setUserId(rs.getInt("user_id"));
				member.setFullName(rs.getString("full_name"));
				member.setEmail(rs.getString("email"));
				member.setRole(rs.getString("role"));

				users.add(member);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return users;
	}

	// 3. Get all members of a project
	public List<ProjectMember> getProjectMembers(int projectId) {

		List<ProjectMember> members = new ArrayList<>();

		String sql = "SELECT pm.member_id, pm.project_id, u.user_id, " + "u.full_name, u.email, u.role "
				+ "FROM project_members pm " + "JOIN users u ON pm.user_id = u.user_id " + "WHERE pm.project_id = ? "
				+ "ORDER BY u.full_name";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, projectId);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {

				ProjectMember member = new ProjectMember();

				member.setMemberId(rs.getInt("member_id"));
				member.setProjectId(rs.getInt("project_id"));
				member.setUserId(rs.getInt("user_id"));
				member.setFullName(rs.getString("full_name"));
				member.setEmail(rs.getString("email"));
				member.setRole(rs.getString("role"));

				members.add(member);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return members;
	}

	// 4. Remove a member from a project
	public boolean removeMember(int memberId, int projectId) {

		String sql = "DELETE FROM project_members " + "WHERE member_id = ? AND project_id = ?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, memberId);
			ps.setInt(2, projectId);

			return ps.executeUpdate() > 0;

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return false;
	}

	public List<Project> getProjectsByMember(int userId) {

		List<Project> projectList = new ArrayList<>();

		String sql = "SELECT p.project_id, p.project_name, p.description " + "FROM projects p "
				+ "JOIN project_members pm " + "ON p.project_id = pm.project_id " + "WHERE pm.user_id = ? "
				+ "ORDER BY p.project_name";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, userId);

			try (ResultSet rs = ps.executeQuery()) {

				while (rs.next()) {

					Project project = new Project();

					project.setProjectId(rs.getInt("project_id"));
					project.setProjectName(rs.getString("project_name"));
					project.setDescription(rs.getString("description"));

					projectList.add(project);
				}
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return projectList;
	}

}