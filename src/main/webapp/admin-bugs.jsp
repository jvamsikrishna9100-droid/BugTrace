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
if (session.getAttribute("userId") == null || !"ADMIN".equals(session.getAttribute("role"))) {

	response.sendRedirect(request.getContextPath() + "/login.jsp");
	return;
}

List<Bug> bugList = (List<Bug>) request.getAttribute("bugList");

String search = (String) request.getAttribute("search");
String selectedSeverity = (String) request.getAttribute("selectedSeverity");
String selectedPriority = (String) request.getAttribute("selectedPriority");
String selectedStatus = (String) request.getAttribute("selectedStatus");

String cp = request.getContextPath();
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>BugTrace | Bug Management</title>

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
	background: rgba(255, 255, 255, 0.17);
	padding: 10px 18px;
	border-radius: 9px;
	transition: 0.3s;
}

.header a:hover {
	background: white;
	color: #5b21b6;
}

/* Main Container */
.container {
	max-width: 1400px;
	margin: 35px auto;
	padding: 0 22px;
}

/* Page Introduction */
.intro {
	margin-bottom: 28px;
}

.intro h1 {
	font-size: 30px;
	color: #312e81;
	margin-bottom: 8px;
}

.intro p {
	color: #64748b;
	font-size: 15px;
}

/* Main Card */
.card {
	background: white;
	padding: 27px;
	border-radius: 18px;
	box-shadow: 0 6px 25px rgba(0, 0, 0, 0.05);
	border: 1px solid #eef0f6;
}

/* Filter Section */
.filter-heading {
	font-size: 18px;
	color: #312e81;
	margin-bottom: 18px;
}

.filter-form {
	display: flex;
	flex-wrap: wrap;
	align-items: end;
	gap: 16px;
	padding: 22px;
	background: #f8f7ff;
	border: 1px solid #e9e5ff;
	border-radius: 13px;
	margin-bottom: 28px;
}

.filter-group {
	display: flex;
	flex-direction: column;
	gap: 8px;
	flex: 1;
	min-width: 150px;
}

.filter-group label {
	font-size: 13px;
	font-weight: 700;
	color: #475569;
}

.filter-group input, .filter-group select {
	width: 100%;
	padding: 12px;
	border: 1px solid #d7d9e5;
	border-radius: 9px;
	outline: none;
	font-size: 14px;
	background: white;
}

.filter-group input:focus, .filter-group select:focus {
	border-color: #7c3aed;
	box-shadow: 0 0 0 3px rgba(124, 58, 237, 0.12);
}

.filter-actions {
	display: flex;
	gap: 10px;
}

.search-btn, .reset-btn {
	padding: 12px 18px;
	border: none;
	border-radius: 9px;
	text-decoration: none;
	font-size: 13px;
	font-weight: 700;
	cursor: pointer;
	transition: 0.3s;
}

