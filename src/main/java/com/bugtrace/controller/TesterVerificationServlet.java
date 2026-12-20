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

@WebServlet("/testerVerification")
public class TesterVerificationServlet extends HttpServlet {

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

		if (!"TESTER".equals(session.getAttribute("role"))) {
			response.sendError(HttpServletResponse.SC_FORBIDDEN);
			return;
		}

		int testerId = (Integer) session.getAttribute("userId");

		List<Bug> bugList = bugService.getBugsForTesting(testerId);

		request.setAttribute("bugList", bugList);

		request.getRequestDispatcher("/tester-verification.jsp").forward(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("userId") == null) {
			response.sendRedirect(request.getContextPath() + "/login.jsp");
			return;
		}

		if (!"TESTER".equals(session.getAttribute("role"))) {
			response.sendError(HttpServletResponse.SC_FORBIDDEN);
			return;
		}

		try {
			int testerId = (Integer) session.getAttribute("userId");

			int bugId = Integer.parseInt(request.getParameter("bugId"));

			String status = request.getParameter("status");

			boolean updated = bugService.updateBugStatusByTester(bugId, testerId, status);

			if (updated) {
				response.sendRedirect(request.getContextPath() + "/testerVerification?success=true");
			} else {
				response.sendRedirect(request.getContextPath() + "/testerVerification?error=true");
			}

		} catch (NumberFormatException e) {
			response.sendError(HttpServletResponse.SC_BAD_REQUEST);
		}
	}
}