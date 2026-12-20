package com.bugtrace.model;

import java.sql.Timestamp;

public class Bug {

	private int bugId;
	private String title;
	private String description;
	private String stepsToReproduce;
	private String severity;
	private String priority;
	private String status;
	private int projectId;
	private int reportedBy;
	private Timestamp createdAt;
	private Timestamp updatedAt;

	// Default Constructor
	public Bug() {
	}

	// Parameterized Constructor
	public Bug(String title, String description, String stepsToReproduce, String severity, String priority,
			int projectId, int reportedBy) {

		this.title = title;
		this.description = description;
		this.stepsToReproduce = stepsToReproduce;
		this.severity = severity;
		this.priority = priority;
		this.projectId = projectId;
		this.reportedBy = reportedBy;
		this.status = "NEW";
	}

	// Getters and Setters

	public int getBugId() {
		return bugId;
	}

	public void setBugId(int bugId) {
		this.bugId = bugId;
	}

	public String getTitle() {
		return title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public String getStepsToReproduce() {
		return stepsToReproduce;
	}

	public void setStepsToReproduce(String stepsToReproduce) {
		this.stepsToReproduce = stepsToReproduce;
	}

	public String getSeverity() {
		return severity;
	}

	public void setSeverity(String severity) {
		this.severity = severity;
	}

	public String getPriority() {
		return priority;
	}

	public void setPriority(String priority) {
		this.priority = priority;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public int getProjectId() {
		return projectId;
	}

	public void setProjectId(int projectId) {
		this.projectId = projectId;
	}

	public int getReportedBy() {
		return reportedBy;
	}

	public void setReportedBy(int reportedBy) {
		this.reportedBy = reportedBy;
	}

	public Timestamp getCreatedAt() {
		return createdAt;
	}

	public void setCreatedAt(Timestamp createdAt) {
		this.createdAt = createdAt;
	}

	public Timestamp getUpdatedAt() {
		return updatedAt;
	}

	public void setUpdatedAt(Timestamp updatedAt) {
		this.updatedAt = updatedAt;
	}
}
