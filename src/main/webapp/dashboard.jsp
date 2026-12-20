<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.bugtrace.model.DashboardStats"%>

<%
if (session.getAttribute("userId") == null) {
	response.sendRedirect(request.getContextPath() + "/login.jsp");
	return;
}

String role = (String) session.getAttribute("role");
String fullName = (String) session.getAttribute("fullName");

String cp = request.getContextPath();

if (role == null) {
	response.sendRedirect(cp + "/login.jsp");
	return;
}

if (!"ADMIN".equals(role) && !"DEVELOPER".equals(role) && !"TESTER".equals(role)) {
	response.sendError(403);
	return;
}

DashboardStats stats = (DashboardStats) request.getAttribute("dashboardStats");

String theme = "ADMIN".equals(role) ? "admin" : "DEVELOPER".equals(role) ? "developer" : "tester";

String roleLabel = "ADMIN".equals(role) ? "Administrator" : "DEVELOPER".equals(role) ? "Developer" : "Tester";
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>BugTrace | Dashboard</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Arial, sans-serif;
	background: #f4f6fb;
	color: #1e293b;
}

/* Header */
.header {
	padding: 20px 6%;
	color: white;
	display: flex;
	justify-content: space-between;
	align-items: center;
	flex-wrap: wrap;
	gap: 15px;
}

.admin .header {
	background: linear-gradient(120deg, #312e81, #6d28d9, #9333ea);
}

.developer .header {
	background: linear-gradient(120deg, #1e3a8a, #2563eb, #0ea5e9);
}

.tester .header {
	background: linear-gradient(120deg, #14532d, #16a34a, #059669);
}

.logo {
	font-size: 25px;
	font-weight: 800;
}

.header-right {
	display: flex;
	align-items: center;
	gap: 15px;
}

.role-label {
	padding: 8px 14px;
	background: rgba(255, 255, 255, 0.2);
	border-radius: 20px;
	font-size: 12px;
	font-weight: 700;
}

.logout {
	color: white;
	text-decoration: none;
	padding: 10px 18px;
	border-radius: 8px;
	background: rgba(255, 255, 255, 0.18);
	transition: 0.3s;
}

.logout:hover {
	background: white;
	color: #312e81;
}

/* Container */
.container {
	max-width: 1250px;
	margin: 40px auto;
	padding: 0 22px;
}

/* Welcome */
.welcome {
	background: white;
	padding: 30px;
	border-radius: 17px;
	margin-bottom: 30px;
	box-shadow: 0 5px 20px rgba(0, 0, 0, 0.04);
}

.welcome h1 {
	font-size: 29px;
	margin-bottom: 10px;
}

.admin .welcome h1 {
	color: #5b21b6;
}

.developer .welcome h1 {
	color: #1d4ed8;
}

.tester .welcome h1 {
	color: #15803d;
}

.welcome p {
	color: #64748b;
	font-size: 15px;
	line-height: 1.6;
}

.account-info {
	margin-top: 18px;
	display: inline-block;
	padding: 9px 15px;
	border-radius: 8px;
	background: #f1f5f9;
	font-size: 13px;
	color: #475569;
}

/* Section Heading */
.section-heading {
	font-size: 21px;
	margin-bottom: 20px;
	color: #334155;
}

/* Statistics */
.stats-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(155px, 1fr));
	gap: 17px;
	margin-bottom: 35px;
}

.stat-card {
	background: white;
	padding: 22px;
	border-radius: 14px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.04);
	border-left: 5px solid #7c3aed;
	transition: 0.3s;
}

.stat-card:hover {
	transform: translateY(-5px);
	box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
}

.stat-card h3 {
	color: #64748b;
	font-size: 13px;
	margin-bottom: 13px;
}

.stat-card .number {
	font-size: 30px;
	font-weight: 800;
	color: #312e81;
}

/* Workspace */
.workspace-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
	gap: 22px;
}

.workspace-card {
	background: white;
	padding: 27px;
	border-radius: 16px;
	box-shadow: 0 5px 18px rgba(0, 0, 0, 0.04);
	border: 1px solid #edf0f5;
	transition: 0.3s;
}

.workspace-card:hover {
	transform: translateY(-5px);
	box-shadow: 0 10px 25px rgba(0, 0, 0, 0.08);
}

.icon {
	font-size: 36px;
	margin-bottom: 17px;
}

.workspace-card h3 {
	font-size: 18px;
	margin-bottom: 10px;
	color: #334155;
}

.workspace-card p {
	font-size: 14px;
	color: #64748b;
	line-height: 1.6;
	margin-bottom: 20px;
}

.workspace-card a {
	display: inline-block;
	text-decoration: none;
	color: white;
	padding: 11px 17px;
	border-radius: 8px;
	font-size: 13px;
	font-weight: 700;
	transition: 0.3s;
}

