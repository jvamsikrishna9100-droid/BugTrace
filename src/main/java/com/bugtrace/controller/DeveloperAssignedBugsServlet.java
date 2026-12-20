package com.bugtrace.controller;

import java.io.IOException;
import java.util.List;

import com.bugtrace.model.Bug;
import com.bugtrace.service.BugService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/developerAssignedBugs")
public class DeveloperAssignedBugsServlet extends HttpServlet {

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

		String role = (String) session.getAttribute("role");

		if (!"DEVELOPER".equals(role)) {
			response.sendError(HttpServletResponse.SC_FORBIDDEN);
			return;
		}

		int developerId = (Integer) session.getAttribute("userId");

		List<Bug> bugList = bugService.getAssignedBugs(developerId);

		request.setAttribute("bugList", bugList);

		request.getRequestDispatcher("/developer-assigned-bugs.jsp").forward(request, response);
	}
}