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

@WebServlet("/myReportedBugs")
public class MyReportedBugsServlet extends HttpServlet {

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

		String role = (String) session.getAttribute("role");

		System.out.println("Logged-in User ID: " + session.getAttribute("userId"));
		System.out.println("Logged-in Role: [" + role + "]");

		if (!"TESTER".equals(role)) {
			response.sendError(HttpServletResponse.SC_FORBIDDEN);
			return;
		}

		int reportedBy = (Integer) session.getAttribute("userId");

		List<Bug> bugList = bugService.getBugsByReporter(reportedBy);

		request.setAttribute("bugList", bugList);

		request.getRequestDispatcher("/my-reported-bugs.jsp").forward(request, response);
	}
}