.admin .workspace-card a {
	background: linear-gradient(110deg, #6d28d9, #9333ea);
}

.developer .workspace-card a {
	background: linear-gradient(110deg, #2563eb, #0ea5e9);
}

.tester .workspace-card a {
	background: linear-gradient(110deg, #16a34a, #059669);
}

.workspace-card a:hover {
	opacity: 0.85;
	transform: translateY(-2px);
}

/* Footer */
.footer {
	text-align: center;
	padding: 28px 15px;
	margin-top: 40px;
	color: #94a3b8;
	font-size: 13px;
}

/* Responsive */
@media ( max-width : 600px) {
	.header {
		padding: 20px;
	}
	.logo {
		font-size: 21px;
	}
	.container {
		margin: 25px auto;
		padding: 0 13px;
	}
	.welcome {
		padding: 22px;
	}
	.welcome h1 {
		font-size: 23px;
	}
	.header-right {
		width: 100%;
		justify-content: space-between;
	}
}
</style>

</head>

<body class="<%=theme%>">

	<div class="header">

		<div class="logo">🐞 BugTrace</div>

		<div class="header-right">

			<span class="role-label"> <%=roleLabel%>
			</span> <a href="<%=cp%>/logout" class="logout"> Logout ↗ </a>

		</div>

	</div>


	<div class="container">

		<div class="welcome">

			<h1>
				Welcome,
				<%=fullName == null ? "User" : fullName%>! 👋
			</h1>

			<p>
				Welcome to your BugTrace
				<%=roleLabel%>
				dashboard. Manage your workspace and track software bug progress.
			</p>

			<div class="account-info">
				Account Role: <strong><%=role%></strong>
			</div>

		</div>


		<%
		if ("ADMIN".equals(role)) {
		%>

		<h2 class="section-heading">📊 Dashboard Statistics</h2>

		<div class="stats-grid">

			<div class="stat-card">
				<h3>Total Bugs</h3>
				<div class="number">
					<%=stats != null ? stats.getTotalBugs() : 0%>
				</div>
			</div>

			<div class="stat-card">
				<h3>New Bugs</h3>
				<div class="number">
					<%=stats != null ? stats.getNewBugs() : 0%>
				</div>
			</div>

			<div class="stat-card">
				<h3>Assigned Bugs</h3>
				<div class="number">
					<%=stats != null ? stats.getAssignedBugs() : 0%>
				</div>
			</div>

			<div class="stat-card">
				<h3>In Progress</h3>
				<div class="number">
					<%=stats != null ? stats.getInProgressBugs() : 0%>
				</div>
			</div>

			<div class="stat-card">
				<h3>Fixed Bugs</h3>
				<div class="number">
					<%=stats != null ? stats.getFixedBugs() : 0%>
				</div>
			</div>

			<div class="stat-card">
				<h3>Verified Bugs</h3>
				<div class="number">
					<%=stats != null ? stats.getVerifiedBugs() : 0%>
				</div>
			</div>

			<div class="stat-card">
				<h3>Closed Bugs</h3>
				<div class="number">
					<%=stats != null ? stats.getClosedBugs() : 0%>
				</div>
			</div>

		</div>


		<h2 class="section-heading">🛠 Administrator Workspace</h2>

		<div class="workspace-grid">

			<div class="workspace-card">
				<div class="icon">📁</div>
				<h3>Project Management</h3>
				<p>Create, edit and manage your software projects.</p>
				<a href="<%=cp%>/projects">Manage Projects →</a>
			</div>

			<div class="workspace-card">
				<div class="icon">👥</div>
				<h3>Member Management</h3>
				<p>Register developers and testers and manage project members.</p>
				<a href="<%=cp%>/registerMember">Manage Members →</a>
			</div>

			<div class="workspace-card">
				<div class="icon">🐞</div>
				<h3>Bug Management</h3>
				<p>View reported bugs, search and monitor their progress.</p>
				<a href="<%=cp%>/adminBugs">View All Bugs →</a>
			</div>

		</div>


		<%
		} else if ("DEVELOPER".equals(role)) {
		%>


		<h2 class="section-heading">💻 Developer Workspace</h2>

		<div class="workspace-grid">

			<div class="workspace-card">
				<div class="icon">🐞</div>
				<h3>Assigned Bugs</h3>
				<p>View your assigned bugs and work on resolving reported
					issues.</p>
				<a href="<%=cp%>/developerAssignedBugs"> View Assigned Bugs → </a>
			</div>

		</div>


		<%
		} else if ("TESTER".equals(role)) {
		%>


		<h2 class="section-heading">🧪 Tester Workspace</h2>

		<div class="workspace-grid">

			<div class="workspace-card">
				<div class="icon">📝</div>
				<h3>Report a Bug</h3>
				<p>Report newly discovered software issues to your development
					team.</p>
				<a href="<%=cp%>/reportBug"> Report Bug → </a>
			</div>

			<div class="workspace-card">
				<div class="icon">📋</div>
				<h3>My Reported Bugs</h3>
				<p>View and monitor the bugs you have reported.</p>
				<a href="<%=cp%>/myReportedBugs"> View My Bugs → </a>
			</div>

			<div class="workspace-card">
				<div class="icon">✅</div>
				<h3>Bug Verification</h3>
				<p>Verify fixed bugs or reopen issues that still need attention.</p>
				<a href="<%=cp%>/testerVerification"> Verify Bugs → </a>
			</div>

		</div>

		<%
		}
		%>

	</div>


	<div class="footer">© 2026 BugTrace | Software Bug Tracking &
		Debugging Platform</div>

</body>
</html>