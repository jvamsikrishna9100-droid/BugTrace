package com.bugtrace.controller;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.bugtrace.model.Bug;
import com.bugtrace.model.User;
import com.bugtrace.service.BugService;

@WebServlet("/assignBug")
public class BugAssignmentServlet extends HttpServlet {

	private BugService bugService;

	@Override
	public void init() {
		bugService = new BugService();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("userId") == null) {
			response.sendRedirect("login.jsp");
			return;
		}

		if (!"ADMIN".equals(session.getAttribute("role"))) {
			response.sendError(HttpServletResponse.SC_FORBIDDEN);
			return;
		}

		try {
			int bugId = Integer.parseInt(request.getParameter("bugId"));

			Bug bug = bugService.getBugById(bugId);

			if (bug == null) {
				response.sendError(HttpServletResponse.SC_NOT_FOUND);
				return;
			}

			List<User> developers = bugService.getDevelopersByBug(bugId);

			request.setAttribute("bug", bug);
			request.setAttribute("developerList", developers);

			request.getRequestDispatcher("/assign-bug.jsp").forward(request, response);

		} catch (NumberFormatException e) {
			response.sendError(HttpServletResponse.SC_BAD_REQUEST);
		}
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("userId") == null) {
			response.sendRedirect("login.jsp");
			return;
		}

		if (!"ADMIN".equals(session.getAttribute("role"))) {
			response.sendError(HttpServletResponse.SC_FORBIDDEN);
			return;
		}

		try {
			int bugId = Integer.parseInt(request.getParameter("bugId"));
			int developerId = Integer.parseInt(request.getParameter("developerId"));

			int adminId = (Integer) session.getAttribute("userId");

			List<User> developers = bugService.getDevelopersByBug(bugId);

			boolean validDeveloper = developers.stream().anyMatch(user -> user.getUserId() == developerId);

			if (!validDeveloper || bugService.getBugById(bugId) == null) {
				response.sendError(HttpServletResponse.SC_BAD_REQUEST);
				return;
			}

			boolean assigned = bugService.assignBug(bugId, developerId, adminId);

			if (assigned) {
				response.sendRedirect("adminBugs?success=true");
			} else {
				response.sendRedirect("assignBug?bugId=" + bugId + "&error=true");
			}

		} catch (NumberFormatException e) {
			response.sendError(HttpServletResponse.SC_BAD_REQUEST);
		}
	}
}