package com.shravan.springbootapp05;

import org.springframework.context.ApplicationContext;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;

import com.shravan.config.AppConfig;
import com.shravan.modal.Doctor;

/**
 * Hello world!
 *
 */
public class App {
	public static void main(String[] args) {
		System.out.println("Hello World!");

		ApplicationContext context = new AnnotationConfigApplicationContext(AppConfig.class);

		Doctor doc = (Doctor) context.getBean(Doctor.class);

		System.out.println(doc.getDoctorId());
		System.out.println(doc.getDoctorName());
		System.out.println(doc.getQualification());
		System.out.println(doc.getConsultationFee());

		System.out.println(doc.getDepartment().getHospitalName());
		System.out.println(doc.getDepartment().getDepartmentId());
		System.out.println(doc.getDepartment().getDepartmentName());
		System.out.println(doc.getDepartment().getFloor());

	}
}
