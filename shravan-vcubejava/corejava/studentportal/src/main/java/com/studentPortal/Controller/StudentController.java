package com.studentPortal.Controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import com.studentPortal.Student;
import com.studentPortal.DAO.StudentDAO;

@Controller
public class StudentController {

	@Autowired
	StudentDAO studentdoa;

	@RequestMapping("/")
	public String student(Model model) {
		List<Student> student = studentdoa.getallStudents();
		System.out.println("Students fetched: " + student.size());
		model.addAttribute("students", student);
		return "index";
	}

	@RequestMapping(value = "/addStudent", method = RequestMethod.POST)
	public String addstudents(@ModelAttribute Student student) {
		studentdoa.insert(student);
		return "redirect:/";
	}

	@GetMapping("/addStudentsForm")
	public String studentform(Model model) {
		model.addAttribute("student", new Student());
		return "addStudent";
	}

	@GetMapping("/deleteStudent/{id}")
	public String deleteStudentByID(@PathVariable("id") int id) {
		studentdoa.deleteStudentByID(id);
		return "redirect:/";
	}

	@GetMapping("/editStudent/{id}")
	public String editStudent(@PathVariable("id") int id, Model model) {
		studentdoa.getStudentById(id);
		Student student = studentdoa.getStudentById(id);
		model.addAttribute("student", student);
		return "editStudent";
	}

	@RequestMapping(value = "/updateStudent/{id}", method = RequestMethod.POST)
	public String updateStudentbyid(@PathVariable("id") int id, Student student) {
		studentdoa.update(id, student);
		
		return "redirect:/";
	}

}