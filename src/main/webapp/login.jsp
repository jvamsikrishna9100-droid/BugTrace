<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
if (session.getAttribute("userId") != null) {
	response.sendRedirect(request.getContextPath() + "/dashboard");
	return;
}

String cp = request.getContextPath();

String message = (String) request.getAttribute("message");
String messageClass = (String) request.getAttribute("messageClass");

String safeMessageClass = "success".equals(messageClass) ? "success" : "error";
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>BugTrace | Login</title>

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
	justify-content: center;
	align-items: center;
	background: linear-gradient(135deg, #eef2ff, #f5f3ff, #ede9fe);
	padding: 20px;
}

/* Main Layout */
.login-container {
	display: grid;
	grid-template-columns: 1fr 1fr;
	width: 100%;
	max-width: 950px;
	min-height: 560px;
	background: white;
	border-radius: 22px;
	overflow: hidden;
	box-shadow: 0 20px 55px rgba(49, 46, 129, 0.15);
}

/* Branding Panel */
.brand-panel {
	background: linear-gradient(145deg, #312e81, #6d28d9, #9333ea);
	color: white;
	padding: 55px 42px;
	display: flex;
	flex-direction: column;
	justify-content: center;
	position: relative;
	overflow: hidden;
}

.brand-panel::before {
	content: "";
	position: absolute;
	width: 270px;
	height: 270px;
	border-radius: 50%;
	background: rgba(255, 255, 255, 0.08);
	top: -90px;
	right: -90px;
}

.brand-panel::after {
	content: "";
	position: absolute;
	width: 220px;
	height: 220px;
	border-radius: 50%;
	background: rgba(255, 255, 255, 0.07);
	bottom: -80px;
	left: -80px;
}

.brand-content {
	position: relative;
	z-index: 1;
}

.brand-icon {
	font-size: 58px;
	margin-bottom: 22px;
}

.brand-panel h1 {
	font-size: 37px;
	margin-bottom: 15px;
}

.brand-panel p {
	color: #ede9fe;
	line-height: 1.8;
	font-size: 15px;
}

.features {
	margin-top: 35px;
}

.feature {
	display: flex;
	align-items: center;
	gap: 12px;
	margin-bottom: 17px;
	font-size: 14px;
	color: #f5f3ff;
}

/* Login Panel */
.form-panel {
	padding: 55px 48px;
	display: flex;
	flex-direction: column;
	justify-content: center;
}

.form-panel h2 {
	color: #312e81;
	font-size: 29px;
	margin-bottom: 9px;
}

.subtitle {
	color: #64748b;
	font-size: 14px;
	margin-bottom: 32px;
	line-height: 1.6;
}

/* Messages */
.message {
	padding: 12px 14px;
	border-radius: 9px;
	font-size: 13px;
	margin-bottom: 20px;
	line-height: 1.5;
}

.success {
	background: #dcfce7;
	color: #166534;
	border: 1px solid #86efac;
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

.form-group label {
	display: block;
	color: #334155;
	font-size: 13px;
	font-weight: 700;
	margin-bottom: 9px;
}

.form-group input {
	width: 100%;
	padding: 14px 15px;
	border: 1px solid #dbe0ea;
	border-radius: 10px;
	font-size: 14px;
	outline: none;
	transition: 0.3s;
}

.form-group input:focus {
	border-color: #7c3aed;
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
	font-weight: 700;
	cursor: pointer;
	font-size: 12px;
}

/* Button */
.login-btn {
	width: 100%;
	padding: 15px;
	border: none;
	border-radius: 10px;
	background: linear-gradient(110deg, #4f46e5, #7c3aed, #9333ea);
	color: white;
	font-size: 15px;
	font-weight: 800;
	cursor: pointer;
	margin-top: 8px;
	transition: 0.3s;
}

.login-btn:hover {
	transform: translateY(-3px);
	box-shadow: 0 8px 18px rgba(124, 58, 237, 0.25);
}

/* Footer */
.form-footer {
	text-align: center;
	margin-top: 28px;
	color: #94a3b8;
	font-size: 12px;
}

/* Responsive */
@media ( max-width : 750px) {
	.login-container {
		grid-template-columns: 1fr;
		max-width: 480px;
	}
	.brand-panel {
		padding: 35px 30px;
	}
	.brand-panel h1 {
		font-size: 29px;
	}
	.brand-icon {
		font-size: 42px;
		margin-bottom: 12px;
	}
	.features {
		display: none;
	}
	.form-panel {
		padding: 38px 30px;
	}
}

@media ( max-width : 400px) {
	body {
		padding: 10px;
	}
	.form-panel {
		padding: 30px 20px;
	}
}
</style>

</head>

<body>

	<div class="login-container">

		<!-- Branding Panel -->

		<div class="brand-panel">

			<div class="brand-content">

				<div class="brand-icon">🐞</div>

				<h1>BugTrace</h1>

				<p>Software Bug Tracking & Debugging Platform. Track issues,
					collaborate with your team and deliver better software.</p>

				<div class="features">

					<div class="feature">
						<span>✓</span> Manage Software Projects
					</div>

					<div class="feature">
						<span>✓</span> Track and Assign Bugs
					</div>

					<div class="feature">
						<span>✓</span> Collaborate with Your Team
					</div>

					<div class="feature">
						<span>✓</span> Monitor Bug Progress
					</div>

				</div>

			</div>

		</div>


		<!-- Login Form -->

		<div class="form-panel">

			<h2>Welcome Back! 👋</h2>

			<p class="subtitle">Sign in to access your BugTrace workspace.</p>


			<%
			if (message != null && !message.trim().isEmpty()) {
			%>

			<div class="message <%=safeMessageClass%>">
				<%=message.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'",
		"&#x27;")%>
			</div>

			<%
			}
			%>


			<form action="<%=cp%>/login" method="post">

				<div class="form-group">

					<label for="email">Email Address</label> <input type="email"
						id="email" name="email" placeholder="Enter your email address"
						autocomplete="username" required>

				</div>


				<div class="form-group">

					<label for="password">Password</label>

					<div class="password-wrapper">

						<input type="password" id="password" name="password"
							placeholder="Enter your password" autocomplete="current-password"
							required>

						<button type="button" class="toggle-password"
							onclick="togglePassword()">Show</button>

					</div>

				</div>


				<button type="submit" class="login-btn">Sign In →</button>

			</form>


			<div class="form-footer">© 2026 BugTrace | All Rights Reserved
			</div>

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