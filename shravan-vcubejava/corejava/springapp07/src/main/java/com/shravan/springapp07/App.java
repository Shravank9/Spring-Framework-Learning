package com.shravan.springapp07;

import org.springframework.context.annotation.AnnotationConfigApplicationContext;

import com.shravan.config.AppConfig;
import com.shravan.modal.Course;

/**
 * Hello world!
 *
 */
public class App {
	public static void main(String[] args) {
		System.out.println("Hello World!");

		AnnotationConfigApplicationContext context = new AnnotationConfigApplicationContext(AppConfig.class);
		Course course = (Course) context.getBean(Course.class);
		
		System.out.println("Course ID: " + course.getCourseId());
		System.out.println("Course Name: " + course.getCourseName());
		System.out.println("Trainer Name: " + course.getTrainerName());
		System.out.println("Course Fee: " + course.getCourseFee());
		System.out.println("Duration: " + course.getDurationInMonths());
		System.out.println("Course Mode: " + course.getCourseMode());	}
}
