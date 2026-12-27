package com.studentPortal;

public class Student {

	private int sid;
	private String name;
	private String course;
	private double fee;

	public int getSid() {
		return sid;
	}

	public void setSid(int sid) {
		this.sid = sid;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getCourse() {
		return course;
	}

	public void setCourse(String course) {
		this.course = course;
	}

	public double getFee() {
		return fee;
	}

	public void setFee(double fee) {
		this.fee = fee;
	}

	@Override
	public String toString() {
		return "Student [sid=" + sid + ", name=" + name + ", course=" + course + ", fee=" + fee + "]";
	}

	public Student() {

	}

	public Student(int sid, String name, String course, double fee) {
		this.sid = sid;
		this.name = name;
		this.course = course;
		this.fee = fee;
	}

}