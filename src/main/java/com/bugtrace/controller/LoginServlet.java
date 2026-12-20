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

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private UserDAO userDAO;

	@Override
	public void init() {

		userDAO = new UserDAO();
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String email = request.getParameter("email");
		String password = request.getParameter("password");

		if (email == null || password == null || email.isBlank() || password.isEmpty()) {

			request.setAttribute("message", "Please enter email and password.");
			request.setAttribute("messageClass", "error");

			request.getRequestDispatcher("/login.jsp").forward(request, response);

			return;
		}

		// Find user using email
		User user = userDAO.getUserByEmail(email.trim());

		// Verify password
		if (user != null && PasswordUtil.verifyPassword(password, user.getPassword())) {

			// Create session
			// Prevent Session Fixation
			HttpSession oldSession = request.getSession(false);

			if (oldSession != null) {
				oldSession.invalidate();
			}

			// Create a new secure session
			HttpSession session = request.getSession(true);
			session.setAttribute("userId", user.getUserId());
			session.setAttribute("fullName", user.getFullName());
			session.setAttribute("email", user.getEmail());
			session.setAttribute("role", user.getRole());

			// Session expires after 30 minutes of inactivity
			session.setMaxInactiveInterval(30 * 60);

			response.sendRedirect(request.getContextPath() + "/dashboard");
		} else {

			request.setAttribute("message", "Invalid email or password.");

			request.setAttribute("messageClass", "error");

			request.getRequestDispatcher("/login.jsp").forward(request, response);
		}
	}
}