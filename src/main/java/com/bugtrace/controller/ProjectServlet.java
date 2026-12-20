package com.bugtrace.controller;

import java.io.IOException;
import java.util.List;

import com.bugtrace.dao.ProjectDAO;
import com.bugtrace.model.Project;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/projects")
public class ProjectServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private ProjectDAO projectDAO;

	@Override
	public void init() {
		projectDAO = new ProjectDAO();
	}

	// Display all projects
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {
			response.sendRedirect(request.getContextPath() + "/login.jsp");
			return;
		}

		// Check whether Admin wants to edit a project
		String editId = request.getParameter("editId");

		if (editId != null) {

			try {
				int projectId = Integer.parseInt(editId);

				Project project = projectDAO.getProjectById(projectId);

				if (project == null) {
					response.sendError(HttpServletResponse.SC_NOT_FOUND);
					return;
				}

				request.setAttribute("project", project);

				request.getRequestDispatcher("/editProject.jsp").forward(request, response);

				return;

			} catch (NumberFormatException e) {
				response.sendError(HttpServletResponse.SC_BAD_REQUEST);
				return;
			}
		}

		// Display all projects
		List<Project> projects = projectDAO.getAllProjects();

		request.setAttribute("projects", projects);

		request.getRequestDispatcher("/projects.jsp").forward(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {
			response.sendError(HttpServletResponse.SC_FORBIDDEN);
			return;
		}

		String action = request.getParameter("action");

		// Update existing project
		if ("update".equals(action)) {

			try {
				int projectId = Integer.parseInt(request.getParameter("projectId"));

				if (projectId <= 0) {
					response.sendError(HttpServletResponse.SC_BAD_REQUEST);
					return;
				}

				String projectName = request.getParameter("projectName");
				String description = request.getParameter("description");

				if (projectName == null || projectName.isBlank()) {
					response.sendRedirect(request.getContextPath() + "/projects?error=emptyName");
					return;
				}

				Project project = new Project();

				project.setProjectId(projectId);
				project.setProjectName(projectName.trim());
				project.setDescription(description == null ? "" : description.trim());

				boolean result = projectDAO.updateProject(project);

				if (result) {
					response.sendRedirect(request.getContextPath() + "/projects?updated=true");
				} else {
					response.sendRedirect(request.getContextPath() + "/projects?error=updateFailed");
				}

			} catch (NumberFormatException e) {
				response.sendError(HttpServletResponse.SC_BAD_REQUEST);
			}

			return;
		}

		// Create new project (existing functionality)
		String projectName = request.getParameter("projectName");
		String description = request.getParameter("description");

		if (projectName == null || projectName.isBlank()) {

			request.setAttribute("message", "Project name is required.");
			request.setAttribute("messageClass", "error");
			request.setAttribute("projects", projectDAO.getAllProjects());

			request.getRequestDispatcher("/projects.jsp").forward(request, response);
			return;
		}

		int adminId = (Integer) session.getAttribute("userId");

		Project project = new Project(projectName.trim(), description == null ? "" : description.trim(), adminId);

		boolean result = projectDAO.createProject(project);

		if (result) {
			response.sendRedirect(request.getContextPath() + "/projects?success=true");
		} else {
			request.setAttribute("message", "Project creation failed.");
			request.setAttribute("messageClass", "error");
			request.setAttribute("projects", projectDAO.getAllProjects());

			request.getRequestDispatcher("/projects.jsp").forward(request, response);
		}
	}
}