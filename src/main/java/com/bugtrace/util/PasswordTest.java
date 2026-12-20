package com.bugtrace.util;

public class PasswordTest {

	public static void main(String[] args) {

		String password = "Krishna@123";

		String hashedPassword = PasswordUtil.hashPassword(password);

		System.out.println("Original Password: " + password);

		System.out.println("Hashed Password: " + hashedPassword);

		boolean result = PasswordUtil.verifyPassword(password, hashedPassword);

		System.out.println("Password Verification: " + result);

		boolean wrongPassword = PasswordUtil.verifyPassword("WrongPassword", hashedPassword);

		System.out.println("Wrong Password Verification: " + wrongPassword);
	}
}