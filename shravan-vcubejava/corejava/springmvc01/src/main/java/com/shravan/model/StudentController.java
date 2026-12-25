package com.shravan.model;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
public class StudentController {

	
	@RequestMapping("/")
	public String hi() {

		return "index";
	}

	@GetMapping("/addStudents")
	public String getallstudents(@ModelAttribute("students") Student student) {

		return "studentinfo";
	}
}
