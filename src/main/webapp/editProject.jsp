<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.bugtrace.model.Project"%>

<%
if (session.getAttribute("userId") == null || !"ADMIN".equals(session.getAttribute("role"))) {

	response.sendRedirect(request.getContextPath() + "/login.jsp");
	return;
}

Project project = (Project) request.getAttribute("project");

String cp = request.getContextPath();

if (project == null) {
	response.sendRedirect(cp + "/projects");
	return;
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>BugTrace | Edit Project</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Arial, sans-serif;
	background: #f4f5fb;
	color: #1e293b;
}

/* Header */
.header {
	background: linear-gradient(120deg, #312e81, #6d28d9, #9333ea);
	color: white;
	padding: 22px 6%;
	display: flex;
	justify-content: space-between;
	align-items: center;
	flex-wrap: wrap;
	gap: 15px;
	box-shadow: 0 4px 15px rgba(49, 46, 129, 0.2);
}

.logo {
	font-size: 23px;
	font-weight: 800;
}

.header a {
	text-decoration: none;
	color: white;
	padding: 10px 17px;
	background: rgba(255, 255, 255, 0.18);
	border-radius: 9px;
	transition: 0.3s;
}

.header a:hover {
	background: white;
	color: #5b21b6;
}

/* Container */
.container {
	max-width: 750px;
	margin: 45px auto;
	padding: 0 20px;
}

/* Card */
.card {
	background: white;
	padding: 35px;
	border-radius: 18px;
	box-shadow: 0 8px 28px rgba(0, 0, 0, 0.05);
	border: 1px solid #eeeaf8;
}

.card-header {
	margin-bottom: 28px;
}

.card-header h1 {
	color: #4c1d95;
	font-size: 27px;
	margin-bottom: 9px;
}

.card-header p {
	color: #64748b;
	font-size: 14px;
	line-height: 1.6;
}

/* Project Info */
.project-info {
	display: flex;
	align-items: center;
	gap: 15px;
	background: #f5f3ff;
	padding: 17px;
	border-radius: 11px;
	margin-bottom: 28px;
	border: 1px solid #e9d5ff;
}

.project-icon {
	font-size: 32px;
}

.project-info small {
	color: #7c3aed;
	font-weight: 700;
	font-size: 12px;
}

.project-info h3 {
	color: #312e81;
	font-size: 16px;
	margin-top: 4px;
}

/* Form */
.form-group {
	margin-bottom: 23px;
}

.form-group label {
	display: block;
	font-size: 14px;
	font-weight: 700;
	color: #334155;
	margin-bottom: 9px;
}

.form-group input, .form-group textarea {
	width: 100%;
	padding: 14px 15px;
	border: 1px solid #d8d9e5;
	border-radius: 10px;
	font-family: inherit;
	font-size: 14px;
	outline: none;
	transition: 0.3s;
}

.form-group textarea {
	resize: vertical;
	min-height: 150px;
	line-height: 1.6;
}

.form-group input:focus, .form-group textarea:focus {
	border-color: #7c3aed;
	box-shadow: 0 0 0 3px rgba(124, 58, 237, 0.12);
}

/* Buttons */
.button-group {
	display: flex;
	gap: 13px;
	flex-wrap: wrap;
	margin-top: 30px;
}

.save-btn, .cancel-btn {
	display: inline-block;
	text-decoration: none;
	border: none;
	padding: 13px 22px;
	border-radius: 9px;
	font-size: 14px;
	font-weight: 700;
	cursor: pointer;
	transition: 0.3s;
}

.save-btn {
	color: white;
	background: linear-gradient(110deg, #6d28d9, #9333ea);
}

.cancel-btn {
	color: #475569;
	background: #e2e8f0;
}

.save-btn:hover {
	transform: translateY(-3px);
	box-shadow: 0 6px 15px rgba(124, 58, 237, 0.25);
}

.cancel-btn:hover {
	background: #cbd5e1;
}

/* Footer */
.footer {
	text-align: center;
	color: #94a3b8;
	font-size: 13px;
	margin: 30px 0;
}

/* Responsive */
@media ( max-width : 600px) {
	.header {
		padding: 19px;
	}
	.container {
		margin: 25px auto;
		padding: 0 13px;
	}
	.card {
		padding: 22px;
	}
	.card-header h1 {
		font-size: 23px;
	}
	.button-group {
		flex-direction: column;
	}
	.save-btn, .cancel-btn {
		width: 100%;
		text-align: center;
	}
}
</style>

</head>

<body>

	<div class="header">

		<div class="logo">🐞 BugTrace | Admin Panel</div>

		<a href="<%=cp%>/projects"> ← Back to Projects </a>

	</div>


	<div class="container">

		<div class="card">

			<div class="card-header">

				<h1>✏️ Edit Project</h1>

				<p>Update your project information and save the changes.</p>

			</div>


			<div class="project-info">

				<div class="project-icon">📁</div>

				<div>

					<small>PROJECT ID</small>

					<h3>
						#<%=project.getProjectId()%></h3>

				</div>

			</div>


			<form action="<%=cp%>/projects" method="post">

				<input type="hidden" name="action" value="update"> <input
					type="hidden" name="projectId" value="<%=project.getProjectId()%>">


				<div class="form-group">

					<label for="projectName"> Project Name </label> <input type="text"
						id="projectName" name="projectName"
						value="<%=project.getProjectName() == null ? ""
		: project.getProjectName().replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
				.replace("\"", "&quot;").replace("'", "&#x27;")%>"
						maxlength="100" required>

				</div>


				<div class="form-group">

					<label for="description"> Project Description </label>

					<textarea id="description" name="description" maxlength="1000"
						placeholder="Enter project description" required><%=project.getDescription() == null ? ""
		: project.getDescription().replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
				.replace("\"", "&quot;").replace("'", "&#x27;")%></textarea>

				</div>


				<div class="button-group">

					<button type="submit" class="save-btn">✓ Save Changes</button>

					<a href="<%=cp%>/projects" class="cancel-btn"> Cancel </a>

				</div>

			</form>

		</div>

	</div>


	<div class="footer">© 2026 BugTrace | Software Bug Tracking &
		Debugging Platform</div>

</body>
</html>