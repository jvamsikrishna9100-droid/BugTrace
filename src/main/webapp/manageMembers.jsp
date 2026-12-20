<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.bugtrace.model.ProjectMember"%>

<%@ page import="java.util.List"%>
<%@ page import="com.bugtrace.model.Project"%>
<%@ page import="com.bugtrace.model.User"%>

<%!private String escapeHtml(String value) {
		if (value == null)
			return "";

		return value.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;")
				.replace("'", "&#x27;");
	}%>

<%
if (session.getAttribute("userId") == null || !"ADMIN".equals(session.getAttribute("role"))) {

	response.sendRedirect(request.getContextPath() + "/login.jsp");
	return;
}

Project project = (Project) request.getAttribute("project");

List<User> members = (List<User>) request.getAttribute("members");

List<User> availableUsers = (List<User>) request.getAttribute("availableUsers");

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

<title>BugTrace | Manage Members</title>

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
	max-width: 1150px;
	margin: 38px auto;
	padding: 0 22px;
}

/* Introduction */
.intro {
	margin-bottom: 27px;
}

.intro h1 {
	font-size: 29px;
	color: #4c1d95;
	margin-bottom: 9px;
}

.intro p {
	color: #64748b;
	font-size: 14px;
	line-height: 1.6;
}

/* Project Card */
.project-card {
	background: linear-gradient(120deg, #4c1d95, #7c3aed);
	color: white;
	padding: 25px;
	border-radius: 15px;
	margin-bottom: 27px;
	box-shadow: 0 6px 18px rgba(109, 40, 217, 0.15);
}

.project-card small {
	color: #ddd6fe;
	font-size: 12px;
	font-weight: 700;
}

.project-card h2 {
	font-size: 22px;
	margin: 8px 0;
}

.project-card p {
	color: #ede9fe;
	font-size: 13px;
	line-height: 1.6;
}

/* Sections */
.section {
	background: white;
	padding: 27px;
	border-radius: 16px;
	margin-bottom: 25px;
	border: 1px solid #eeeaf8;
	box-shadow: 0 5px 18px rgba(0, 0, 0, 0.04);
}

.section-heading {
	color: #4c1d95;
	font-size: 19px;
	margin-bottom: 21px;
}

/* Add Member Form */
.add-form {
	display: flex;
	flex-wrap: wrap;
	gap: 13px;
	align-items: end;
}

.form-group {
	flex: 1;
	min-width: 220px;
}

.form-group label {
	display: block;
	color: #475569;
	font-size: 13px;
	font-weight: 700;
	margin-bottom: 9px;
}

.form-group select {
	width: 100%;
	padding: 13px;
	border: 1px solid #d8d9e5;
	border-radius: 9px;
	background: white;
	font-size: 14px;
	outline: none;
}

.form-group select:focus {
	border-color: #7c3aed;
	box-shadow: 0 0 0 3px rgba(124, 58, 237, 0.12);
}

/* Buttons */
.add-btn, .remove-btn {
	border: none;
	text-decoration: none;
	display: inline-block;
	padding: 12px 19px;
	border-radius: 8px;
	color: white;
	font-size: 13px;
	font-weight: 700;
	cursor: pointer;
	transition: 0.3s;
}

.add-btn {
	background: linear-gradient(110deg, #6d28d9, #9333ea);
}

.remove-btn {
	background: linear-gradient(110deg, #dc2626, #ef4444);
}

.add-btn:hover, .remove-btn:hover {
	transform: translateY(-2px);
	box-shadow: 0 5px 12px rgba(0, 0, 0, 0.15);
}

/* Member Count */
.member-count {
	display: inline-block;
	background: #f3e8ff;
	color: #7e22ce;
	padding: 7px 13px;
	border-radius: 20px;
	font-size: 12px;
	font-weight: 800;
	margin-bottom: 17px;
}

/* Table */
.table-wrapper {
	width: 100%;
	overflow-x: auto;
	border: 1px solid #eeeaf8;
	border-radius: 11px;
}

table {
	width: 100%;
	min-width: 650px;
	border-collapse: collapse;
}

thead {
	background: #4c1d95;
	color: white;
}

th {
	text-align: left;
	padding: 15px;
	font-size: 12px;
	text-transform: uppercase;
	letter-spacing: 0.4px;
}

td {
	padding: 15px;
	border-bottom: 1px solid #edf0f5;
	font-size: 13px;
}

tbody tr:hover {
	background: #faf5ff;
}

tbody tr:last-child td {
	border-bottom: none;
}

.member-name {
	font-weight: 700;
	color: #334155;
}

.role-badge {
	display: inline-block;
	padding: 6px 11px;
	border-radius: 20px;
	font-size: 11px;
	font-weight: 800;
}

.developer {
	background: #dbeafe;
	color: #1d4ed8;
}

.tester {
	background: #dcfce7;
	color: #166534;
}

/* Empty State */
.empty {
	text-align: center;
	padding: 35px 15px;
	color: #64748b;
}

.empty-icon {
	font-size: 38px;
	margin-bottom: 10px;
}

.empty h3 {
	color: #334155;
	margin-bottom: 7px;
	font-size: 17px;
}

.empty p {
	font-size: 13px;
}

/* Footer */
.footer {
	text-align: center;
	margin: 30px 0 15px;
	color: #94a3b8;
	font-size: 13px;
}

/* Responsive */
@media ( max-width : 650px) {
	.header {
		padding: 19px;
	}
	.container {
		margin: 25px auto;
		padding: 0 13px;
	}
	.section {
		padding: 18px;
	}
	.intro h1 {
		font-size: 24px;
	}
	.add-form {
		flex-direction: column;
		align-items: stretch;
	}
	.form-group {
		width: 100%;
	}
	.add-btn {
		width: 100%;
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

		<div class="intro">

			<h1>👥 Project Member Management</h1>

			<p>Add developers and testers to your project and manage your
				project team.</p>

		</div>


		<div class="project-card">

			<small>PROJECT INFORMATION</small>

			<h2>
				📁
				<%=escapeHtml(project.getProjectName())%>
			</h2>

			<p>
				Project ID: #<%=project.getProjectId()%>
			</p>

			<p>
				<%=escapeHtml(project.getDescription())%>
			</p>

		</div>


		<!-- Add Member Section -->

		<div class="section">

			<h2 class="section-heading">➕ Add New Member</h2>


			<%
			if (availableUsers != null && !availableUsers.isEmpty()) {
			%>

			<form action="<%=cp%>/projectMembers" method="post" class="add-form">

				<input type="hidden" name="action" value="add"> <input
					type="hidden" name="projectId" value="<%=project.getProjectId()%>">


				<div class="form-group">

					<label for="userId"> Select Developer or Tester </label> <select
						name="userId" id="userId" required>

						<option value="">-- Select Team Member --</option>

						<%
						for (Object item : availableUsers) {
							ProjectMember user = (ProjectMember) item;
						%>
						<option value="<%=user.getUserId()%>">
							<%=user.getFullName()%> -
							<%=user.getRole()%>
						</option>
						<%
						}
						%>

					</select>

				</div>


				<button type="submit" class="add-btn">+ Add Member</button>

			</form>

			<%
			} else {
			%>

			<div class="empty">

				<div class="empty-icon">👥</div>

				<h3>No Available Members</h3>

				<p>All registered developers and testers are already assigned to
					this project.</p>

			</div>

			<%
			}
			%>

		</div>


		<!-- Existing Members -->

		<div class="section">

			<h2 class="section-heading">👨‍💻 Current Project Members</h2>


			<span class="member-count"> <%=members != null ? members.size() : 0%>
				Members
			</span>


			<div class="table-wrapper">

				<table>

					<thead>

						<tr>
							<th>Member ID</th>
							<th>Full Name</th>
							<th>Email</th>
							<th>Role</th>
							<th>Action</th>
						</tr>

					</thead>


					<tbody>

						<%
						if (members != null && !members.isEmpty()) {

							for (Object item : members) {

								ProjectMember user = (ProjectMember) item;

								String roleClass = "DEVELOPER".equals(user.getRole()) ? "developer" : "tester";
						%>
						<tr>

							<td>#<%=user.getUserId()%>
							</td>

							<td class="member-name"><%=escapeHtml(user.getFullName())%>
							</td>

							<td><%=escapeHtml(user.getEmail())%></td>

							<td><span class="role-badge <%=roleClass%>"> <%=escapeHtml(user.getRole())%>
							</span></td>

							<td>

								<form action="<%=cp%>/projectMembers" method="post"
									onsubmit="return confirm('Are you sure you want to remove this member from the project?');">

									<input type="hidden" name="action" value="remove"> <input
										type="hidden" name="projectId"
										value="<%=project.getProjectId()%>"> <input
										type="hidden" name="memberId" value="<%=user.getUserId()%>">

									<button type="submit" class="remove-btn">✖ Remove</button>

								</form>

							</td>

						</tr>

						<%
						}

						} else {
						%>

						<tr>

							<td colspan="5">

								<div class="empty">

									<div class="empty-icon">📭</div>

									<h3>No Project Members</h3>

									<p>Add developers or testers to this project.</p>

								</div>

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


	<div class="footer">© 2026 BugTrace | Software Bug Tracking &
		Debugging Platform</div>

</body>
</html>