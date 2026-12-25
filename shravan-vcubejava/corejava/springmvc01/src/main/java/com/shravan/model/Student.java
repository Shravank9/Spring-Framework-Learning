
package com.shravan.model;

public class Student {

    private int sid;
    private String name;
    private String address;
    private double marks;

    // No-argument constructor
    public Student() {

    }

    // Parameterized constructor
    public Student(int sid, String name, String address, double marks) {
        this.sid = sid;
        this.name = name;
        this.address = address;
        this.marks = marks;
    }

    // Getters and Setters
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

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public double getMarks() {
        return marks;
    }

    public void setMarks(double marks) {
        this.marks = marks;
    }

    // toString() method
    @Override
    public String toString() {
        return "Student [sid=" + sid + ", name=" + name
                + ", address=" + address + ", marks=" + marks + "]";
    }
}
