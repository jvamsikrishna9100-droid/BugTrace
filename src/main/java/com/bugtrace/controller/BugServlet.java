package com.bugtrace.controller;

import java.io.IOException;

import java.util.List;

import com.bugtrace.dao.ProjectMemberDAO;
import com.bugtrace.model.Project;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.bugtrace.model.Bug;
import com.bugtrace.service.BugService;

@WebServlet("/reportBug")
public class BugServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private BugService bugService;
	private ProjectMemberDAO projectMemberDAO;

	@Override
	public void init() throws ServletException {
		bugService = new BugService();
		projectMemberDAO = new ProjectMemberDAO();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		// Check login session
		if (session == null || session.getAttribute("userId") == null) {
			response.sendRedirect("login.jsp");
			return;
		}

		// Only TESTER can access this page
		String role = (String) session.getAttribute("role");

		if (!"TESTER".equals(role)) {
			response.sendError(HttpServletResponse.SC_FORBIDDEN, "Only testers can access this page.");
			return;
		}

		int userId = (Integer) session.getAttribute("userId");

		// Get projects assigned to this Tester
		List<Project> projectList = projectMemberDAO.getProjectsByMember(userId);

		request.setAttribute("projectList", projectList);

		// Forward to JSP
		request.getRequestDispatcher("/report-bug.jsp").forward(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		// Check login session
		if (session == null || session.getAttribute("userId") == null) {
			response.sendRedirect("login.jsp");
			return;
		}

		// Only TESTER can report bugs
		String role = (String) session.getAttribute("role");

		if (!"TESTER".equals(role)) {
			response.sendError(HttpServletResponse.SC_FORBIDDEN, "Only testers can report bugs.");
			return;
		}

		try {

			String title = request.getParameter("title");
			String description = request.getParameter("description");
			String steps = request.getParameter("stepsToReproduce");
			String severity = request.getParameter("severity");
			String priority = request.getParameter("priority");

			int projectId = Integer.parseInt(request.getParameter("projectId"));

			int reportedBy = (Integer) session.getAttribute("userId");

			Bug bug = new Bug(title, description, steps, severity, priority, projectId, reportedBy);

			boolean result = bugService.reportBug(bug);

			if (result) {
				response.sendRedirect("reportBug?success=true");
			} else {
				response.sendRedirect("reportBug?error=true");
			}

		} catch (NumberFormatException e) {
			response.sendRedirect("report-bug.jsp?error=true");
		}
	}
}