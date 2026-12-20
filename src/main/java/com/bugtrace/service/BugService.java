package com.bugtrace.service;

import java.util.ArrayList;
import java.util.List;

import com.bugtrace.dao.BugAssignmentDAO;
import com.bugtrace.dao.BugCommentDAO;
import com.bugtrace.dao.BugDAO;
import com.bugtrace.model.Bug;
import com.bugtrace.model.BugComment;
import com.bugtrace.model.User;

public class BugService {

	private BugDAO bugDAO;
	private BugAssignmentDAO bugAssignmentDAO;
	private BugCommentDAO bugCommentDAO;

	// Constructor
	public BugService() {
		bugDAO = new BugDAO();
		bugAssignmentDAO = new BugAssignmentDAO();
		bugCommentDAO = new BugCommentDAO();
	}

	public java.util.List<Bug> getAllBugs() {
		return bugDAO.getAllBugs();
	}

	public Bug getBugById(int bugId) {

		if (bugId <= 0) {
			return null;
		}

		return bugDAO.getBugById(bugId);
	}

	public java.util.List<Bug> getBugsByProject(int projectId) {

		if (projectId <= 0) {
			return new java.util.ArrayList<>();
		}

		return bugDAO.getBugsByProject(projectId);
	}

	public boolean updateBugStatus(int bugId, String status) {

		if (bugId <= 0 || status == null) {
			return false;
		}

		String[] validStatuses = { "NEW", "ASSIGNED", "IN_PROGRESS", "FIXED", "READY_FOR_TESTING", "VERIFIED", "CLOSED",
				"REOPENED" };

		boolean valid = false;

		for (String s : validStatuses) {
			if (s.equals(status)) {
				valid = true;
				break;
			}
		}

		if (!valid) {
			return false;
		}

		return bugDAO.updateBugStatus(bugId, status);
	}

	public boolean updateBugDetails(Bug bug) {

		if (bug == null || bug.getBugId() <= 0) {
			return false;
		}

		if (bug.getTitle() == null || bug.getTitle().trim().isEmpty()) {
			return false;
		}

		if (bug.getDescription() == null || bug.getDescription().trim().isEmpty()) {
			return false;
		}

		if (!isValidSeverity(bug.getSeverity()) || !isValidPriority(bug.getPriority())) {
			return false;
		}

		return bugDAO.updateBugDetails(bug);
	}

	// Report a new bug
	public boolean reportBug(Bug bug) {

		if (bug == null) {
			return false;
		}

		if (bug.getTitle() == null || bug.getTitle().trim().isEmpty()) {
			return false;
		}

		if (bug.getDescription() == null || bug.getDescription().trim().isEmpty()) {
			return false;
		}

		if (bug.getProjectId() <= 0 || bug.getReportedBy() <= 0) {
			return false;
		}

		if (!isValidSeverity(bug.getSeverity())) {
			return false;
		}

		if (!isValidPriority(bug.getPriority())) {
			return false;
		}

		return bugDAO.reportBug(bug);
	}

	// Validate severity
	private boolean isValidSeverity(String severity) {

		return severity != null && (severity.equals("LOW") || severity.equals("MEDIUM") || severity.equals("HIGH")
				|| severity.equals("CRITICAL"));
	}

	// Validate priority
	private boolean isValidPriority(String priority) {

		return priority != null && (priority.equals("LOW") || priority.equals("MEDIUM") || priority.equals("HIGH"));
	}

	public List<Bug> getBugsByReporter(int reportedBy) {

		if (reportedBy <= 0) {
			return new ArrayList<>();
		}

		return bugDAO.getBugsByReporter(reportedBy);
	}

	public List<User> getDevelopersByBug(int bugId) {

		if (bugId <= 0) {
			return new ArrayList<>();
		}

		return bugAssignmentDAO.getDevelopersByBug(bugId);
	}

	public boolean assignBug(int bugId, int developerId, int adminId) {

		if (bugId <= 0 || developerId <= 0 || adminId <= 0) {
			return false;
		}

		return bugAssignmentDAO.assignBug(bugId, developerId, adminId);
	}

	public List<Bug> getAssignedBugs(int developerId) {

		if (developerId <= 0) {
			return new ArrayList<>();
		}

		return bugAssignmentDAO.getAssignedBugs(developerId);
	}

	public boolean updateAssignedBugStatus(int bugId, int developerId, String status) {

		if (bugId <= 0 || developerId <= 0 || status == null) {
			return false;
		}

		if (!status.equals("IN_PROGRESS") && !status.equals("FIXED")) {
			return false;
		}

		return bugAssignmentDAO.updateAssignedBugStatus(bugId, developerId, status);
	}

	public List<Bug> getBugsForTesting(int testerId) {

		if (testerId <= 0) {
			return new ArrayList<>();
		}

		return bugDAO.getBugsForTesting(testerId);
	}

	public boolean updateBugStatusByTester(int bugId, int testerId, String newStatus) {

		if (bugId <= 0 || testerId <= 0 || newStatus == null) {
			return false;
		}

		if (!newStatus.equals("VERIFIED") && !newStatus.equals("REOPENED")) {
			return false;
		}

		return bugDAO.updateBugStatusByTester(bugId, testerId, newStatus);
	}

	// Add a comment to a bug
	public boolean addComment(BugComment bugComment) {

		if (bugComment == null || bugComment.getBugId() <= 0 || bugComment.getUserId() <= 0
				|| bugComment.getComment() == null || bugComment.getComment().trim().isEmpty()) {

			return false;
		}

		return bugCommentDAO.addComment(bugComment);
	}

	// Get comments for a particular bug
	public List<BugComment> getCommentsByBug(int bugId) {

		if (bugId <= 0) {
			return new ArrayList<>();
		}

		return bugCommentDAO.getCommentsByBug(bugId);
	}

	public List<Bug> searchAndFilterBugs(String search, String severity, String priority, String status) {

		// Validate severity
		if (severity != null && !severity.isEmpty() && !isValidSeverity(severity)) {
			severity = "";
		}

		// Validate priority
		if (priority != null && !priority.isEmpty() && !isValidPriority(priority)) {
			priority = "";
		}

		// Validate status
		String[] validStatuses = { "NEW", "ASSIGNED", "IN_PROGRESS", "FIXED", "READY_FOR_TESTING", "VERIFIED", "CLOSED",
				"REOPENED" };

		if (status != null && !status.isEmpty()) {
			boolean valid = false;

			for (String s : validStatuses) {
				if (s.equals(status)) {
					valid = true;
					break;
				}
			}

			if (!valid) {
				status = "";
			}
		}

		return bugDAO.searchAndFilterBugs(search, severity, priority, status);
	}

}