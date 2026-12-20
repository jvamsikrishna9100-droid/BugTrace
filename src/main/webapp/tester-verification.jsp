<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.bugtrace.model.Bug"%>

<%!public String escapeHTML(String value) {
		if (value == null) {
			return "";
		}

		return value.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;")
				.replace("'", "&#39;");
	}%>

<%
if (session.getAttribute("userId") == null) {
	response.sendRedirect(request.getContextPath() + "/login.jsp");
	return;
}

if (!"TESTER".equals(session.getAttribute("role"))) {
	response.sendError(403);
	return;
}

List<Bug> bugList = (List<Bug>) request.getAttribute("bugList");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>BugTrace | Tester Verification</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Arial, sans-serif;
	background: linear-gradient(135deg, #ecfdf5, #f0fdfa, #eff6ff);
	min-height: 100vh;
	padding: 30px 20px;
	color: #1f2937;
}

.container {
	max-width: 1250px;
	margin: auto;
}

/* Header */
.header {
	background: linear-gradient(135deg, #047857, #059669, #10b981);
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
	font-size: 28px;
	margin-bottom: 9px;
}

.header p {
	font-size: 14px;
	opacity: 0.95;
}

.dashboard-link {
	display: inline-block;
	background: rgba(255, 255, 255, 0.18);
	color: white;
	text-decoration: none;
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
.card {
	background: white;
	padding: 28px;
	border-radius: 17px;
	box-shadow: 0 8px 28px rgba(0, 0, 0, 0.06);
}

.card-heading {
	margin-bottom: 24px;
}

.card-heading h2 {
	color: #065f46;
	font-size: 23px;
	margin-bottom: 8px;
}

.card-heading p {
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

/* Table */
.table-wrapper {
	width: 100%;
	overflow-x: auto;
	border: 1px solid #e5e7eb;
	border-radius: 12px;
}

table {
	width: 100%;
	border-collapse: collapse;
	min-width: 950px;
}

thead {
	background: linear-gradient(135deg, #047857, #059669);
	color: white;
}

th {
	padding: 17px 14px;
	text-align: left;
	font-size: 13px;
	font-weight: 700;
	white-space: nowrap;
}

td {
	padding: 17px 14px;
	border-bottom: 1px solid #e5e7eb;
	font-size: 14px;
}

tbody tr:nth-child(even) {
	background: #f0fdf4;
}

tbody tr:hover {
	background: #dcfce7;
	transition: 0.2s;
}

tbody tr:last-child td {
	border-bottom: none;
}

/* Badges */
.badge {
	display: inline-block;
	padding: 6px 11px;
	border-radius: 20px;
	font-size: 11px;
	font-weight: 700;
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

.verified {
	background: #d1fae5;
	color: #065f46;
}

.fixed {
	background: #dbeafe;
	color: #1e40af;
}

.reopened {
	background: #fee2e2;
	color: #991b1b;
}

/* Action Buttons */
.action-form {
	display: inline-block;
	margin: 3px;
}

button, .discussion {
	display: inline-block;
	padding: 9px 13px;
	border: none;
	border-radius: 8px;
	color: white;
	font-size: 12px;
	font-weight: 700;
	text-decoration: none;
	cursor: pointer;
	transition: 0.3s;
}

.verify {
	background: #059669;
}

.verify:hover {
	background: #047857;
	transform: translateY(-2px);
}

.reopen {
	background: #dc3545;
}

.reopen:hover {
	background: #b91c1c;
	transform: translateY(-2px);
}

.discussion {
	background: #6366f1;
	margin: 4px 3px;
}

.discussion:hover {
	background: #4338ca;
	transform: translateY(-2px);
}

/* Empty State */
.empty {
	text-align: center;
	padding: 55px 20px;
	color: #6b7280;
}

.empty-icon {
	font-size: 45px;
	margin-bottom: 15px;
}

.empty h3 {
	color: #374151;
	margin-bottom: 8px;
	font-size: 19px;
}

.empty p {
	font-size: 14px;
}

/* Footer */
.footer {
	text-align: center;
	margin-top: 25px;
}

.back-link {
	display: inline-block;
	background: #047857;
	color: white;
	padding: 12px 22px;
	text-decoration: none;
	border-radius: 9px;
	font-weight: 700;
	transition: 0.3s;
}

.back-link:hover {
	background: #065f46;
	transform: translateY(-2px);
}

/* Responsive */
@media ( max-width : 650px) {
	body {
		padding: 15px 10px;
	}
	.header {
		padding: 22px;
	}
	.header h1 {
		font-size: 22px;
	}
	.card {
		padding: 18px 13px;
	}
	.card-heading h2 {
		font-size: 20px;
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
					<h1>🧪 Tester Workspace</h1>
					<p>Verify fixed bugs, reopen unresolved issues and collaborate
						with developers.</p>
				</div>

				<a href="${pageContext.request.contextPath}/dashboard.jsp"
					class="dashboard-link"> ← Dashboard </a>

			</div>

		</div>

		<!-- Main Card -->

		<div class="card">

			<div class="card-heading">
				<h2>📋 Bug Verification</h2>
				<p>Review bugs fixed by developers and update their verification
					status.</p>
			</div>

			<!-- Success Message -->

			<%
			if ("true".equals(request.getParameter("success"))) {
			%>

			<div class="message success">✓ Bug status updated successfully!
			</div>

			<%
			}
			%>

			<!-- Error Message -->

			<%
			if ("true".equals(request.getParameter("error"))) {
			%>

			<div class="message error">✕ Unable to update bug status.
				Please try again.</div>

			<%
			}
			%>

			<div class="table-wrapper">

				<table>

					<thead>
						<tr>
							<th>Bug ID</th>
							<th>Bug Title</th>
							<th>Severity</th>
							<th>Priority</th>
							<th>Status</th>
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

								// Allow only known CSS badge classes
								if (!severity.matches("low|medium|high|critical")) {
							severity = "";
								}

								if (!priority.matches("low|medium|high")) {
							priority = "";
								}

								if (!status.matches("fixed|verified|reopened")) {
							status = "";
								}
						%>

						<tr>

							<td><strong>#<%=bug.getBugId()%></strong></td>

							<td><strong><%=escapeHTML(bug.getTitle())%></strong></td>

							<td><span class="badge <%=severity%>"> <%=escapeHTML(bug.getSeverity())%>
							</span></td>

							<td><span class="badge <%=priority%>"> <%=escapeHTML(bug.getPriority())%>
							</span></td>

							<td><span class="badge <%=status%>"> <%=escapeHTML(bug.getStatus())%>
							</span></td>

							<td>

								<form
									action="${pageContext.request.contextPath}/testerVerification"
									method="post" class="action-form">

									<input type="hidden" name="bugId" value="<%=bug.getBugId()%>">

									<input type="hidden" name="status" value="VERIFIED">

									<button type="submit" class="verify">✓ Verify</button>

								</form>

								<form
									action="${pageContext.request.contextPath}/testerVerification"
									method="post" class="action-form">

									<input type="hidden" name="bugId" value="<%=bug.getBugId()%>">

									<input type="hidden" name="status" value="REOPENED">

									<button type="submit" class="reopen">↻ Reopen</button>

								</form> <br> <a
								href="${pageContext.request.contextPath}/bugComments?bugId=<%= bug.getBugId() %>"
								class="discussion"> 💬 Discussion </a>

							</td>

						</tr>

						<%
						}

						} else {
						%>

						<tr>
							<td colspan="6">

								<div class="empty">
									<div class="empty-icon">🔍</div>
									<h3>No Fixed Bugs Available</h3>
									<p>There are currently no bugs waiting for verification.</p>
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

		<!-- Footer -->

		<div class="footer">

			<a href="${pageContext.request.contextPath}/dashboard.jsp"
				class="back-link"> ← Back to Tester Dashboard </a>

		</div>

	</div>

</body>
</html>