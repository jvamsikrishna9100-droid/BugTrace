<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.bugtrace.model.Bug"%>
<%@ page import="com.bugtrace.model.BugDetails"%>

<%
if (session.getAttribute("userId") == null || !"ADMIN".equals(session.getAttribute("role"))) {
	response.sendRedirect(request.getContextPath() + "/login.jsp");
	return;
}

Bug bug = (Bug) request.getAttribute("bug");
BugDetails bugDetails = (BugDetails) request.getAttribute("bugDetails");

if (bug == null || bugDetails == null) {
	response.sendRedirect(request.getContextPath() + "/adminBugs");
	return;
}

String contextPath = request.getContextPath();

String severity = bug.getSeverity() == null ? "" : bug.getSeverity();
String priority = bug.getPriority() == null ? "" : bug.getPriority();
String status = bug.getStatus() == null ? "" : bug.getStatus();

String severityClass = severity.toLowerCase();
String priorityClass = priority.toLowerCase();
String statusClass = status.toLowerCase().replace("_", "-");

java.text.SimpleDateFormat dateFormat = new java.text.SimpleDateFormat("dd MMM yyyy, hh:mm a");

String createdAt = bug.getCreatedAt() == null ? "Not available" : dateFormat.format(bug.getCreatedAt());

String updatedAt = bug.getUpdatedAt() == null ? "Not available" : dateFormat.format(bug.getUpdatedAt());

String projectName = bugDetails.getProjectName();
String reporterName = bugDetails.getReporterName();
String developerName = bugDetails.getDeveloperName();

String description = bug.getDescription() == null ? "No description provided" : bug.getDescription();

String steps = bug.getStepsToReproduce() == null || bug.getStepsToReproduce().trim().isEmpty()
		? "No reproduction steps provided"
		: bug.getStepsToReproduce();

String title = bug.getTitle() == null ? "" : bug.getTitle();

java.util.function.Function<String, String> esc = value -> {
	if (value == null)
		return "";
	return value.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;").replace("'",
	"&#39;");
};
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>BugTrace | Bug Details</title>

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Arial, sans-serif;
	background: #f4f5fb;
	color: #252b42;
}

