<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.bugtrace.model.Bug"%>

<%!private String escapeHtml(String value) {
		if (value == null)
			return "";

		return value.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;")
				.replace("'", "&#x27;");
	}%>

<%
if (session.getAttribute("userId") == null || !"DEVELOPER".equals(session.getAttribute("role"))) {

	response.sendRedirect(request.getContextPath() + "/login.jsp");
	return;
}

List<Bug> bugList = (List<Bug>) request.getAttribute("bugList");

String cp = request.getContextPath();
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>BugTrace | Assigned Bugs</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Arial, sans-serif;
	background: #f1f5fb;
	color: #1e293b;
}

/* Header */
.header {
	background: linear-gradient(120deg, #1e3a8a, #2563eb, #0ea5e9);
	color: white;
	padding: 22px 6%;
	display: flex;
	justify-content: space-between;
	align-items: center;
	flex-wrap: wrap;
	gap: 15px;
	box-shadow: 0 4px 15px rgba(37, 99, 235, 0.2);
}

.logo {
	font-size: 23px;
	font-weight: 800;
}

.header a {
	color: white;
	text-decoration: none;
	padding: 10px 17px;
	background: rgba(255, 255, 255, 0.18);
	border-radius: 9px;
	transition: 0.3s;
}

.header a:hover {
	background: white;
	color: #1d4ed8;
}

/* Container */
.container {
	max-width: 1300px;
	margin: 38px auto;
	padding: 0 22px;
}

/* Introduction */
.intro {
	margin-bottom: 27px;
}

.intro h1 {
	color: #1e40af;
	font-size: 29px;
	margin-bottom: 9px;
}

.intro p {
	color: #64748b;
	font-size: 15px;
	line-height: 1.6;
}

/* Summary */
.summary {
	display: flex;
	align-items: center;
	justify-content: space-between;
	flex-wrap: wrap;
	gap: 15px;
	background: white;
	padding: 20px 24px;
	border-radius: 14px;
	margin-bottom: 24px;
	border: 1px solid #e2e8f0;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.04);
}

.summary h3 {
	color: #334155;
	font-size: 16px;
}

.count {
	background: #dbeafe;
	color: #1d4ed8;
	padding: 9px 16px;
	border-radius: 20px;
	font-size: 13px;
	font-weight: 800;
}

/* Bug Grid */
.bug-grid {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
	gap: 22px;
}

/* Bug Card */
.bug-card {
	background: white;
	border-radius: 16px;
	padding: 25px;
	border: 1px solid #e2e8f0;
	box-shadow: 0 5px 18px rgba(0, 0, 0, 0.04);
	transition: 0.3s;
}

.bug-card:hover {
	transform: translateY(-5px);
	box-shadow: 0 10px 25px rgba(37, 99, 235, 0.10);
}

.bug-top {
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 10px;
	margin-bottom: 17px;
}

.bug-id {
	color: #2563eb;
	background: #eff6ff;
	padding: 7px 12px;
	border-radius: 8px;
	font-size: 12px;
	font-weight: 800;
}

.bug-title {
	color: #1e293b;
	font-size: 19px;
	line-height: 1.4;
	margin-bottom: 17px;
	overflow-wrap: anywhere;
}

/* Badges */
.badge {
	display: inline-block;
	padding: 6px 11px;
	border-radius: 20px;
	font-size: 11px;
	font-weight: 800;
}

.low {
	background: #dcfce7;
	color: #166534;
}

.medium {
	background: #fef3c7;
	color: #92400e;
}

.high {
	background: #ffedd5;
	color: #c2410c;
}

.critical {
	background: #fee2e2;
	color: #991b1b;
}

.new {
	background: #e0e7ff;
	color: #3730a3;
}

.assigned {
	background: #dbeafe;
	color: #1d4ed8;
}

.in_progress {
	background: #fef3c7;
	color: #92400e;
}

.fixed {
	background: #dcfce7;
	color: #166534;
}

.ready_for_testing {
	background: #fae8ff;
	color: #86198f;
}

.verified {
	background: #ccfbf1;
	color: #115e59;
}

.closed {
	background: #e2e8f0;
	color: #334155;
}

.reopened {
	background: #fee2e2;
	color: #991b1b;
}

/* Details */
.details {
	display: flex;
	flex-wrap: wrap;
	gap: 10px;
	margin-bottom: 20px;
}

.detail-item {
	background: #f8fafc;
	border: 1px solid #edf0f5;
	padding: 9px 12px;
	border-radius: 8px;
	font-size: 12px;
	color: #475569;
}

.detail-item strong {
	color: #334155;
}

/* Actions */
.action-heading {
	font-size: 13px;
	color: #475569;
	font-weight: 700;
	margin-bottom: 11px;
}

.action-form {
	display: flex;
	flex-wrap: wrap;
	gap: 9px;
	margin-bottom: 12px;
}

.action-btn {
	border: none;
	color: white;
	padding: 10px 14px;
	border-radius: 8px;
	font-size: 12px;
	font-weight: 700;
	cursor: pointer;
	transition: 0.3s;
}

.progress-btn {
	background: linear-gradient(110deg, #2563eb, #0ea5e9);
}

.fixed-btn {
	background: linear-gradient(110deg, #16a34a, #059669);
}

.action-btn:hover {
	transform: translateY(-2px);
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.15);
}

.discussion-btn {
	display: inline-block;
	width: 100%;
	text-align: center;
	padding: 11px;
	margin-top: 5px;
	text-decoration: none;
	background: #eff6ff;
	color: #1d4ed8;
	border: 1px solid #bfdbfe;
	border-radius: 8px;
	font-size: 13px;
	font-weight: 700;
	transition: 0.3s;
}

.discussion-btn:hover {
	background: #dbeafe;
}

/* Empty State */
.empty {
	background: white;
	text-align: center;
	padding: 65px 20px;
	border-radius: 16px;
	border: 1px solid #e2e8f0;
	box-shadow: 0 5px 18px rgba(0, 0, 0, 0.04);
}

.empty-icon {
	font-size: 48px;
	margin-bottom: 15px;
}

.empty h2 {
	color: #334155;
	font-size: 21px;
	margin-bottom: 9px;
}

.empty p {
	color: #64748b;
	font-size: 14px;
}

/* Footer */
.footer {
	text-align: center;
	margin: 35px 0 15px;
	color: #94a3b8;
	font-size: 13px;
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
	.intro h1 {
		font-size: 24px;
	}
	.bug-card {
		padding: 19px;
	}
	.bug-grid {
		grid-template-columns: 1fr;
	}
}
</style>

</head>

<body>

	<div class="header">

		<div class="logo">🐞 BugTrace | Developer Panel</div>

		<a href="<%=cp%>/dashboard.jsp"> ← Dashboard </a>

	</div>


	<div class="container">

		<div class="intro">

			<h1>💻 My Assigned Bugs</h1>

			<p>Review your assigned software bugs, update their progress and
				collaborate with testers through discussions.</p>

		</div>


		<div class="summary">

			<h3>📋 Developer Bug Workspace</h3>

			<span class="count"> <%=bugList != null ? bugList.size() : 0%>
				Assigned Bugs
			</span>

		</div>


		<%
		if (bugList != null && !bugList.isEmpty()) {
		%>

		<div class="bug-grid">

			<%
			for (Bug bug : bugList) {

				String severity = bug.getSeverity() == null ? "" : bug.getSeverity().toLowerCase();

				String priority = bug.getPriority() == null ? "" : bug.getPriority().toLowerCase();

				String status = bug.getStatus() == null ? "" : bug.getStatus().toLowerCase();

				status = status.replace("-", "_");
			%>

			<div class="bug-card">

				<div class="bug-top">

					<span class="bug-id"> BUG #<%=bug.getBugId()%>
					</span> <span class="badge <%=status%>"> <%=escapeHtml(bug.getStatus())%>
					</span>

				</div>


				<h2 class="bug-title">
					<%=escapeHtml(bug.getTitle())%>
				</h2>


				<div class="details">

					<div class="detail-item">
						Severity: <span class="badge <%=severity%>"> <%=escapeHtml(bug.getSeverity())%>
						</span>
					</div>

					<div class="detail-item">
						Priority: <span class="badge <%=priority%>"> <%=escapeHtml(bug.getPriority())%>
						</span>
					</div>

					<div class="detail-item">
						Project: <strong><%=bug.getProjectId()%></strong>
					</div>

				</div>


				<div class="action-heading">⚙️ Update Bug Status</div>


				<%
				if ("ASSIGNED".equals(bug.getStatus()) || "IN_PROGRESS".equals(bug.getStatus())) {
				%>

				<form action="<%=cp%>/developerUpdateBugStatus" method="post"
					class="action-form">

					<input type="hidden" name="bugId" value="<%=bug.getBugId()%>">


					<button type="submit" name="status" value="IN_PROGRESS"
						class="action-btn progress-btn">▶ In Progress</button>


					<button type="submit" name="status" value="FIXED"
						class="action-btn fixed-btn">✓ Mark as Fixed</button>

				</form>

				<%
				} else {
				%>

				<p style="color: #64748b; font-size: 13px; margin-bottom: 13px;">
					No status updates available for this bug.</p>

				<%
				}
				%>


				<a class="discussion-btn"
					href="<%=cp%>/bugComments?bugId=<%=bug.getBugId()%>"> 💬 Open
					Bug Discussion → </a>

			</div>

			<%
			}
			%>

		</div>

		<%
		} else {
		%>

		<div class="empty">

			<div class="empty-icon">📭</div>

			<h2>No Assigned Bugs</h2>

			<p>You currently have no bugs assigned to you. New assignments
				will appear here.</p>

		</div>

		<%
		}
		%>

	</div>


	<div class="footer">© 2026 BugTrace | Software Bug Tracking &
		Debugging Platform</div>

</body>
</html>