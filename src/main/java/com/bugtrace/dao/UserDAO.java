package com.bugtrace.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.bugtrace.model.User;
import com.bugtrace.util.DBConnection;

public class UserDAO {

	public boolean registerUser(User user) {

		String sql = "INSERT INTO users " + "(full_name, email, password, role) " + "VALUES (?, ?, ?, ?)";

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement ps = connection.prepareStatement(sql)) {

			ps.setString(1, user.getFullName());
			ps.setString(2, user.getEmail());
			ps.setString(3, user.getPassword());
			ps.setString(4, user.getRole());

			int rows = ps.executeUpdate();

			return rows > 0;

		} catch (SQLException e) {

			e.printStackTrace();
			return false;
		}
	}

	public User getUserByEmail(String email) {

		String sql = "SELECT user_id, full_name, email, password, role FROM users WHERE email = ?";
		try (Connection connection = DBConnection.getConnection();
				PreparedStatement ps = connection.prepareStatement(sql)) {

			ps.setString(1, email);

			try (ResultSet rs = ps.executeQuery()) {

				if (rs.next()) {

					User user = new User();

					user.setUserId(rs.getInt("user_id"));
					user.setFullName(rs.getString("full_name"));
					user.setEmail(rs.getString("email"));
					user.setPassword(rs.getString("password"));
					user.setRole(rs.getString("role"));

					return user;
				}
			}

		} catch (SQLException e) {

			e.printStackTrace();
		}

		return null;
	}

	public boolean adminExists() {

		String sql = "SELECT COUNT(*) FROM users WHERE role = 'ADMIN'";

		try (Connection connection = DBConnection.getConnection();
				PreparedStatement ps = connection.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			if (rs.next()) {
				return rs.getInt(1) > 0;
			}

		} catch (SQLException e) {

			e.printStackTrace();
		}

		return false;
	}
}