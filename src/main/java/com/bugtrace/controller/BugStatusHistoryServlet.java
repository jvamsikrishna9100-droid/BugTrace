package com.bugtrace.controller;

import java.io.IOException;
import java.util.List;

import com.bugtrace.dao.BugStatusHistoryDAO;
import com.bugtrace.dao.BugDAO;
import com.bugtrace.model.Bug;
import com.bugtrace.model.BugStatusHistory;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/bugStatusHistory")
public class BugStatusHistoryServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private BugStatusHistoryDAO historyDAO;
	private BugDAO bugDAO;

	@Override
	public void init() {
		historyDAO = new BugStatusHistoryDAO();
		bugDAO = new BugDAO();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		// Admin-only access
		if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {

			response.sendError(HttpServletResponse.SC_FORBIDDEN);
			return;
		}

		String bugIdParam = request.getParameter("bugId");

		try {

			int bugId = Integer.parseInt(bugIdParam);

			if (bugId <= 0) {
				response.sendError(HttpServletResponse.SC_BAD_REQUEST);
				return;
			}

			Bug bug = bugDAO.getBugById(bugId);

			if (bug == null) {
				response.sendError(HttpServletResponse.SC_NOT_FOUND);
				return;
			}

			List<BugStatusHistory> historyList = historyDAO.getHistoryByBugId(bugId);

			request.setAttribute("bug", bug);
			request.setAttribute("historyList", historyList);

			request.getRequestDispatcher("/bug-status-history.jsp").forward(request, response);

		} catch (NumberFormatException e) {

			response.sendError(HttpServletResponse.SC_BAD_REQUEST);

		}
	}
}