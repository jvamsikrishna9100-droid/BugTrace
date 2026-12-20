package com.bugtrace.controller;

import java.io.IOException;

import com.bugtrace.dao.DashboardDAO;
import com.bugtrace.model.DashboardStats;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private DashboardDAO dashboardDAO;

	@Override
	public void init() {
		dashboardDAO = new DashboardDAO();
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

		if ("ADMIN".equals(role)) {

			DashboardStats stats = dashboardDAO.getDashboardStats();

			request.setAttribute("dashboardStats", stats);
		}

		request.getRequestDispatcher("/dashboard.jsp").forward(request, response);
	}
}