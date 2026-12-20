<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.bugtrace.model.Bug"%>

<%
if (session.getAttribute("userId") == null || !"TESTER".equals(session.getAttribute("role"))) {

	response.sendRedirect(request.getContextPath() + "/login.jsp");
	return;
}

List<Bug> bugList = (List<Bug>) request.getAttribute("bugList");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>My Reported Bugs | BugTrace</title>

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Arial, sans-serif;
	background: #f0fdf4;
	color: #1e293b;
}

/* Header */
.header {
	background: linear-gradient(135deg, #047857, #059669, #10b981);
	color: white;
	padding: 22px 7%;
	display: flex;
	justify-content: space-between;
	align-items: center;
	flex-wrap: wrap;
	gap: 15px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.12);
}

.logo {
	font-size: 25px;
	font-weight: 700;
}

.back-btn {
	text-decoration: none;
	color: white;
	border: 1px solid rgba(255, 255, 255, 0.5);
	padding: 10px 18px;
	border-radius: 8px;
	transition: 0.3s;
}

.back-btn:hover {
	background: white;
	color: #047857;
}

/* Main Container */
.container {
	width: 90%;
	max-width: 1200px;
	margin: 40px auto;
}

/* Page Heading */
.page-heading {
	margin-bottom: 28px;
}

.page-heading h1 {
	font-size: 30px;
	color: #065f46;
	margin-bottom: 10px;
}

.page-heading p {
	color: #64748b;
	font-size: 15px;
	line-height: 1.6;
}

/* Statistics */
.summary-card {
	background: white;
	padding: 22px 25px;
	border-radius: 14px;
	margin-bottom: 25px;
	display: inline-flex;
	align-items: center;
	gap: 15px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
	border-left: 5px solid #10b981;
}

.summary-icon {
	font-size: 32px;
}

.summary-card h3 {
	font-size: 25px;
	color: #047857;
}

.summary-card p {
	font-size: 13px;
	color: #64748b;
}

/* Table Card */
.table-card {
	background: white;
	border-radius: 16px;
	padding: 25px;
	box-shadow: 0 5px 22px rgba(0, 0, 0, 0.06);
	overflow-x: auto;
}

.table-heading {
	font-size: 20px;
	font-weight: 700;
	color: #065f46;
	margin-bottom: 22px;
}

table {
	width: 100%;
	border-collapse: collapse;
	min-width: 750px;
}

th {
	background: #ecfdf5;
	color: #047857;
	padding: 16px 14px;
	text-align: left;
	font-size: 13px;
	text-transform: uppercase;
	letter-spacing: 0.5px;
}

td {
	padding: 17px 14px;
	border-bottom: 1px solid #e2e8f0;
	font-size: 14px;
}

tbody tr {
	transition: 0.2s;
}

tbody tr:hover {
	background: #f0fdf4;
}

/* Badges */
.badge {
	display: inline-block;
	padding: 6px 12px;
	border-radius: 20px;
	font-size: 11px;
	font-weight: 700;
	text-transform: uppercase;
}

/* Severity */
.severity-LOW {
	background: #dcfce7;
	color: #166534;
}

.severity-MEDIUM {
	background: #fef3c7;
	color: #92400e;
}

.severity-HIGH {
	background: #ffedd5;
	color: #c2410c;
}

.severity-CRITICAL {
	background: #fee2e2;
	color: #b91c1c;
}

/* Priority */
.priority-LOW {
	background: #dcfce7;
	color: #166534;
}

.priority-MEDIUM {
	background: #fef3c7;
	color: #92400e;
}

.priority-HIGH {
	background: #fee2e2;
	color: #b91c1c;
}

/* Status */
.status-NEW {
	background: #dbeafe;
	color: #1d4ed8;
}

.status-ASSIGNED {
	background: #ede9fe;
	color: #6d28d9;
}

.status-IN_PROGRESS {
	background: #fef3c7;
	color: #92400e;
}

.status-FIXED {
	background: #dcfce7;
	color: #166534;
}

