package com.shravan.springbootapp04;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;
import org.springframework.util.FileSystemUtils;

import com.shravan.modal.Employee;

/**
 * Hello world!
 *
 */
public class App {
	public static void main(String[] args) {
		System.out.println("Hello World!");
		ApplicationContext context = new ClassPathXmlApplicationContext("beans.xml");

		Employee emp = (Employee) context.getBean("emp");

		System.out.println("Employee Name: " + emp.getEname());
		System.out.println("Employee ID: " + emp.getEid());
		System.out.println("Employee Designation: " + emp.getDesignataion());
		System.out.println("Employee Salary: " + emp.getSalary());
		
		System.out.println("Address info---------------------------------");
		System.out.println("Employee Pincode: " + emp.getAddress().getPincode());
		System.out.println("Employee City: " + emp.getAddress().getCity());
		System.out.println("Employee District: " + emp.getAddress().getDistrict());
		System.out.println("Employee District: " + emp.getAddress().getState());
	}
}
