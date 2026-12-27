package com.studentPortal.DAO;

import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;

import com.studentPortal.Student;

public class StudentDAO {

	JdbcTemplate jdbcTemplate;

	public void setJdbcTemplate(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	public int insert(Student student) {
		String sql = "INSERT INTO student745 (name, course, fee) VALUES (?, ?, ?)";
		return jdbcTemplate.update(sql, student.getName(), student.getCourse(), student.getFee());
	}

	public List<Student> getallStudents() {
		String sql = "SELECT * FROM student745";
		return jdbcTemplate.query(sql, new RowMapperImpl());
	}

	public void deleteStudentByID(int id) {

		String sql = "delete from student745 where sid = " + id;
		jdbcTemplate.update(sql);

	}

	public Student getStudentById(int id) {

		String sql = "SELECT * FROM student745 where sid= " + id;

		return jdbcTemplate.queryForObject(sql, new RowMapperImpl());
	}

	public int update(int id, Student student) {

		String sql = "UPDATE student745 SET name = '" + student.getName() + "', course = '" + student.getCourse()
				+ "', fee = " + student.getFee() + " WHERE sid = " + student.getSid();
		return jdbcTemplate.update(sql);
	}
}