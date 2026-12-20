<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.bugtrace.model.Bug"%>
<%@ page import="com.bugtrace.model.User"%>

<%
if (session.getAttribute("userId") == null || !"ADMIN".equals(session.getAttribute("role"))) {

	response.sendRedirect(request.getContextPath() + "/login.jsp");
	return;
}

Bug bug = (Bug) request.getAttribute("bug");

java.util.List<User> developerList = (java.util.List<User>) request.getAttribute("developerList");

if (bug == null) {
	response.sendRedirect(request.getContextPath() + "/adminBugs");
	return;
}

String error = request.getParameter("error");
%>

<%!public String escapeHTML(String value) {
		if (value == null) {
			return "";
		}

		return value.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;")
				.replace("'", "&#39;");
	}%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>BugTrace | Assign Bug</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Arial, sans-serif;
	background: linear-gradient(135deg, #f5f3ff, #eef2ff, #faf5ff);
	min-height: 100vh;
	padding: 30px 15px;
	color: #1f2937;
}

.container {
	max-width: 850px;
	margin: auto;
}

/* Header */
.header {
	background: linear-gradient(135deg, #4338ca, #6d28d9, #9333ea);
	color: white;
	padding: 28px 32px;
	border-radius: 17px;
	margin-bottom: 25px;
	box-shadow: 0 9px 25px rgba(109, 40, 217, 0.2);
}

.header h1 {
	font-size: 27px;
	margin-bottom: 8px;
}

.header p {
	font-size: 14px;
	opacity: 0.95;
}

.back-link {
	display: inline-block;
	margin-top: 17px;
	color: white;
	text-decoration: none;
	background: rgba(255, 255, 255, 0.18);
	padding: 10px 15px;
	border-radius: 8px;
	font-weight: 600;
	transition: 0.3s;
}

.back-link:hover {
	background: white;
	color: #6d28d9;
}

/* Card */
.card {
	background: white;
	padding: 32px;
	border-radius: 17px;
	box-shadow: 0 7px 25px rgba(0, 0, 0, 0.06);
}

.card h2 {
	color: #4338ca;
	font-size: 22px;
	margin-bottom: 8px;
}

.subtitle {
	color: #6b7280;
	font-size: 14px;
	margin-bottom: 25px;
}

/* Bug Details */
.bug-details {
	background: #f5f3ff;
	border: 1px solid #ddd6fe;
	border-radius: 12px;
	padding: 22px;
	margin-bottom: 28px;
}

.bug-details h3 {
	color: #5b21b6;
	font-size: 18px;
	margin-bottom: 18px;
}

.detail-row {
	display: flex;
	justify-content: space-between;
	gap: 15px;
	padding: 12px 0;
	border-bottom: 1px solid #e5e7eb;
	font-size: 14px;
}

.detail-row:last-child {
	border-bottom: none;
}

.detail-label {
	color: #6b7280;
	font-weight: 600;
}

.detail-value {
	color: #312e81;
	font-weight: 700;
	text-align: right;
	overflow-wrap: anywhere;
}

/* Badges */
.badge {
	display: inline-block;
	padding: 6px 12px;
	border-radius: 20px;
	font-size: 12px;
	font-weight: 700;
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

/* Messages */
.error-message {
	background: #fee2e2;
	color: #991b1b;
	border: 1px solid #fecaca;
	padding: 14px;
	border-radius: 9px;
	margin-bottom: 22px;
	font-size: 14px;
	font-weight: 600;
}

/* Form */
.form-group {
	margin-bottom: 23px;
}

label {
	display: block;
	color: #374151;
	font-size: 14px;
	font-weight: 700;
	margin-bottom: 10px;
}

select {
	width: 100%;
	padding: 14px;
	border: 1px solid #d1d5db;
	border-radius: 9px;
	outline: none;
	background: #f9fafb;
	font-size: 14px;
	cursor: pointer;
	transition: 0.3s;
}

select:focus {
	border-color: #7c3aed;
	background: white;
	box-shadow: 0 0 0 3px rgba(124, 58, 237, 0.12);
}

/* Button */
.assign-btn {
	width: 100%;
	padding: 15px;
	border: none;
	border-radius: 10px;
	background: linear-gradient(135deg, #4f46e5, #7c3aed);
	color: white;
	font-size: 16px;
	font-weight: 700;
	cursor: pointer;
	transition: 0.3s;
	box-shadow: 0 5px 15px rgba(109, 40, 217, 0.2);
}

.assign-btn:hover {
	transform: translateY(-2px);
	box-shadow: 0 9px 20px rgba(109, 40, 217, 0.3);
}

/* Footer */
.footer {
	text-align: center;
	margin-top: 22px;
}

.footer a {
	color: #6d28d9;
	font-size: 14px;
	font-weight: 700;
	text-decoration: none;
}

.footer a:hover {
	text-decoration: underline;
}

/* Responsive */
@media ( max-width : 600px) {
	body {
		padding: 15px 10px;
	}
	.header {
		padding: 23px;
	}
	.header h1 {
		font-size: 22px;
	}
	.card {
		padding: 22px 17px;
	}
	.detail-row {
		flex-direction: column;
		gap: 5px;
	}
	.detail-value {
		text-align: left;
	}
}
</style>

</head>

<body>

	<div class="container">

		<!-- Header -->

		<div class="header">

			<h1>🐞 BugTrace Admin Workspace</h1>

			<p>Assign reported software bugs to the appropriate developer.</p>

			<a href="${pageContext.request.contextPath}/adminBugs"
				class="back-link"> ← Back to Bug Management </a>

		</div>

		<!-- Main Card -->

		<div class="card">

			<h2>👨‍💻 Assign Bug to Developer</h2>

			<p class="subtitle">Review the bug information and select a
				developer responsible for resolving it.</p>

			<!-- Error Message -->

			<%
			if ("true".equals(error)) {
			%>

			<div class="error-message">✕ Unable to assign this bug. Please
				try again.</div>

			<%
			}
			%>

			<!-- Bug Information -->

			<div class="bug-details">

				<h3>📋 Bug Information</h3>

				<div class="detail-row">

					<span class="detail-label">Bug ID</span> <span class="detail-value">
						#<%=bug.getBugId()%>
					</span>

				</div>

				<div class="detail-row">

					<span class="detail-label">Bug Title</span> <span
						class="detail-value"> <%=escapeHTML(bug.getTitle())%>
					</span>

				</div>

				<div class="detail-row">

					<span class="detail-label">Severity</span> <span
						class="detail-value"> <span
						class="badge <%=bug.getSeverity() == null ? ""
		: bug.getSeverity().toLowerCase().matches("low|medium|high|critical") ? bug.getSeverity().toLowerCase() : ""%>">
							<%=escapeHTML(bug.getSeverity())%>
					</span>
					</span>

				</div>

				<div class="detail-row">

					<span class="detail-label">Priority</span> <span
						class="detail-value"> <span
						class="badge <%=bug.getPriority() == null ? ""
		: bug.getPriority().toLowerCase().matches("low|medium|high") ? bug.getPriority().toLowerCase() : ""%>">
							<%=escapeHTML(bug.getPriority())%>
					</span>
					</span>

				</div>

			</div>

			<!-- Assignment Form -->

			<form action="${pageContext.request.contextPath}/assignBug"
				method="post">

				<input type="hidden" name="bugId" value="<%=bug.getBugId()%>">

				<div class="form-group">

					<label> Select Developer </label> <select name="developerId"
						required>

						<option value="">-- Select Developer --</option>

						<%
						if (developerList != null) {
							for (User developer : developerList) {
						%>

						<option value="<%=developer.getUserId()%>">
							<%=escapeHTML(developer.getFullName())%> (<%=escapeHTML(developer.getEmail())%>)
						</option>

						<%
						}
						}
						%>

					</select>

				</div>

				<button type="submit" class="assign-btn">🚀 Assign Bug</button>

			</form>

			<div class="footer">

				<a href="${pageContext.request.contextPath}/adminBugs"> View All
					Reported Bugs → </a>

			</div>

		</div>

	</div>

</body>
</html>