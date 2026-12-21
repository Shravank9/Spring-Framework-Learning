package com.shravan.modal;

public class Department {

	private int departmentId;
	private String departmentName;
	private String floor;
	private String hospitalName;
	
	
	public int getDepartmentId() {
		return departmentId;
	}
	public void setDepartmentId(int departmentId) {
		this.departmentId = departmentId;
	}
	public String getDepartmentName() {
		return departmentName;
	}
	public void setDepartmentName(String departmentName) {
		this.departmentName = departmentName;
	}
	public String getFloor() {
		return floor;
	}
	public void setFloor(String floor) {
		this.floor = floor;
	}
	public String getHospitalName() {
		return hospitalName;
	}
	public void setHospitalName(String hospitalName) {
		this.hospitalName = hospitalName;
	}
	public Department(int departmentId, String departmentName, String floor, String hospitalName) {
		super();
		this.departmentId = departmentId;
		this.departmentName = departmentName;
		this.floor = floor;
		this.hospitalName = hospitalName;
	}
	
	
	
	
	
	
	

}
