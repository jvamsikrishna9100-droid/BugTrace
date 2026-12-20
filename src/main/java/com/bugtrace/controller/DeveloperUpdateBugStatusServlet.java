package com.bugtrace.controller;

import java.io.IOException;

import com.bugtrace.service.BugService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/developerUpdateBugStatus")
public class DeveloperUpdateBugStatusServlet extends HttpServlet {

	private BugService bugService;

	@Override
	public void init() {
		bugService = new BugService();
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("userId") == null) {
			response.sendRedirect("login.jsp");
			return;
		}

		String role = (String) session.getAttribute("role");

		if (!"DEVELOPER".equals(role)) {
			response.sendError(HttpServletResponse.SC_FORBIDDEN);
			return;
		}

		try {
			int developerId = (Integer) session.getAttribute("userId");
			int bugId = Integer.parseInt(request.getParameter("bugId"));
			String status = request.getParameter("status");

			boolean updated = bugService.updateAssignedBugStatus(bugId, developerId, status);

			if (updated) {
				response.sendRedirect("developerAssignedBugs?success=true");
			} else {
				response.sendRedirect("developerAssignedBugs?error=true");
			}

		} catch (NumberFormatException e) {
			response.sendError(HttpServletResponse.SC_BAD_REQUEST);
		}
	}
}