.search-btn {
	color: white;
	background: linear-gradient(110deg, #4f46e5, #9333ea);
}

.search-btn:hover {
	transform: translateY(-2px);
	box-shadow: 0 5px 13px rgba(79, 70, 229, 0.25);
}

.reset-btn {
	color: #475569;
	background: #e2e8f0;
}

.reset-btn:hover {
	background: #cbd5e1;
}

/* Table Heading */
.table-heading {
	display: flex;
	justify-content: space-between;
	align-items: center;
	flex-wrap: wrap;
	gap: 10px;
	margin-bottom: 17px;
}

.table-heading h2 {
	font-size: 19px;
	color: #312e81;
}

.table-heading span {
	font-size: 13px;
	color: #64748b;
}

/* Table */
.table-wrapper {
	width: 100%;
	overflow-x: auto;
	border-radius: 12px;
	border: 1px solid #e5e7eb;
}

table {
	width: 100%;
	border-collapse: collapse;
	min-width: 1050px;
}

thead {
	background: #312e81;
	color: white;
}

th {
	padding: 16px 14px;
	text-align: left;
	font-size: 12px;
	text-transform: uppercase;
	letter-spacing: 0.5px;
}

td {
	padding: 16px 14px;
	border-bottom: 1px solid #edf0f5;
	font-size: 13px;
}

tbody tr {
	transition: 0.2s;
}

tbody tr:hover {
	background: #f8f7ff;
}

tbody tr:last-child td {
	border-bottom: none;
}

.bug-id {
	color: #6d28d9;
	font-weight: 800;
}

.bug-title {
	font-weight: 700;
	color: #334155;
}

/* Badges */
.badge {
	display: inline-block;
	padding: 6px 11px;
	border-radius: 20px;
	font-size: 11px;
	font-weight: 800;
	white-space: nowrap;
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

/* Action Buttons */
.action-buttons {
	display: flex;
	flex-direction: column;
	gap: 8px;
}

.action-btn {
	display: inline-block;
	text-align: center;
	text-decoration: none;
	padding: 8px 11px;
	border-radius: 7px;
	font-size: 11px;
	font-weight: 700;
	color: white;
	transition: 0.3s;
	white-space: nowrap;
}

.details-btn {
	background: linear-gradient(110deg, #2563eb, #3b82f6);
}

.history-btn {
	background: linear-gradient(110deg, #7c3aed, #9333ea);
}

.action-btn:hover {
	transform: translateY(-2px);
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.15);
}

/* Empty State */
.empty {
	text-align: center;
	padding: 55px 20px;
	color: #64748b;
}

.empty-icon {
	font-size: 42px;
	margin-bottom: 12px;
}

.empty h3 {
	color: #334155;
	margin-bottom: 7px;
}

.empty p {
	font-size: 13px;
}

/* Footer */
.footer {
	margin: 25px 0 10px;
}

.footer a {
	display: inline-block;
	text-decoration: none;
	background: linear-gradient(110deg, #4f46e5, #9333ea);
	color: white;
	padding: 12px 20px;
	border-radius: 9px;
	font-weight: 700;
	transition: 0.3s;
}

.footer a:hover {
	transform: translateY(-2px);
	box-shadow: 0 5px 12px rgba(79, 70, 229, 0.25);
}

/* Responsive */
@media ( max-width : 700px) {
	.header {
		padding: 20px;
	}
	.container {
		margin: 25px auto;
		padding: 0 13px;
	}
	.card {
		padding: 15px;
	}
	.intro h1 {
		font-size: 24px;
	}
	.filter-form {
		padding: 15px;
	}
	.filter-actions {
		width: 100%;
	}
	.search-btn, .reset-btn {
		flex: 1;
		text-align: center;
	}
}
</style>

</head>

<body>

	<div class="header">

		<div class="logo">🐞 BugTrace | Admin Panel</div>

		<a href="<%=cp%>/dashboard.jsp">← Dashboard</a>

	</div>


	<div class="container">

		<div class="intro">

			<h1>🐞 All Reported Bugs</h1>

			<p>Monitor, search and manage software bugs reported across your
				projects.</p>

		</div>


		<div class="card">

			<h3 class="filter-heading">🔍 Search & Filter Bugs</h3>

			<form action="<%=cp%>/adminBugs" method="get" class="filter-form">

				<div class="filter-group">

					<label>Search Bug</label> <input type="text" name="search"
						placeholder="Enter Bug ID or Title"
						value="<%=escapeHtml(search)%>">

				</div>


				<div class="filter-group">

					<label>Severity</label> <select name="severity">

						<option value="">All Severities</option>

						<option value="LOW"
							<%="LOW".equals(selectedSeverity) ? "selected" : ""%>>Low</option>

						<option value="MEDIUM"
							<%="MEDIUM".equals(selectedSeverity) ? "selected" : ""%>>Medium</option>

						<option value="HIGH"
							<%="HIGH".equals(selectedSeverity) ? "selected" : ""%>>High</option>

						<option value="CRITICAL"
							<%="CRITICAL".equals(selectedSeverity) ? "selected" : ""%>>Critical</option>

					</select>

				</div>


				<div class="filter-group">

					<label>Priority</label> <select name="priority">

						<option value="">All Priorities</option>

						<option value="LOW"
							<%="LOW".equals(selectedPriority) ? "selected" : ""%>>Low</option>

						<option value="MEDIUM"
							<%="MEDIUM".equals(selectedPriority) ? "selected" : ""%>>Medium</option>

						<option value="HIGH"
							<%="HIGH".equals(selectedPriority) ? "selected" : ""%>>High</option>

					</select>

				</div>


				<div class="filter-group">

					<label>Status</label> <select name="status">

						<option value="">All Statuses</option>

						<option value="NEW"
							<%="NEW".equals(selectedStatus) ? "selected" : ""%>>New</option>

						<option value="ASSIGNED"
							<%="ASSIGNED".equals(selectedStatus) ? "selected" : ""%>>Assigned</option>

						<option value="IN_PROGRESS"
							<%="IN_PROGRESS".equals(selectedStatus) ? "selected" : ""%>>In
							Progress</option>

						<option value="FIXED"
							<%="FIXED".equals(selectedStatus) ? "selected" : ""%>>Fixed</option>

						<option value="READY_FOR_TESTING"
							<%="READY_FOR_TESTING".equals(selectedStatus) ? "selected" : ""%>>Ready
							for Testing</option>

						<option value="VERIFIED"
							<%="VERIFIED".equals(selectedStatus) ? "selected" : ""%>>Verified</option>

						<option value="CLOSED"
							<%="CLOSED".equals(selectedStatus) ? "selected" : ""%>>Closed</option>

						<option value="REOPENED"
							<%="REOPENED".equals(selectedStatus) ? "selected" : ""%>>Reopened</option>

					</select>

				</div>


				<div class="filter-actions">

					<button type="submit" class="search-btn">🔍 Search</button>

					<a href="<%=cp%>/adminBugs" class="reset-btn"> ↻ Reset </a>

				</div>

			</form>


			<div class="table-heading">

				<h2>📋 Bug Records</h2>

				<span> <%=bugList != null ? bugList.size() : 0%> bugs found
				</span>

			</div>


			<div class="table-wrapper">

				<table>

					<thead>

						<tr>
							<th>Bug ID</th>
							<th>Title</th>
							<th>Project ID</th>
							<th>Reported By</th>
							<th>Severity</th>
							<th>Priority</th>
							<th>Status</th>
							<th>Created Date</th>
							<th>Actions</th>
						</tr>

					</thead>


					<tbody>

						<%
						if (bugList != null && !bugList.isEmpty()) {

							for (Bug bug : bugList) {

								String severity = bug.getSeverity() == null ? "" : bug.getSeverity().toLowerCase();

								String priority = bug.getPriority() == null ? "" : bug.getPriority().toLowerCase();

								String status = bug.getStatus() == null ? "" : bug.getStatus().toLowerCase();

								status = status.replace("-", "_");
						%>

						<tr>

							<td><span class="bug-id"> #<%=bug.getBugId()%>
							</span></td>

							<td><span class="bug-title"> <%=escapeHtml(bug.getTitle())%>
							</span></td>

							<td><%=bug.getProjectId()%></td>

							<td><%=bug.getReportedBy()%></td>

							<td><span class="badge <%=severity%>"> <%=escapeHtml(bug.getSeverity())%>
							</span></td>

							<td><span class="badge <%=priority%>"> <%=escapeHtml(bug.getPriority())%>
							</span></td>

							<td><span class="badge <%=status%>"> <%=escapeHtml(bug.getStatus())%>
							</span></td>

							<td><%=bug.getCreatedAt()%></td>

							<td>

								<div class="action-buttons">

									<a class="action-btn details-btn"
										href="<%=cp%>/bugDetails?bugId=<%=bug.getBugId()%>"> 👁
										View Details </a> <a class="action-btn history-btn"
										href="<%=cp%>/bugStatusHistory?bugId=<%=bug.getBugId()%>">

										📜 View History </a>

								</div>

							</td>

						</tr>

						<%
						}

						} else {
						%>

						<tr>

							<td colspan="9">

								<div class="empty">

									<div class="empty-icon">🐞</div>

									<h3>No Bugs Found</h3>

									<p>No bugs match your current search or filter criteria.</p>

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


		<div class="footer">

			<a href="<%=cp%>/dashboard.jsp"> ← Back to Dashboard </a>

		</div>

	</div>


</body>
</html>