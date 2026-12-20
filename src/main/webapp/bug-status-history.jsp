<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.bugtrace.model.Bug"%>
<%@ page import="com.bugtrace.model.BugStatusHistory"%>

<%
if (session.getAttribute("userId") == null || !"ADMIN".equals(session.getAttribute("role"))) {
	response.sendRedirect(request.getContextPath() + "/login.jsp");
	return;
}

Bug bug = (Bug) request.getAttribute("bug");

List<BugStatusHistory> historyList = (List<BugStatusHistory>) request.getAttribute("historyList");

if (bug == null) {
	response.sendRedirect(request.getContextPath() + "/adminBugs");
	return;
}

if (historyList == null) {
	historyList = new java.util.ArrayList<>();
}

String contextPath = request.getContextPath();

String status = bug.getStatus() == null ? "" : bug.getStatus();

String statusClass = status.toLowerCase().replace("_", "-");

java.text.SimpleDateFormat dateFormat = new java.text.SimpleDateFormat("dd MMM yyyy, hh:mm a");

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

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>BugTrace | Bug Status History</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Arial, sans-serif;
	background: #f4f5fb;
	color: #292d45;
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
	color: white;
	text-decoration: none;
	padding: 10px 17px;
	background: rgba(255, 255, 255, 0.16);
	border-radius: 9px;
}

.nav-link:hover {
	background: white;
	color: #5936a8;
}

.container {
	max-width: 1100px;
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
}

.hero p {
	opacity: 0.9;
}

.bug-card, .history-card {
	background: white;
	padding: 25px;
	border-radius: 15px;
	margin-bottom: 22px;
	box-shadow: 0 5px 20px rgba(30, 35, 80, 0.06);
	border: 1px solid #ececf5;
}

.bug-card h2, .history-card h2 {
	font-size: 19px;
	margin-bottom: 20px;
	color: #49318b;
}

.bug-info {
	display: grid;
	grid-template-columns: repeat(3, 1fr);
	gap: 17px;
}

.info-item {
	background: #f8f7fd;
	padding: 17px;
	border-radius: 10px;
	border-left: 4px solid #7950c9;
}

.label {
	display: block;
	font-size: 12px;
	color: #777b91;
	font-weight: 600;
	margin-bottom: 8px;
	text-transform: uppercase;
}

.value {
	font-size: 15px;
	font-weight: 600;
	overflow-wrap: anywhere;
}

.badge {
	display: inline-block;
	padding: 7px 13px;
	border-radius: 20px;
	font-size: 12px;
	font-weight: 700;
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

.timeline {
	position: relative;
	padding-left: 35px;
}

.timeline::before {
	content: "";
	position: absolute;
	left: 10px;
	top: 8px;
	bottom: 8px;
	width: 3px;
	background: #e3dafa;
	border-radius: 5px;
}

.timeline-item {
	position: relative;
	background: #faf9fe;
	border: 1px solid #eeeaf8;
	border-radius: 12px;
	padding: 20px;
	margin-bottom: 20px;
	transition: 0.3s;
}

.timeline-item:hover {
	transform: translateX(5px);
	box-shadow: 0 5px 15px rgba(60, 40, 120, 0.08);
}

.timeline-item::before {
	content: "";
	position: absolute;
	left: -33px;
	top: 23px;
	width: 13px;
	height: 13px;
	border-radius: 50%;
	background: #754ac6;
	border: 3px solid white;
	box-shadow: 0 0 0 2px #754ac6;
}

.transition {
	display: flex;
	align-items: center;
	gap: 12px;
	flex-wrap: wrap;
	margin-bottom: 15px;
}

.arrow {
	color: #7950c9;
	font-size: 20px;
	font-weight: bold;
}

.meta {
	display: flex;
	gap: 25px;
	flex-wrap: wrap;
	color: #73778b;
	font-size: 13px;
}

.empty {
	text-align: center;
	padding: 45px 15px;
	background: #faf9fe;
	border-radius: 12px;
}

.empty-icon {
	font-size: 45px;
	margin-bottom: 15px;
}

.empty h3 {
	color: #49318b;
	margin-bottom: 8px;
}

.empty p {
	color: #777b91;
}

.actions {
	display: flex;
	gap: 12px;
	flex-wrap: wrap;
	margin-top: 25px;
}

.btn {
	display: inline-block;
	padding: 12px 20px;
	text-decoration: none;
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

@media ( max-width : 700px) {
	.bug-info {
		grid-template-columns: repeat(2, 1fr);
	}
}

@media ( max-width : 480px) {
	.bug-info {
		grid-template-columns: 1fr;
	}
	.hero h1 {
		font-size: 22px;
	}
	.bug-card, .history-card {
		padding: 18px;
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

			<h1>📜 Bug Status History</h1>

			<p>Track every status transition and monitor the progress of this
				bug.</p>

		</section>


		<section class="bug-card">

			<h2>🐞 Bug Information</h2>

			<div class="bug-info">

				<div class="info-item">
					<span class="label">Bug ID</span> <span class="value"> #<%=bug.getBugId()%>
					</span>
				</div>

				<div class="info-item">
					<span class="label">Bug Title</span> <span class="value"> <%=esc.apply(bug.getTitle())%>
					</span>
				</div>

				<div class="info-item">
					<span class="label">Current Status</span> <span
						class="badge <%=statusClass%>"> <%=esc.apply(status.replace("_", " "))%>
					</span>
				</div>

			</div>

		</section>


		<section class="history-card">

			<h2>🕒 Status Transition Timeline</h2>

			<%
			if (historyList.isEmpty()) {
			%>

			<div class="empty">

				<div class="empty-icon">📭</div>

				<h3>No Status History Available</h3>

				<p>Status changes for this bug will appear here.</p>

			</div>

			<%
			} else {
			%>

			<div class="timeline">

				<%
				for (BugStatusHistory history : historyList) {

					String oldStatus = history.getOldStatus() == null ? "START" : history.getOldStatus();

					String newStatus = history.getNewStatus() == null ? "" : history.getNewStatus();

					String oldClass = oldStatus.toLowerCase().replace("_", "-");
					String newClass = newStatus.toLowerCase().replace("_", "-");

					String changedBy = history.getChangedByName() == null ? "Unknown" : history.getChangedByName();

					String changedAt = history.getChangedAt() == null ? "Not available" : dateFormat.format(history.getChangedAt());
				%>

				<div class="timeline-item">

					<div class="transition">

						<span class="badge <%=oldClass%>"> <%=esc.apply(oldStatus.replace("_", " "))%>
						</span> <span class="arrow">→</span> <span class="badge <%=newClass%>">
							<%=esc.apply(newStatus.replace("_", " "))%>
						</span>

					</div>

					<div class="meta">

						<span> 👤 Changed by: <strong><%=esc.apply(changedBy)%></strong>
						</span> <span> 📅 <%=esc.apply(changedAt)%>
						</span>

					</div>

				</div>

				<%
				}
				%>

			</div>

			<%
			}
			%>

		</section>


		<div class="actions">

			<a href="<%=contextPath%>/adminBugs" class="btn btn-primary"> ←
				Back to All Bugs </a> <a
				href="<%=contextPath%>/bugDetails?bugId=<%=bug.getBugId()%>"
				class="btn btn-secondary"> View Bug Details </a>

		</div>

	</main>

	<footer> © 2026 BugTrace | Software Bug Tracking & Debugging
		Platform </footer>

</body>
</html>