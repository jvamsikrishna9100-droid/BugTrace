<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%!public String escapeHTML(String value) {
		if (value == null) {
			return "";
		}

		return value.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;")
				.replace("'", "&#39;");
	}%>

<%
String message = (String) request.getAttribute("message");
String messageClass = (String) request.getAttribute("messageClass");

if (!"success".equals(messageClass) && !"error".equals(messageClass)) {
	messageClass = "";
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>BugTrace | Admin Registration</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Arial, sans-serif;
	min-height: 100vh;
	display: flex;
	align-items: center;
	justify-content: center;
	padding: 25px 15px;
	background: linear-gradient(135deg, #312e81, #6d28d9, #9333ea);
}

/* Main Layout */
.register-container {
	width: 100%;
	max-width: 1050px;
	display: grid;
	grid-template-columns: 1fr 1fr;
	background: white;
	border-radius: 22px;
	overflow: hidden;
	box-shadow: 0 20px 60px rgba(0, 0, 0, 0.25);
}

/* Left Panel */
.left-panel {
	background: linear-gradient(145deg, #312e81, #6d28d9, #9333ea);
	color: white;
	padding: 55px 40px;
	display: flex;
	flex-direction: column;
	justify-content: center;
}

.logo {
	font-size: 32px;
	font-weight: 800;
	margin-bottom: 35px;
}

.left-panel h1 {
	font-size: 32px;
	line-height: 1.3;
	margin-bottom: 18px;
}

.left-panel p {
	font-size: 15px;
	line-height: 1.8;
	color: #ede9fe;
}

.features {
	margin-top: 35px;
}

.feature {
	margin-bottom: 18px;
	font-size: 14px;
	color: #f5f3ff;
}

/* Right Panel */
.right-panel {
	padding: 50px 45px;
}

.form-heading {
	margin-bottom: 30px;
}

.form-heading h2 {
	font-size: 27px;
	color: #312e81;
	margin-bottom: 9px;
}

.form-heading p {
	color: #6b7280;
	font-size: 14px;
}

/* Messages */
.message {
	padding: 13px 15px;
	border-radius: 9px;
	margin-bottom: 20px;
	font-size: 14px;
	font-weight: 600;
}

.success {
	background: #dcfce7;
	color: #166534;
	border: 1px solid #bbf7d0;
}

.error {
	background: #fee2e2;
	color: #991b1b;
	border: 1px solid #fecaca;
}

/* Form */
.form-group {
	margin-bottom: 21px;
}

label {
	display: block;
	font-size: 14px;
	font-weight: 700;
	color: #374151;
	margin-bottom: 9px;
}

input {
	width: 100%;
	padding: 14px 15px;
	border: 1px solid #d1d5db;
	border-radius: 9px;
	background: #f9fafb;
	outline: none;
	font-size: 14px;
	transition: 0.3s;
}

input:focus {
	border-color: #7c3aed;
	background: white;
	box-shadow: 0 0 0 3px rgba(124, 58, 237, 0.12);
}

/* Password */
.password-wrapper {
	position: relative;
}

.password-wrapper input {
	padding-right: 75px;
}

.toggle-password {
	position: absolute;
	right: 13px;
	top: 50%;
	transform: translateY(-50%);
	border: none;
	background: none;
	color: #6d28d9;
	font-size: 12px;
	font-weight: 700;
	cursor: pointer;
}

/* Button */
.register-btn {
	width: 100%;
	padding: 15px;
	margin-top: 8px;
	border: none;
	border-radius: 10px;
	background: linear-gradient(135deg, #4f46e5, #7c3aed);
	color: white;
	font-size: 16px;
	font-weight: 700;
	cursor: pointer;
	transition: 0.3s;
	box-shadow: 0 6px 16px rgba(109, 40, 217, 0.2);
}

.register-btn:hover {
	transform: translateY(-2px);
	box-shadow: 0 10px 22px rgba(109, 40, 217, 0.3);
}

/* Footer */
.footer {
	margin-top: 25px;
	text-align: center;
	color: #6b7280;
	font-size: 12px;
}

/* Responsive */
@media ( max-width : 750px) {
	.register-container {
		grid-template-columns: 1fr;
		max-width: 480px;
	}
	.left-panel {
		padding: 30px;
	}
	.left-panel h1 {
		font-size: 25px;
	}
	.logo {
		margin-bottom: 18px;
	}
	.features {
		margin-top: 20px;
	}
	.right-panel {
		padding: 35px 25px;
	}
}
</style>

</head>

<body>

	<div class="register-container">

		<!-- Left Panel -->

		<div class="left-panel">

			<div class="logo">🐞 BugTrace</div>

			<h1>Create Your Admin Account</h1>

			<p>Welcome to BugTrace! Register your administrator account to
				manage projects, developers, testers and software bugs.</p>

			<div class="features">

				<div class="feature">🛡️ Secure Administrator Access</div>

				<div class="feature">📊 Manage Software Projects</div>

				<div class="feature">👥 Manage Team Members</div>

				<div class="feature">🐞 Track and Monitor Bugs</div>

			</div>

		</div>

		<!-- Right Panel -->

		<div class="right-panel">

			<div class="form-heading">

				<h2>Admin Registration</h2>

				<p>Enter your details to create your administrator account.</p>

			</div>

			<!-- Messages -->

			<%
			if (message != null && !message.isEmpty() && !messageClass.isEmpty()) {
			%>

			<div class="message <%=messageClass%>">
				<%=escapeHTML(message)%>
			</div>

			<%
			}
			%>

			<!-- Registration Form -->

			<form action="${pageContext.request.contextPath}/admin-register"
				method="post">

				<div class="form-group">

					<label>Full Name</label> <input type="text" name="fullName"
						placeholder="Enter your full name" maxlength="100" required>

				</div>

				<div class="form-group">

					<label>Email Address</label> <input type="email" name="email"
						placeholder="Enter your email address" maxlength="100" required>

				</div>

				<div class="form-group">

					<label>Password</label>

					<div class="password-wrapper">

						<input type="password" name="password" id="password"
							placeholder="Create a strong password" required>

						<button type="button" class="toggle-password"
							onclick="togglePassword()">Show</button>

					</div>

				</div>

				<button type="submit" class="register-btn">Create Admin
					Account →</button>

			</form>

			<div class="footer">© 2026 BugTrace | Software Bug Tracking &
				Debugging Platform</div>

		</div>

	</div>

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