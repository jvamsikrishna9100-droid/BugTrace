<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" import="java.util.List,com.bugtrace.model.Project"%>

<%!// Prevent XSS attacks by escaping HTML output
	public String escapeHTML(String value) {
		if (value == null) {
			return "";
		}

		return value.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;")
				.replace("'", "&#39;");
	}%>

<%
if (session.getAttribute("userId") == null || !"TESTER".equals(session.getAttribute("role"))) {

	response.sendRedirect(request.getContextPath() + "/login.jsp");
	return;
}

List<Project> projectList = (List<Project>) request.getAttribute("projectList");

String success = request.getParameter("success");
String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>BugTrace | Report a Bug</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Arial, sans-serif;
	background: linear-gradient(135deg, #ecfdf5, #eff6ff, #f0fdfa);
	min-height: 100vh;
	padding: 30px 15px;
	color: #1f2937;
}

.container {
	max-width: 850px;
	margin: auto;
}

/* Header */
.header {
	background: linear-gradient(135deg, #047857, #059669, #0d9488);
	color: white;
	padding: 30px;
	border-radius: 18px;
	margin-bottom: 25px;
	box-shadow: 0 10px 25px rgba(4, 120, 87, 0.18);
}

.header-top {
	display: flex;
	justify-content: space-between;
	align-items: center;
	flex-wrap: wrap;
	gap: 15px;
}

.header h1 {
	font-size: 27px;
	margin-bottom: 8px;
}

.header p {
	font-size: 14px;
	opacity: 0.92;
}

.dashboard-link {
	display: inline-block;
	color: white;
	text-decoration: none;
	background: rgba(255, 255, 255, 0.18);
	padding: 11px 17px;
	border-radius: 9px;
	font-weight: 600;
	transition: 0.3s;
}

.dashboard-link:hover {
	background: white;
	color: #047857;
	transform: translateY(-2px);
}

/* Main Card */
.form-card {
	background: white;
	padding: 35px;
	border-radius: 18px;
	box-shadow: 0 8px 30px rgba(0, 0, 0, 0.07);
}

.form-heading {
	margin-bottom: 25px;
	padding-bottom: 20px;
	border-bottom: 1px solid #e5e7eb;
}

.form-heading h2 {
	color: #065f46;
	font-size: 23px;
	margin-bottom: 8px;
}

.form-heading p {
	color: #6b7280;
	font-size: 14px;
}

/* Messages */
.message {
	padding: 14px 17px;
	border-radius: 9px;
	margin-bottom: 20px;
	font-size: 14px;
	font-weight: 600;
}

.success {
	background: #d1fae5;
	color: #065f46;
	border: 1px solid #a7f3d0;
}

.error {
	background: #fee2e2;
	color: #991b1b;
	border: 1px solid #fecaca;
}

/* Form */
.form-group {
	margin-bottom: 22px;
}

label {
	display: block;
	margin-bottom: 9px;
	color: #374151;
	font-size: 14px;
	font-weight: 700;
}

.required {
	color: #dc2626;
}

input, textarea, select {
	width: 100%;
	padding: 13px 15px;
	border: 1px solid #d1d5db;
	border-radius: 9px;
	outline: none;
	font-family: inherit;
	font-size: 14px;
	background: #f9fafb;
	color: #1f2937;
	transition: 0.3s;
}

input:focus, textarea:focus, select:focus {
	border-color: #059669;
	background: white;
	box-shadow: 0 0 0 3px rgba(5, 150, 105, 0.12);
}

textarea {
	min-height: 115px;
	resize: vertical;
	line-height: 1.6;
}

select {
	cursor: pointer;
}

/* Grid */
.form-grid {
	display: grid;
	grid-template-columns: 1fr 1fr;
	gap: 20px;
}

.full-width {
	grid-column: 1/-1;
}

/* Submit Button */
.submit-btn {
	width: 100%;
	padding: 15px;
	border: none;
	border-radius: 10px;
	background: linear-gradient(135deg, #047857, #059669);
	color: white;
	font-size: 16px;
	font-weight: 700;
	cursor: pointer;
	margin-top: 8px;
	transition: 0.3s;
	box-shadow: 0 5px 15px rgba(5, 150, 105, 0.2);
}

.submit-btn:hover {
	background: linear-gradient(135deg, #065f46, #047857);
	transform: translateY(-2px);
	box-shadow: 0 8px 20px rgba(5, 150, 105, 0.3);
}

/* Footer */
.form-footer {
	text-align: center;
	margin-top: 22px;
}

.back-link {
	color: #047857;
	text-decoration: none;
	font-size: 14px;
	font-weight: 700;
}

.back-link:hover {
	text-decoration: underline;
}

/* Responsive */
@media ( max-width : 650px) {
	body {
		padding: 15px 10px;
	}
	.header {
		padding: 23px;
	}
	.header h1 {
		font-size: 22px;
	}
	.form-card {
		padding: 22px 18px;
	}
	.form-grid {
		grid-template-columns: 1fr;
		gap: 0;
	}
	.full-width {
		grid-column: auto;
	}
}
</style>

</head>

<body>

	<div class="container">

		<!-- Header -->

		<div class="header">

			<div class="header-top">

				<div>
					<h1>🐞 BugTrace</h1>
					<p>Report software issues and help improve application quality.</p>
				</div>

				<a href="${pageContext.request.contextPath}/dashboard.jsp"
					class="dashboard-link"> ← Dashboard </a>

			</div>

		</div>

		<!-- Form Card -->

		<div class="form-card">

			<div class="form-heading">
				<h2>📝 Report a New Bug</h2>
				<p>Provide accurate information so developers can investigate
					the issue.</p>
			</div>

			<!-- Success Message -->

			<%
			if ("true".equals(success)) {
			%>

			<div class="message success">✓ Bug reported successfully!</div>

			<%
			}
			%>

			<!-- Error Message -->

			<%
			if ("true".equals(error)) {
			%>

			<div class="message error">✕ Unable to report bug. Please try
				again.</div>

			<%
			}
			%>

			<!-- Bug Report Form -->

			<form action="${pageContext.request.contextPath}/reportBug"
				method="post">

				<div class="form-group">

					<label> Bug Title <span class="required">*</span>
					</label> <input type="text" name="title" maxlength="200"
						placeholder="Example: Login button not working" required>

				</div>

				<div class="form-group">

					<label> Project <span class="required">*</span>
					</label> <select name="projectId" required>

						<option value="">-- Select Project --</option>

						<%
						if (projectList != null) {
							for (Project project : projectList) {
						%>

						<option value="<%=project.getProjectId()%>">
							<%=escapeHTML(project.getProjectName())%>
						</option>

						<%
						}
						}
						%>

					</select>

				</div>

				<div class="form-group">

					<label> Bug Description <span class="required">*</span>
					</label>

					<textarea name="description"
						placeholder="Explain what happened and where the problem occurs..."
						required></textarea>

				</div>

				<div class="form-group">

					<label>Steps to Reproduce</label>

					<textarea name="stepsToReproduce"
						placeholder="1. Open the application&#10;2. Enter your credentials&#10;3. Click the login button&#10;4. Observe the issue"></textarea>

				</div>

				<div class="form-grid">

					<div class="form-group">

						<label> Severity <span class="required">*</span>
						</label> <select name="severity" required>

							<option value="">-- Select Severity --</option>
							<option value="LOW">LOW</option>
							<option value="MEDIUM">MEDIUM</option>
							<option value="HIGH">HIGH</option>
							<option value="CRITICAL">CRITICAL</option>

						</select>

					</div>

					<div class="form-group">

						<label> Priority <span class="required">*</span>
						</label> <select name="priority" required>

							<option value="">-- Select Priority --</option>
							<option value="LOW">LOW</option>
							<option value="MEDIUM">MEDIUM</option>
							<option value="HIGH">HIGH</option>

						</select>

					</div>

				</div>

				<button type="submit" class="submit-btn">🚀 Submit Bug
					Report</button>

			</form>

			<div class="form-footer">

				<a href="${pageContext.request.contextPath}/dashboard.jsp"
					class="back-link"> ← Back to Tester Dashboard </a>

			</div>

		</div>

	</div>

</body>
</html>