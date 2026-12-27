package com.studentPortal.DAO;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.studentPortal.Student;

public class RowMapperImpl implements RowMapper<Student> {

	@Override
	public Student mapRow(ResultSet rs, int rowNum) throws SQLException {

		Student s = new Student();
		s.setSid(rs.getInt("sid"));
		s.setName(rs.getString("name"));
		s.setCourse(rs.getString("course"));
		s.setFee(rs.getDouble("fee"));
		return s;
	}

}