.navbar {
	background: linear-gradient(120deg, #30216f, #7045c5);
	color: white;
	padding: 20px 7%;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.logo {
	font-size: 23px;
	font-weight: 700;
}

.nav-link {
	text-decoration: none;
	color: white;
	background: rgba(255, 255, 255, 0.16);
	padding: 10px 18px;
	border-radius: 9px;
	transition: 0.3s;
}

.nav-link:hover {
	background: white;
	color: #5936a8;
}

.container {
	max-width: 1150px;
	margin: 35px auto;
	padding: 0 20px;
}

.hero {
	background: linear-gradient(120deg, #4c2c99, #8756d8);
	color: white;
	padding: 30px;
	border-radius: 18px;
	margin-bottom: 25px;
	box-shadow: 0 10px 25px rgba(76, 44, 153, 0.18);
}

.hero h1 {
	font-size: 27px;
	margin-bottom: 10px;
	overflow-wrap: anywhere;
}

.hero p {
	opacity: 0.9;
	line-height: 1.6;
}

.bug-id {
	display: inline-block;
	background: rgba(255, 255, 255, 0.2);
	padding: 7px 13px;
	border-radius: 7px;
	margin-bottom: 14px;
	font-weight: 600;
}

.card {
	background: white;
	padding: 25px;
	border-radius: 15px;
	margin-bottom: 22px;
	box-shadow: 0 5px 20px rgba(30, 35, 80, 0.06);
	border: 1px solid #ececf5;
}

.card h2 {
	font-size: 19px;
	margin-bottom: 22px;
	color: #49318b;
}

.info-grid {
	display: grid;
	grid-template-columns: repeat(3, 1fr);
	gap: 20px;
}

.info-item {
	background: #f8f7fd;
	padding: 17px;
	border-radius: 11px;
	border-left: 4px solid #7950c9;
}

.label {
	display: block;
	color: #777b91;
	font-size: 12px;
	font-weight: 600;
	margin-bottom: 9px;
	text-transform: uppercase;
	letter-spacing: 0.5px;
}

.value {
	font-size: 15px;
	font-weight: 600;
	color: #292d45;
	overflow-wrap: anywhere;
}

.badge {
	display: inline-block;
	padding: 7px 13px;
	border-radius: 20px;
	font-size: 12px;
	font-weight: 700;
}

.low {
	background: #dcfce7;
	color: #15803d;
}

.medium {
	background: #fef3c7;
	color: #a16207;
}

.high {
	background: #ffedd5;
	color: #c2410c;
}

.critical {
	background: #fee2e2;
	color: #b91c1c;
}

.new, .assigned {
	background: #dbeafe;
	color: #1d4ed8;
}

.in-progress {
	background: #ede9fe;
	color: #6d28d9;
}

.fixed, .verified, .closed {
	background: #dcfce7;
	color: #15803d;
}

.ready-for-testing {
	background: #cffafe;
	color: #0e7490;
}

.reopened {
	background: #fee2e2;
	color: #b91c1c;
}

.content-box {
	background: #f8f7fd;
	padding: 20px;
	border-radius: 11px;
	line-height: 1.8;
	white-space: pre-wrap;
	overflow-wrap: anywhere;
	color: #454a61;
}

.date-grid {
	display: grid;
	grid-template-columns: 1fr 1fr;
	gap: 20px;
}

.date-item {
	padding: 18px;
	background: #f8f7fd;
	border-radius: 10px;
}

.actions {
	display: flex;
	gap: 13px;
	flex-wrap: wrap;
	margin-top: 25px;
}

.btn {
	text-decoration: none;
	padding: 12px 20px;
	border-radius: 9px;
	font-weight: 600;
	transition: 0.3s;
}

.btn-primary {
	background: #6540b5;
	color: white;
}

.btn-primary:hover {
	background: #49278e;
	transform: translateY(-2px);
}

.btn-secondary {
	background: #e9e6f5;
	color: #51358d;
}

.btn-secondary:hover {
	background: #dcd5f0;
}

footer {
	text-align: center;
	color: #85889b;
	padding: 25px;
	font-size: 13px;
}

@media ( max-width : 750px) {
	.info-grid {
		grid-template-columns: repeat(2, 1fr);
	}
}

@media ( max-width : 500px) {
	.info-grid, .date-grid {
		grid-template-columns: 1fr;
	}
	.hero h1 {
		font-size: 22px;
	}
	.card {
		padding: 18px;
	}
	.navbar {
		padding: 17px 5%;
	}
}
</style>
</head>

<body>

	<header class="navbar">
		<div class="logo">🐞 BugTrace</div>

		<a class="nav-link" href="<%=contextPath%>/dashboard.jsp"> ←
			Dashboard </a>
	</header>

	<main class="container">

		<section class="hero">

			<span class="bug-id"> Bug #<%=bug.getBugId()%>
			</span>

			<h1>
				🐞
				<%=esc.apply(title)%></h1>

			<p>Detailed information and tracking history for this reported
				bug.</p>

		</section>


		<section class="card">

			<h2>📋 Bug Overview</h2>

			<div class="info-grid">

				<div class="info-item">
					<span class="label">Bug ID</span> <span class="value">#<%=bug.getBugId()%></span>
				</div>

				<div class="info-item">
					<span class="label">Severity</span> <span
						class="badge <%=severityClass%>"> <%=esc.apply(severity)%>
					</span>
				</div>

				<div class="info-item">
					<span class="label">Priority</span> <span
						class="badge <%=priorityClass%>"> <%=esc.apply(priority)%>
					</span>
				</div>

				<div class="info-item">
					<span class="label">Current Status</span> <span
						class="badge <%=statusClass%>"> <%=esc.apply(status.replace("_", " "))%>
					</span>
				</div>

				<div class="info-item">
					<span class="label">Project</span> <span class="value"> <%=esc.apply(projectName)%>
					</span>
				</div>

				<div class="info-item">
					<span class="label">Reported By</span> <span class="value">
						<%=esc.apply(reporterName)%>
					</span>
				</div>

				<div class="info-item">
					<span class="label">Assigned Developer</span> <span class="value">
						<%=developerName == null ? "Not Assigned" : esc.apply(developerName)%>
					</span>
				</div>

			</div>

		</section>


		<section class="card">

			<h2>📝 Bug Description</h2>

			<div class="content-box"><%=esc.apply(description)%></div>

		</section>


		<section class="card">

			<h2>🔄 Steps to Reproduce</h2>

			<div class="content-box"><%=esc.apply(steps)%></div>

		</section>


		<section class="card">

			<h2>🕒 Timeline Information</h2>

			<div class="date-grid">

				<div class="date-item">
					<span class="label">Created At</span> <span class="value"> <%=createdAt%>
					</span>
				</div>

				<div class="date-item">
					<span class="label">Last Updated</span> <span class="value">
						<%=updatedAt%>
					</span>
				</div>

			</div>

		</section>


		<div class="actions">

			<a href="<%=contextPath%>/adminBugs" class="btn btn-primary"> ←
				Back to All Bugs </a> <a href="<%=contextPath%>/dashboard.jsp"
				class="btn btn-secondary"> Dashboard </a>

		</div>

	</main>

	<footer> © 2026 BugTrace | Software Bug Tracking & Debugging
		Platform </footer>

</body>
</html>