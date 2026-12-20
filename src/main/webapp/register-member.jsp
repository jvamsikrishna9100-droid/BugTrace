<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
if (session.getAttribute("userId") == null || !"ADMIN".equals(session.getAttribute("role"))) {

	response.sendRedirect("login.jsp");
	return;
}

String message = (String) request.getAttribute("message");
String messageClass = (String) request.getAttribute("messageClass");

String contextPath = request.getContextPath();

String alertClass = "error";

if ("success".equals(messageClass)) {
	alertClass = "success";
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>BugTrace | Register Member</title>

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Arial, sans-serif;
	min-height: 100vh;
	background: linear-gradient(135deg, #f3e8ff, #eef2ff);
	color: #1e293b;
}

.header {
	background: linear-gradient(120deg, #4c1d95, #7c3aed);
	color: white;
	padding: 20px 7%;
	display: flex;
	justify-content: space-between;
	align-items: center;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.12);
}

.logo {
	font-size: 25px;
	font-weight: 700;
}

.header a {
	color: white;
	text-decoration: none;
	background: rgba(255, 255, 255, 0.16);
	padding: 10px 18px;
	border-radius: 8px;
	transition: 0.3s;
}

.header a:hover {
	background: white;
	color: #6d28d9;
}

.container {
	max-width: 1050px;
	margin: 45px auto;
	padding: 20px;
}

.heading {
	text-align: center;
	margin-bottom: 30px;
}

.heading h1 {
	font-size: 32px;
	color: #4c1d95;
	margin-bottom: 10px;
}

.heading p {
	color: #64748b;
}

.card {
	max-width: 650px;
	margin: auto;
	background: white;
	padding: 35px;
	border-radius: 18px;
	box-shadow: 0 12px 35px rgba(76, 29, 149, 0.10);
	border: 1px solid #ede9fe;
}

.card h2 {
	color: #5b21b6;
	margin-bottom: 25px;
	font-size: 22px;
}

.form-group {
	margin-bottom: 20px;
}

label {
	display: block;
	margin-bottom: 8px;
	font-weight: 600;
	color: #334155;
}

input, select {
	width: 100%;
	padding: 13px 14px;
	border: 1px solid #cbd5e1;
	border-radius: 9px;
	font-size: 15px;
	outline: none;
	transition: 0.3s;
	background: #fff;
}

input:focus, select:focus {
	border-color: #7c3aed;
	box-shadow: 0 0 0 3px rgba(124, 58, 237, 0.12);
}

.password-box {
	position: relative;
}

.password-box input {
	padding-right: 85px;
}

.toggle-password {
	position: absolute;
	right: 12px;
	top: 50%;
	transform: translateY(-50%);
	border: none;
	background: none;
	color: #6d28d9;
	cursor: pointer;
	font-weight: 600;
}

button.submit-btn {
	width: 100%;
	padding: 14px;
	border: none;
	border-radius: 9px;
	background: linear-gradient(120deg, #6d28d9, #9333ea);
	color: white;
	font-size: 16px;
	font-weight: 600;
	cursor: pointer;
	transition: 0.3s;
}

button.submit-btn:hover {
	transform: translateY(-2px);
	box-shadow: 0 7px 18px rgba(109, 40, 217, 0.25);
}

.message {
	padding: 13px;
	margin-bottom: 22px;
	border-radius: 8px;
	font-size: 14px;
	text-align: center;
}

.success {
	background: #dcfce7;
	color: #166534;
	border: 1px solid #86efac;
}

.error {
	background: #fee2e2;
	color: #991b1b;
	border: 1px solid #fca5a5;
}

.footer {
	text-align: center;
	padding: 25px;
	color: #64748b;
	font-size: 13px;
}

@media ( max-width : 600px) {
	.header {
		padding: 17px 5%;
	}
	.container {
		margin: 25px auto;
	}
	.card {
		padding: 23px;
	}
	.heading h1 {
		font-size: 26px;
	}
}
</style>
</head>

<body>

	<header class="header">
		<div class="logo">🐞 BugTrace</div>
		<a href="<%=contextPath%>/dashboard.jsp">← Dashboard</a>
	</header>

	<div class="container">

		<div class="heading">
			<h1>Register Project Member</h1>
			<p>Create Developer and Tester accounts for your project.</p>
		</div>

		<div class="card">

			<h2>👤 Member Registration</h2>

			<%
			if (message != null) {
			%>
			<div class="message <%=alertClass%>">
				<%=message%>
			</div>
			<%
			}
			%>

			<form action="<%=contextPath%>/registerMember" method="post">

				<div class="form-group">
					<label for="fullName">Full Name</label> <input type="text"
						id="fullName" name="fullName" placeholder="Enter full name"
						required>
				</div>

				<div class="form-group">
					<label for="email">Email Address</label> <input type="email"
						id="email" name="email" placeholder="Enter email address" required>
				</div>

				<div class="form-group">
					<label for="password">Password</label>

					<div class="password-box">
						<input type="password" id="password" name="password"
							placeholder="Create password" required>

						<button type="button" class="toggle-password"
							onclick="togglePassword()">Show</button>
					</div>
				</div>

				<div class="form-group">
					<label for="role">Select Role</label> <select id="role" name="role"
						required>
						<option value="">-- Select Member Role --</option>
						<option value="DEVELOPER">Developer</option>
						<option value="TESTER">Tester</option>
					</select>
				</div>

				<button type="submit" class="submit-btn">Register Member →
				</button>

			</form>

		</div>

	</div>

	<footer class="footer"> © 2026 BugTrace | Software Bug
		Tracking & Debugging Platform </footer>

	<script>
		function togglePassword() {

			const password = document.getElementById("password");
			const button = document.querySelector(".toggle-password");

			if (password.type === "password") {
				password.type = "text";
				button.textContent = "Hide";
			} else {
				password.type = "password";
				button.textContent = "Show";
			}
		}
	</script>

</body>
</html>