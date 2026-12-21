package com.shravan.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;

import com.shravan.modal.Department;
import com.shravan.modal.Doctor;

@Configuration
public class AppConfig {

	@Bean
	public Department department() {

		Department dept = new Department(101, "General Medicine", "Floor 2", "City Care Hospital");

		return dept;
	}

	@Bean
	public Doctor doctor() {

		Doctor doc = new Doctor(201, "Dr. Ramesh", "MBBS", 500.0, department());

		return doc;
	}

}