.status-READY_FOR_TESTING {
	background: #cffafe;
	color: #155e75;
}

.status-VERIFIED {
	background: #d1fae5;
	color: #065f46;
}

.status-CLOSED {
	background: #e2e8f0;
	color: #475569;
}

.status-REOPENED {
	background: #fee2e2;
	color: #b91c1c;
}

/* Empty State */
.empty-state {
	text-align: center;
	padding: 55px 20px;
}

.empty-state .icon {
	font-size: 55px;
	margin-bottom: 15px;
}

.empty-state h3 {
	color: #065f46;
	font-size: 21px;
	margin-bottom: 10px;
}

.empty-state p {
	color: #64748b;
	font-size: 14px;
}

/* Footer */
.footer {
	text-align: center;
	padding: 25px;
	margin-top: 45px;
	background: #064e3b;
	color: #d1fae5;
	font-size: 13px;
}

/* Responsive */
@media ( max-width : 600px) {
	.header {
		padding: 20px 5%;
	}
	.container {
		width: 94%;
		margin: 25px auto;
	}
	.page-heading h1 {
		font-size: 24px;
	}
	.table-card {
		padding: 15px;
	}
}

.discussion-btn {
	display: inline-block;
	padding: 9px 14px;
	background: #059669;
	color: white;
	text-decoration: none;
	border-radius: 8px;
	font-weight: 600;
	font-size: 13px;
	white-space: nowrap;
	transition: 0.3s;
}

.discussion-btn:hover {
	background: #047857;
}
</style>

</head>

<body>

	<header class="header">

		<div class="logo">🐞 BugTrace | Tester Panel</div>

		<a href="<%=request.getContextPath()%>/dashboard.jsp" class="back-btn">
			← Back to Dashboard </a>

	</header>

	<div class="container">

		<div class="page-heading">

			<h1>📋 My Reported Bugs</h1>

			<p>Track the bugs you have reported and monitor their current
				progress.</p>

		</div>

		<div class="summary-card">

			<div class="summary-icon">🐞</div>

			<div>
				<h3><%=bugList == null ? 0 : bugList.size()%></h3>
				<p>Total Reported Bugs</p>
			</div>

		</div>

		<div class="table-card">

			<div class="table-heading">Reported Bugs Overview</div>

			<%
			if (bugList != null && !bugList.isEmpty()) {
			%>

			<table>
				<thead>
					<tr>
						<th>Bug ID</th>
						<th>Bug Title</th>
						<th>Severity</th>
						<th>Priority</th>
						<th>Status</th>
						<th>Created At</th>
						<th>Actions</th>
					</tr>
				</thead>

				<tbody>
					<%
					for (Bug bug : bugList) {
					%>
					<tr>
						<td>#<%=bug.getBugId()%></td>

						<td><strong><%=bug.getTitle()%></strong></td>

						<td><span class="badge severity-<%=bug.getSeverity()%>">
								<%=bug.getSeverity()%>
						</span></td>

						<td><span class="badge priority-<%=bug.getPriority()%>">
								<%=bug.getPriority()%>
						</span></td>

						<td><span class="badge status-<%=bug.getStatus()%>"> <%=bug.getStatus().replace("_", " ")%>
						</span></td>

						<td><%=bug.getCreatedAt()%></td>

						<td><a class="discussion-btn"
							href="<%=request.getContextPath()%>/bugComments?bugId=<%=bug.getBugId()%>">
								💬 Open Discussion </a></td>
					</tr>
					<%
					}
					%>
				</tbody>
			</table>

			<%
			} else {
			%>

			<div class="empty-state">

				<div class="icon">📭</div>

				<h3>No Reported Bugs Yet</h3>

				<p>You haven't reported any bugs. Report a bug to see it listed
					here.</p>

			</div>

			<%
			}
			%>

		</div>

	</div>

	<footer class="footer"> © 2026 BugTrace | Software Bug
		Tracking & Debugging Platform </footer>

</body>
</html>