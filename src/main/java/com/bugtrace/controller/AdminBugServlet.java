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
import com.bugtrace.service.BugService;

@WebServlet("/adminBugs")
public class AdminBugServlet extends HttpServlet {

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
			response.sendRedirect(request.getContextPath() + "/login.jsp");
			return;
		}

		if (!"ADMIN".equals(session.getAttribute("role"))) {
			response.sendError(HttpServletResponse.SC_FORBIDDEN);
			return;
		}

		// Get search and filter values
		String search = request.getParameter("search");
		String severity = request.getParameter("severity");
		String priority = request.getParameter("priority");
		String status = request.getParameter("status");

		// Search and filter bugs
		List<Bug> bugList = bugService.searchAndFilterBugs(search, severity, priority, status);

		// Send data to JSP
		request.setAttribute("bugList", bugList);

		request.setAttribute("search", search);
		request.setAttribute("selectedSeverity", severity);
		request.setAttribute("selectedPriority", priority);
		request.setAttribute("selectedStatus", status);

		request.getRequestDispatcher("/admin-bugs.jsp").forward(request, response);
	}
}