package com.bugtrace.model;

public class Project {

	private int projectId;
	private String projectName;
	private String description;
	private int createdBy;

	public Project() {

	}

	public Project(String projectName, String description, int createdBy) {

		this.projectName = projectName;
		this.description = description;
		this.createdBy = createdBy;
	}

	public int getProjectId() {
		return projectId;
	}

	public void setProjectId(int projectId) {
		this.projectId = projectId;
	}

	public String getProjectName() {
		return projectName;
	}

	public void setProjectName(String projectName) {
		this.projectName = projectName;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public int getCreatedBy() {
		return createdBy;
	}

	public void setCreatedBy(int createdBy) {
		this.createdBy = createdBy;
	}
}