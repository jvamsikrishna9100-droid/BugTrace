package com.bugtrace.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.bugtrace.model.Project;
import com.bugtrace.util.DBConnection;

public class ProjectDAO {

	// Create new project
	public boolean createProject(Project project) {

		String sql = "INSERT INTO projects " + "(project_name, description, created_by) " + "VALUES (?, ?, ?)";

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement ps = connection.prepareStatement(sql)) {

			ps.setString(1, project.getProjectName());
			ps.setString(2, project.getDescription());
			ps.setInt(3, project.getCreatedBy());

			int rows = ps.executeUpdate();

			return rows > 0;

		} catch (SQLException e) {

			e.printStackTrace();
			return false;
		}
	}

	// Display all projects
	public List<Project> getAllProjects() {

		List<Project> projects = new ArrayList<>();

		String sql = "SELECT * FROM projects ORDER BY project_id DESC";

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement ps = connection.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			while (rs.next()) {

				Project project = new Project();

				project.setProjectId(rs.getInt("project_id"));

				project.setProjectName(rs.getString("project_name"));

				project.setDescription(rs.getString("description"));

				project.setCreatedBy(rs.getInt("created_by"));

				projects.add(project);
			}

		} catch (SQLException e) {

			e.printStackTrace();
		}

		return projects;
	}

	// Get project by ID
	public Project getProjectById(int projectId) {

		Project project = null;

		String sql = "SELECT * FROM projects WHERE project_id = ?";

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement ps = connection.prepareStatement(sql)) {

			ps.setInt(1, projectId);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {

				project = new Project();

				project.setProjectId(rs.getInt("project_id"));
				project.setProjectName(rs.getString("project_name"));
				project.setDescription(rs.getString("description"));
				project.setCreatedBy(rs.getInt("created_by"));
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return project;
	}

	// Update existing project
	public boolean updateProject(Project project) {

		String sql = "UPDATE projects SET project_name = ?, " + "description = ? WHERE project_id = ?";

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement ps = connection.prepareStatement(sql)) {

			ps.setString(1, project.getProjectName());
			ps.setString(2, project.getDescription());
			ps.setInt(3, project.getProjectId());

			int rows = ps.executeUpdate();

			return rows > 0;

		} catch (SQLException e) {
			e.printStackTrace();
			return false;
		}
	}

}