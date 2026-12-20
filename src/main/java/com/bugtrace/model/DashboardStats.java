package com.bugtrace.model;

public class DashboardStats {

	private int totalBugs;
	private int newBugs;
	private int assignedBugs;
	private int inProgressBugs;
	private int fixedBugs;
	private int verifiedBugs;
	private int closedBugs;

	public int getTotalBugs() {
		return totalBugs;
	}

	public void setTotalBugs(int totalBugs) {
		this.totalBugs = totalBugs;
	}

	public int getNewBugs() {
		return newBugs;
	}

	public void setNewBugs(int newBugs) {
		this.newBugs = newBugs;
	}

	public int getAssignedBugs() {
		return assignedBugs;
	}

	public void setAssignedBugs(int assignedBugs) {
		this.assignedBugs = assignedBugs;
	}

	public int getInProgressBugs() {
		return inProgressBugs;
	}

	public void setInProgressBugs(int inProgressBugs) {
		this.inProgressBugs = inProgressBugs;
	}

	public int getFixedBugs() {
		return fixedBugs;
	}

	public void setFixedBugs(int fixedBugs) {
		this.fixedBugs = fixedBugs;
	}

	public int getVerifiedBugs() {
		return verifiedBugs;
	}

	public void setVerifiedBugs(int verifiedBugs) {
		this.verifiedBugs = verifiedBugs;
	}

	public int getClosedBugs() {
		return closedBugs;
	}

	public void setClosedBugs(int closedBugs) {
		this.closedBugs = closedBugs;
	}
}