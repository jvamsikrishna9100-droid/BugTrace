package com.bugtrace.controller;

import java.io.IOException;

import com.bugtrace.dao.UserDAO;
import com.bugtrace.model.User;
import com.bugtrace.util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/registerMember")
public class MemberRegisterServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private UserDAO userDAO;

	@Override
	public void init() {
		userDAO = new UserDAO();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {

			response.sendRedirect("login.jsp");
			return;
		}

		request.getRequestDispatcher("/register-member.jsp").forward(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || !"ADMIN".equals(session.getAttribute("role"))) {

			response.sendError(HttpServletResponse.SC_FORBIDDEN);
			return;
		}

		String fullName = request.getParameter("fullName");
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		String role = request.getParameter("role");

		if (fullName == null || email == null || password == null || role == null || fullName.isBlank()
				|| email.isBlank() || password.length() < 8) {

			request.setAttribute("message", "Please enter valid details.");
			request.getRequestDispatcher("/register-member.jsp").forward(request, response);
			return;
		}

		if (!role.equals("DEVELOPER") && !role.equals("TESTER")) {

			response.sendError(HttpServletResponse.SC_BAD_REQUEST);
			return;
		}

		if (userDAO.getUserByEmail(email.trim()) != null) {

			request.setAttribute("message", "Email address already registered.");

			request.getRequestDispatcher("/register-member.jsp").forward(request, response);
			return;
		}

		String hashedPassword = PasswordUtil.hashPassword(password);

		User user = new User(fullName.trim(), email.trim(), hashedPassword, role);

		boolean result = userDAO.registerUser(user);

		if (result) {
			request.setAttribute("message", role + " registered successfully!");
		} else {
			request.setAttribute("message", "Registration failed. Please try again.");
		}

		request.getRequestDispatcher("/register-member.jsp").forward(request, response);
	}
}