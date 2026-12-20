package com.bugtrace.util;

import java.sql.Connection;

public class DBConnectionTest {

    public static void main(String[] args) {

        Connection connection = DBConnection.getConnection();

        if (connection != null) {

            System.out.println("BugTrace Database Test Passed!");

        } else {

            System.out.println("Database Connection Failed!");

        }
    }
}