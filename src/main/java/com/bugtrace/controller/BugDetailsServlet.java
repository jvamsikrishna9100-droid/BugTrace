package com.bugtrace.controller;

import java.io.IOException;

import com.bugtrace.dao.BugDAO;
import com.bugtrace.dao.BugDetailsDAO;
import com.bugtrace.model.Bug;
import com.bugtrace.model.BugDetails;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/bugDetails")
public class BugDetailsServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private BugDAO bugDAO;
	private BugDetailsDAO bugDetailsDAO;

	@Override
	public void init() {
		bugDAO = new BugDAO();
		bugDetailsDAO = new BugDetailsDAO();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {

			response.sendError(HttpServletResponse.SC_FORBIDDEN);
			return;
		}

		try {

			int bugId = Integer.parseInt(request.getParameter("bugId"));

			if (bugId <= 0) {
				response.sendError(HttpServletResponse.SC_BAD_REQUEST);
				return;
			}

			Bug bug = bugDAO.getBugById(bugId);

			if (bug == null) {
				response.sendError(HttpServletResponse.SC_NOT_FOUND);
				return;
			}

			request.setAttribute("bug", bug);

			// Retrieve project, reporter and developer details
			BugDetails bugDetails = bugDetailsDAO.getDetailsByBugId(bugId);

			request.setAttribute("bugDetails", bugDetails);
			request.getRequestDispatcher("/bug-details.jsp").forward(request, response);

		} catch (NumberFormatException e) {

			response.sendError(HttpServletResponse.SC_BAD_REQUEST);
		}
	}
}