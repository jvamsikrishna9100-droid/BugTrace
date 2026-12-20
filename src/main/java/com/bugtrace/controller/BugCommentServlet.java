package com.bugtrace.controller;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.bugtrace.dao.ProjectMemberDAO;
import com.bugtrace.model.Bug;
import com.bugtrace.model.BugComment;
import com.bugtrace.model.Project;
import com.bugtrace.service.BugService;

@WebServlet("/bugComments")
public class BugCommentServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private BugService bugService;
	private ProjectMemberDAO projectMemberDAO;

	@Override
	public void init() {
		bugService = new BugService();
		projectMemberDAO = new ProjectMemberDAO();
	}

	// Check whether user belongs to the bug's project
	private boolean isProjectMember(int userId, int projectId) {

		List<Project> projects = projectMemberDAO.getProjectsByMember(userId);

		for (Project project : projects) {
			if (project.getProjectId() == projectId) {
				return true;
			}
		}

		return false;
	}

	// Display bug comments
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("userId") == null) {
			response.sendRedirect("login.jsp");
			return;
		}

		String role = (String) session.getAttribute("role");

		if (!"DEVELOPER".equals(role) && !"TESTER".equals(role)) {
			response.sendError(HttpServletResponse.SC_FORBIDDEN);
			return;
		}

		try {

			int userId = (Integer) session.getAttribute("userId");
			int bugId = Integer.parseInt(request.getParameter("bugId"));

			Bug bug = bugService.getBugById(bugId);

			if (bug == null || !isProjectMember(userId, bug.getProjectId())) {

				response.sendError(HttpServletResponse.SC_FORBIDDEN);
				return;
			}

			request.setAttribute("bug", bug);

			request.setAttribute("commentList", bugService.getCommentsByBug(bugId));

			request.getRequestDispatcher("/bug-comments.jsp").forward(request, response);

		} catch (NumberFormatException e) {
			response.sendError(HttpServletResponse.SC_BAD_REQUEST);
		}
	}

	// Add a new comment
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("userId") == null) {
			response.sendRedirect("login.jsp");
			return;
		}

		String role = (String) session.getAttribute("role");

		if (!"DEVELOPER".equals(role) && !"TESTER".equals(role)) {
			response.sendError(HttpServletResponse.SC_FORBIDDEN);
			return;
		}

		try {

			int userId = (Integer) session.getAttribute("userId");
			int bugId = Integer.parseInt(request.getParameter("bugId"));

			String commentText = request.getParameter("comment");

			Bug bug = bugService.getBugById(bugId);

			if (bug == null || !isProjectMember(userId, bug.getProjectId())) {

				response.sendError(HttpServletResponse.SC_FORBIDDEN);
				return;
			}

			BugComment bugComment = new BugComment(bugId, userId, commentText);

			boolean result = bugService.addComment(bugComment);

			if (result) {
				response.sendRedirect("bugComments?bugId=" + bugId + "&success=true");
			} else {
				response.sendRedirect("bugComments?bugId=" + bugId + "&error=true");
			}

		} catch (NumberFormatException e) {
			response.sendError(HttpServletResponse.SC_BAD_REQUEST);
		}
	}
}