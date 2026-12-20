package com.bugtrace.controller;

import java.io.IOException;
import java.util.List;

import com.bugtrace.dao.ProjectDAO;
import com.bugtrace.dao.ProjectMemberDAO;
import com.bugtrace.model.Project;
import com.bugtrace.model.ProjectMember;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/projectMembers")
public class ProjectMemberServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private ProjectMemberDAO memberDAO;
	private ProjectDAO projectDAO;

	@Override
	public void init() {
		memberDAO = new ProjectMemberDAO();
		projectDAO = new ProjectDAO();
	}

	// Display project members and available users
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {
			response.sendRedirect(request.getContextPath() + "/login.jsp");
			return;
		}

		String projectIdParam = request.getParameter("projectId");

		try {

			int projectId = Integer.parseInt(projectIdParam);

			if (projectId <= 0) {
				response.sendError(HttpServletResponse.SC_BAD_REQUEST);
				return;
			}

			Project project = projectDAO.getProjectById(projectId);

			if (project == null) {
				response.sendError(HttpServletResponse.SC_NOT_FOUND);
				return;
			}

			List<ProjectMember> members = memberDAO.getProjectMembers(projectId);

			List<ProjectMember> availableUsers = memberDAO.getAvailableUsers(projectId);

			request.setAttribute("project", project);
			request.setAttribute("members", members);
			request.setAttribute("availableUsers", availableUsers);

			request.getRequestDispatcher("/manageMembers.jsp").forward(request, response);

		} catch (NumberFormatException e) {

			response.sendError(HttpServletResponse.SC_BAD_REQUEST);

		}
	}

	// Add or remove project members
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {
			response.sendError(HttpServletResponse.SC_FORBIDDEN);
			return;
		}

		String action = request.getParameter("action");

		try {

			int projectId = Integer.parseInt(request.getParameter("projectId"));

			if (projectId <= 0 || projectDAO.getProjectById(projectId) == null) {
				response.sendError(HttpServletResponse.SC_NOT_FOUND);
				return;
			}

			if ("add".equals(action)) {

				int userId = Integer.parseInt(request.getParameter("userId"));

				ProjectMember member = new ProjectMember(projectId, userId);

				boolean result = memberDAO.addMember(member);

				if (result) {
					response.sendRedirect(
							request.getContextPath() + "/projectMembers?projectId=" + projectId + "&added=true");
				} else {
					response.sendRedirect(
							request.getContextPath() + "/projectMembers?projectId=" + projectId + "&error=addFailed");
				}

			} else if ("remove".equals(action)) {

				int memberId = Integer.parseInt(request.getParameter("memberId"));

				boolean result = memberDAO.removeMember(memberId, projectId);

				if (result) {
					response.sendRedirect(
							request.getContextPath() + "/projectMembers?projectId=" + projectId + "&removed=true");
				} else {
					response.sendRedirect(request.getContextPath() + "/projectMembers?projectId=" + projectId
							+ "&error=removeFailed");
				}

			} else {

				response.sendError(HttpServletResponse.SC_BAD_REQUEST);

			}

		} catch (NumberFormatException e) {

			response.sendError(HttpServletResponse.SC_BAD_REQUEST);

		}
	}
}