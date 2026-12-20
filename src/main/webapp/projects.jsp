<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.bugtrace.model.Project"%>

<%
if (session.getAttribute("userId") == null || !"ADMIN".equals(session.getAttribute("role"))) {

	response.sendRedirect("login.jsp");
	return;
}

List<Project> projects = (List<Project>) request.getAttribute("projects");

String success = request.getParameter("success");
String updated = request.getParameter("updated");
String error = request.getParameter("error");

String contextPath = request.getContextPath();
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>BugTrace | Manage Projects</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Arial, sans-serif;
	background: #f5f3ff;
	color: #1e1b4b;
}

/* HEADER */
.header {
	background: linear-gradient(120deg, #312e81, #6d28d9, #9333ea);
	padding: 22px 6%;
	display: flex;
	justify-content: space-between;
	align-items: center;
	flex-wrap: wrap;
	gap: 15px;
	color: white;
	box-shadow: 0 5px 20px rgba(49, 46, 129, 0.2);
}

.logo {
	font-size: 24px;
	font-weight: 750;
}

.header a {
	color: white;
	text-decoration: none;
	padding: 11px 19px;
	background: rgba(255, 255, 255, 0.16);
	border: 1px solid rgba(255, 255, 255, 0.3);
	border-radius: 9px;
	transition: 0.3s;
}

.header a:hover {
	background: white;
	color: #5b21b6;
	transform: translateY(-2px);
}

/* MAIN CONTAINER */
.container {
	max-width: 1250px;
	width: 92%;
	margin: 38px auto;
}

/* INTRO */
.intro {
	margin-bottom: 28px;
}

.intro h1 {
	font-size: 30px;
	color: #312e81;
	margin-bottom: 9px;
}

.intro p {
	color: #64748b;
	font-size: 15px;
}

/* MESSAGES */
.message {
	padding: 15px 18px;
	border-radius: 10px;
	margin-bottom: 20px;
	font-weight: 600;
	animation: slideIn 0.3s ease;
}

.success {
	background: #dcfce7;
	color: #166534;
	border-left: 5px solid #16a34a;
}

.error {
	background: #fee2e2;
	color: #991b1b;
	border-left: 5px solid #dc2626;
}

@
keyframes slideIn {from { opacity:0;
	transform: translateY(-8px);
}

to {
	opacity: 1;
	transform: translateY(0);
}

}

/* CARDS */
.card {
	background: white;
	padding: 28px;
	border-radius: 17px;
	margin-bottom: 27px;
	box-shadow: 0 5px 25px rgba(49, 46, 129, 0.06);
	border: 1px solid #ede9fe;
}

.card-heading {
	display: flex;
	align-items: center;
	gap: 12px;
	margin-bottom: 24px;
}

.card-icon {
	width: 43px;
	height: 43px;
	background: #ede9fe;
	color: #6d28d9;
	border-radius: 11px;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 21px;
}

.card-heading h3 {
	font-size: 20px;
	color: #312e81;
}

/* FORM */
label {
	display: block;
	margin-bottom: 9px;
	font-weight: 650;
	color: #334155;
	font-size: 14px;
}

input, textarea {
	width: 100%;
	padding: 14px;
	margin-bottom: 20px;
	border: 1px solid #ddd6fe;
	border-radius: 10px;
	font-family: inherit;
	font-size: 14px;
	background: #fafaff;
	transition: 0.3s;
}

input:focus, textarea:focus {
	outline: none;
	border-color: #7c3aed;
	background: white;
	box-shadow: 0 0 0 4px rgba(124, 58, 237, 0.1);
}

textarea {
	min-height: 110px;
	resize: vertical;
}

.primary-btn {
	padding: 13px 23px;
	background: linear-gradient(110deg, #4f46e5, #9333ea);
	color: white;
	border: none;
	border-radius: 9px;
	font-size: 14px;
	font-weight: 700;
	cursor: pointer;
	transition: 0.3s;
}

.primary-btn:hover {
	transform: translateY(-2px);
	box-shadow: 0 6px 15px rgba(109, 40, 217, 0.25);
}

/* PROJECT TABLE */
.table-wrapper {
	overflow-x: auto;
	border-radius: 11px;
}

table {
	width: 100%;
	border-collapse: collapse;
	min-width: 800px;
}

th {
	background: #312e81;
	color: white;
	padding: 17px 15px;
	text-align: left;
	font-size: 12px;
	text-transform: uppercase;
	letter-spacing: 0.5px;
}

td {
	padding: 17px 15px;
	border-bottom: 1px solid #ede9fe;
	font-size: 14px;
	color: #475569;
}

tbody tr {
	transition: 0.2s;
}

tbody tr:hover {
	background: #f5f3ff;
}

.project-id {
	background: #ede9fe;
	color: #6d28d9;
	padding: 6px 10px;
	border-radius: 7px;
	font-weight: 700;
	font-size: 12px;
}

.project-name {
	color: #312e81;
	font-weight: 700;
}

.description {
	max-width: 280px;
	line-height: 1.5;
}

/* ACTION BUTTONS */
.action-buttons {
	display: flex;
	align-items: center;
	gap: 9px;
	flex-wrap: wrap;
}

.action-buttons form {
	margin: 0;
}

.edit-btn, .manage-btn {
	display: inline-block;
	padding: 10px 13px;
	border-radius: 8px;
	text-decoration: none;
	font-size: 12px;
	font-weight: 700;
	border: none;
	cursor: pointer;
	transition: 0.3s;
	white-space: nowrap;
}

.edit-btn {
	background: #ede9fe;
	color: #5b21b6;
}

.edit-btn:hover {
	background: #5b21b6;
	color: white;
	transform: translateY(-2px);
}

.manage-btn {
	background: #dcfce7;
	color: #166534;
}

.manage-btn:hover {
	background: #15803d;
	color: white;
	transform: translateY(-2px);
}

/* EMPTY STATE */
.empty {
	text-align: center;
	padding: 45px 20px;
	color: #64748b;
}

.empty-icon {
	font-size: 45px;
	margin-bottom: 12px;
}

.empty h3 {
	color: #312e81;
	margin-bottom: 8px;
}

.empty p {
	font-size: 14px;
}

/* FOOTER */
.footer {
	background: #1e1b4b;
	color: #ddd6fe;
	text-align: center;
	padding: 23px 15px;
	margin-top: 45px;
	font-size: 13px;
}

/* RESPONSIVE */
@media ( max-width : 650px) {
	.header {
		padding: 20px;
	}
	.logo {
		font-size: 20px;
	}
	.container {
		width: 94%;
		margin: 25px auto;
	}
	.intro h1 {
		font-size: 25px;
	}
	.card {
		padding: 19px;
	}
	.card-heading h3 {
		font-size: 18px;
	}
	.primary-btn {
		width: 100%;
	}
}
</style>

</head>

<body>

	<!-- HEADER -->

	<div class="header">

		<div class="logo">🐞 BugTrace | Admin Panel</div>

		<a href="<%=contextPath%>/dashboard.jsp"> ← Dashboard </a>

	</div>

	<div class="container">

		<!-- INTRO -->

		<div class="intro">

			<h1>📁 Project Management</h1>

			<p>Create, view and manage your software development projects.</p>

		</div>

		<!-- SUCCESS AND ERROR MESSAGES -->

		<%
		if ("true".equals(success)) {
		%>

		<div class="message success">✓ Project created successfully!</div>

		<%
		}
		%>

		<%
		if ("true".equals(updated)) {
		%>

		<div class="message success">✓ Project updated successfully!</div>

		<%
		}
		%>

		<%
		if ("emptyName".equals(error)) {
		%>

		<div class="message error">⚠ Project name cannot be empty.</div>

		<%
		}
		%>

		<%
		if ("updateFailed".equals(error)) {
		%>

		<div class="message error">⚠ Unable to update project.</div>

		<%
		}
		%>

		<!-- CREATE PROJECT -->

		<div class="card">

			<div class="card-heading">

				<div class="card-icon">➕</div>

				<h3>Create New Project</h3>

			</div>

			<form action="<%=contextPath%>/projects" method="post">

				<label>Project Name</label> <input type="text" name="projectName"
					maxlength="150" placeholder="Enter project name" required>

				<label>Project Description</label>

				<textarea name="description" placeholder="Describe your project..."></textarea>

				<button type="submit" class="primary-btn">+ Create Project
				</button>

			</form>

		</div>

		<!-- EXISTING PROJECTS -->

		<div class="card">

			<div class="card-heading">

				<div class="card-icon">📋</div>

				<h3>Existing Projects</h3>

			</div>

			<div class="table-wrapper">

				<table>

					<thead>

						<tr>
							<th>Project ID</th>
							<th>Project Name</th>
							<th>Description</th>
							<th>Created By</th>
							<th>Actions</th>
						</tr>

					</thead>

					<tbody>

						<%
						if (projects != null && !projects.isEmpty()) {

							for (Project project : projects) {
						%>

						<tr>

							<td><span class="project-id"> #<%=project.getProjectId()%>
							</span></td>

							<td><span class="project-name"> <%=project.getProjectName()%>
							</span></td>

							<td>
								<div class="description">
									<%=project.getDescription()%>
								</div>
							</td>

							<td><%=project.getCreatedBy()%></td>

							<td>

								<div class="action-buttons">

									<!-- EDIT PROJECT -->

									<form action="<%=contextPath%>/projects" method="get">

										<input type="hidden" name="editId"
											value="<%=project.getProjectId()%>">

										<button type="submit" class="edit-btn">✏️ Edit</button>

									</form>

									<!-- MANAGE MEMBERS -->

									<a class="manage-btn"
										href="<%=contextPath%>/projectMembers?projectId=<%=project.getProjectId()%>">

										👥 Manage Members </a>

								</div>

							</td>

						</tr>

						<%
						}

						} else {
						%>

						<tr>

							<td colspan="5" class="empty">

								<div class="empty-icon">📂</div>

								<h3>No Projects Available</h3>

								<p>Create your first project using the form above.</p>

							</td>

						</tr>

						<%
						}
						%>

					</tbody>

				</table>

			</div>

		</div>

	</div>

	<!-- FOOTER -->

	<footer class="footer"> © 2026 BugTrace | Software Bug
		Tracking & Debugging Platform </footer>

</body>
</html>