<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.bugtrace.model.Bug"%>
<%@ page import="com.bugtrace.model.BugComment"%>

<%!// Escape HTML to prevent HTML and JavaScript injection.
	public String escapeHTML(String value) {
		if (value == null)
			return "";

		return value.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;")
				.replace("'", "&#39;");
	}%>

<%
if (session.getAttribute("userId") == null) {
	response.sendRedirect("login.jsp");
	return;
}

String role = (String) session.getAttribute("role");

if (!"DEVELOPER".equals(role) && !"TESTER".equals(role)) {
	response.sendError(403);
	return;
}

Bug bug = (Bug) request.getAttribute("bug");

List<BugComment> commentList = (List<BugComment>) request.getAttribute("commentList");

if (bug == null || commentList == null) {
	response.sendError(400);
	return;
}

String status = bug.getStatus() == null ? "" : bug.getStatus().toLowerCase();
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>BugTrace | Bug Discussion</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: Arial, sans-serif;
	background: linear-gradient(135deg, #eef2ff, #e0e7ff);
	min-height: 100vh;
	padding: 30px 15px;
	color: #1f2937;
}

.container {
	max-width: 950px;
	margin: auto;
}

/* Header */
.header {
	background: linear-gradient(135deg, #312e81, #4f46e5, #6366f1);
	color: white;
	padding: 30px;
	border-radius: 16px;
	margin-bottom: 25px;
	box-shadow: 0 8px 20px rgba(49, 46, 129, 0.2);
}

.header h1 {
	font-size: 27px;
	margin-bottom: 10px;
}

.header p {
	font-size: 14px;
	opacity: 0.9;
}

.dashboard-link {
	display: inline-block;
	color: white;
	text-decoration: none;
	padding: 10px 16px;
	background: rgba(255, 255, 255, 0.18);
	border-radius: 8px;
	margin-bottom: 20px;
	font-weight: bold;
	transition: 0.3s;
}

.dashboard-link:hover {
	background: white;
	color: #4338ca;
}

/* Cards */
.card {
	background: white;
	padding: 25px;
	border-radius: 15px;
	margin-bottom: 22px;
	box-shadow: 0 5px 20px rgba(0, 0, 0, 0.06);
}

.card h2 {
	color: #312e81;
	margin-bottom: 18px;
}

/* Bug Information */
.bug-title {
	font-size: 23px;
	color: #312e81;
	margin-bottom: 18px;
	overflow-wrap: anywhere;
}

.bug-info {
	display: flex;
	flex-wrap: wrap;
	gap: 15px;
}

.info-item {
	background: #eef2ff;
	padding: 12px 18px;
	border-radius: 9px;
	font-size: 14px;
}

.info-item strong {
	color: #312e81;
}

.status {
	display: inline-block;
	padding: 6px 12px;
	border-radius: 20px;
	font-size: 12px;
	font-weight: bold;
	background: #dbeafe;
	color: #1e40af;
}

.status.verified, .status.fixed, .status.closed {
	background: #d1fae5;
	color: #065f46;
}

.status.reopened {
	background: #fee2e2;
	color: #991b1b;
}

/* Discussion */
.discussion-heading {
	display: flex;
	justify-content: space-between;
	align-items: center;
	flex-wrap: wrap;
	gap: 10px;
	margin-bottom: 20px;
}

.comment-count {
	background: #e0e7ff;
	color: #3730a3;
	padding: 7px 13px;
	border-radius: 20px;
	font-size: 13px;
	font-weight: bold;
}

.comment-box {
	background: #f8faff;
	border: 1px solid #e0e7ff;
	border-left: 5px solid #6366f1;
	padding: 19px;
	border-radius: 10px;
	margin-bottom: 15px;
	transition: 0.3s;
}

.comment-box:hover {
	transform: translateY(-2px);
	box-shadow: 0 5px 15px rgba(0, 0, 0, 0.06);
}

.comment-top {
	display: flex;
	justify-content: space-between;
	flex-wrap: wrap;
	gap: 8px;
	margin-bottom: 12px;
}

.comment-author {
	font-weight: bold;
	color: #312e81;
	font-size: 15px;
}

.comment-date {
	color: #6b7280;
	font-size: 12px;
}

.comment-text {
	color: #374151;
	line-height: 1.7;
	white-space: pre-wrap;
	overflow-wrap: anywhere;
}

/* Alerts */
.message {
	padding: 13px 16px;
	border-radius: 9px;
	margin-bottom: 18px;
	font-weight: bold;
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

.empty {
	background: #eef2ff;
	color: #3730a3;
	padding: 25px;
	text-align: center;
	border-radius: 10px;
}

/* Comment Form */
textarea {
	width: 100%;
	padding: 15px;
	border: 1px solid #c7d2fe;
	border-radius: 10px;
	resize: vertical;
	font-family: Arial, sans-serif;
	font-size: 14px;
	outline: none;
	transition: 0.3s;
}

textarea:focus {
	border-color: #6366f1;
	box-shadow: 0 0 0 3px rgba(99, 102, 241, 0.12);
}

.post-btn {
	background: linear-gradient(135deg, #4338ca, #6366f1);
	color: white;
	border: none;
	padding: 12px 22px;
	border-radius: 8px;
	font-weight: bold;
	cursor: pointer;
	margin-top: 12px;
	transition: 0.3s;
}

.post-btn:hover {
	background: #312e81;
	transform: translateY(-2px);
}

/* Footer */
.footer {
	text-align: center;
	margin-top: 25px;
}

.back-btn {
	display: inline-block;
	text-decoration: none;
	background: #312e81;
	color: white;
	padding: 11px 20px;
	border-radius: 8px;
	font-weight: bold;
	transition: 0.3s;
}

.back-btn:hover {
	background: #4338ca;
	transform: translateY(-2px);
}

@media ( max-width : 600px) {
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
		padding: 17px;
	}
	.bug-title {
		font-size: 19px;
	}
}
</style>

</head>

<body>

	<div class="container">

		<div class="header">

			<a href="${pageContext.request.contextPath}/dashboard.jsp"
				class="dashboard-link"> ← Dashboard </a>

			<h1>💬 BugTrace Discussion</h1>

			<p>Collaborate with your team and discuss software bugs.</p>

		</div>


		<!-- Bug Information -->

		<div class="card">

			<h2>🐞 Bug Information</h2>

			<div class="bug-title">
				<%=escapeHTML(bug.getTitle())%>
			</div>

			<div class="bug-info">

				<div class="info-item">
					<strong>Bug ID:</strong> #<%=bug.getBugId()%>
				</div>

				<div class="info-item">
					<strong>Status:</strong> <span
						class="status <%=escapeHTML(status)%>"> <%=escapeHTML(bug.getStatus())%>
					</span>

				</div>

			</div>

		</div>


		<!-- Discussion Section -->

		<div class="card">

			<div class="discussion-heading">

				<h2>📋 Team Discussion</h2>

				<span class="comment-count"> <%=commentList.size()%> Comments
				</span>

			</div>


			<%
			if ("true".equals(request.getParameter("success"))) {
			%>

			<div class="message success">✓ Comment added successfully!</div>

			<%
			}
			%>


			<%
			if ("true".equals(request.getParameter("error"))) {
			%>

			<div class="message error">✕ Unable to add comment. Please try
				again.</div>

			<%
			}
			%>


			<%
			if (commentList.isEmpty()) {
			%>

			<div class="empty">💬 No comments yet. Start the discussion!</div>

			<%
			} else {
			%>

			<%
			for (BugComment comment : commentList) {
			%>

			<div class="comment-box">

				<div class="comment-top">

					<div class="comment-author">
						👤
						<%=escapeHTML(comment.getUserName())%>
					</div>

					<div class="comment-date">
						🕒
						<%=comment.getCreatedAt()%>
					</div>

				</div>

				<div class="comment-text">
					<%=escapeHTML(comment.getComment())%>
				</div>

			</div>

			<%
			}
			%>

			<%
			}
			%>

		</div>


		<!-- Add Comment -->

		<div class="card">

			<h2>✍️ Add Your Comment</h2>

			<form action="${pageContext.request.contextPath}/bugComments"
				method="post">

				<input type="hidden" name="bugId" value="<%=bug.getBugId()%>">

				<textarea name="comment" rows="5" maxlength="5000"
					placeholder="Write your thoughts, updates or debugging suggestions here..."
					required></textarea>

				<button type="submit" class="post-btn">🚀 Post Comment</button>

			</form>

		</div>


		<div class="footer">

			<a href="${pageContext.request.contextPath}/dashboard.jsp"
				class="back-btn"> ← Back to Dashboard </a>

		</div>

	</div>

</body>
</html>