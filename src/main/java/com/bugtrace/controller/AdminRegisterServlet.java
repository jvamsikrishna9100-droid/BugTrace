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

@WebServlet("/admin-register")
public class AdminRegisterServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private UserDAO userDAO;

	@Override
	public void init() {

		userDAO = new UserDAO();
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		response.setContentType("text/html;charset=UTF-8");

		String fullName = request.getParameter("fullName");
		String email = request.getParameter("email");
		String password = request.getParameter("password");

		if (fullName == null || email == null || password == null || fullName.isBlank() || email.isBlank()
				|| password.length() < 8) {

			request.setAttribute("message", "Please enter valid details.");
			request.getRequestDispatcher("/admin-register.jsp").forward(request, response);
			return;
		}

		// Check whether an admin already exists
		if (userDAO.adminExists()) {

			response.setStatus(HttpServletResponse.SC_FORBIDDEN);

			request.setAttribute("message", "Admin registration is already closed.");

			request.getRequestDispatcher("/admin-register.jsp").forward(request, response);
			return;
		}

		// Check duplicate email
		if (userDAO.getUserByEmail(email.trim()) != null) {

			request.setAttribute("message", "Email address already registered.");

			request.getRequestDispatcher("/admin-register.jsp").forward(request, response);
			return;
		}

		// Hash password
		String hashedPassword = PasswordUtil.hashPassword(password);

		// Create User object
		User user = new User(fullName.trim(), email.trim(), hashedPassword, "ADMIN");

		// Save admin
		boolean result = userDAO.registerUser(user);

		if (result) {

			request.setAttribute("message", "Admin registered successfully!");

			request.setAttribute("messageClass", "success");

		} else {

			request.setAttribute("message", "Registration failed. Please try again.");

			request.setAttribute("messageClass", "error");
		}

		request.getRequestDispatcher("/admin-register.jsp").forward(request, response);
	}
}