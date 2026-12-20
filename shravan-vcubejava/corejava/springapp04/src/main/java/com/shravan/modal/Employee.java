package com.shravan.modal;

public class Employee {
	
	
	private String ename;
	private String eid;
	private String salary;
	private String designataion;
	private Address address;
	
	public String getEname() {
		return ename;
	}
	public void setEname(String ename) {
		this.ename = ename;
	}
	public String getEid() {
		return eid;
	}
	public void setEid(String eid) {
		this.eid = eid;
	}
	public String getSalary() {
		return salary;
	}
	public void setSalary(String salary) {
		this.salary = salary;
	}
	public String getDesignataion() {
		return designataion;
	}
	public void setDesignataion(String designataion) {
		this.designataion = designataion;
	}
	public Address getAddress() {
		return address;
	}
	public void setAddress(Address address) {
		this.address = address;
	}
	public Employee(String ename, String eid, String salary, String designataion, Address address) {
		this.ename = ename;
		this.eid = eid;
		this.salary = salary;
		this.designataion = designataion;
		this.address = address;
	}
	
	
	

}
