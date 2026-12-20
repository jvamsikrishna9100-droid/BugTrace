package com.bugtrace.util;

import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public class DBConnection {

	public static Connection getConnection() {

		Connection connection = null;

		try {

			Properties properties = new Properties();

			InputStream input = DBConnection.class.getResourceAsStream("db.properties");

			if (input == null) {
				throw new RuntimeException("db.properties file not found!");
			}

			properties.load(input);
			input.close();

			String url = properties.getProperty("db.url");
			String user = properties.getProperty("db.username");
			String password = properties.getProperty("db.password");

			Class.forName("com.mysql.cj.jdbc.Driver");

			connection = DriverManager.getConnection(url, user, password);

			System.out.println("Database Connected Successfully!");

		} catch (Exception e) {

			e.printStackTrace();

		}

		return connection;
	}
}