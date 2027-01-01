package com.shravan.service.impl;

import java.util.List;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.shravan.modal.Employee;
import com.shravan.repositatory.EmployeeRepository;
import com.shravan.service.EmployeeService;
@Service
public class EmployeeServiceImpl implements EmployeeService {

	@Autowired
	 EmployeeRepository employeeRepository;
   
	public EmployeeServiceImpl(EmployeeRepository employeeRepository) {
		this.employeeRepository = employeeRepository;
	}

	@Override
	public Employee createEmployee(Employee employee) {

		if (employeeRepository.existsByEmail(employee.getEmail())) {
			throw new RuntimeException("Email already exists");
		}
		return employeeRepository.save(employee);
	}

	@Override
	public Employee updateEmployee(Long id, Employee employee) {

		Employee existing = employeeRepository.findById(id)
				.orElseThrow(() -> new RuntimeException("Employee not found"));

		existing.setName(employee.getName());
		existing.setEmail(employee.getEmail());
		existing.setDepartment(employee.getDepartment());
		existing.setSalary(employee.getSalary());

		return employeeRepository.save(existing);
	}

	@Override
	public List<Employee> searchByName(String name) {
		return employeeRepository.findByNameContainingIgnoreCase(name);
	}

	@Override
	public List<Employee> getEmployeesByDepartment(String department) {
		return employeeRepository.findByDepartmentIgnoreCase(department);
	}

	@Override
	public List<Employee> getEmployeesBySalaryRange(double minSalary, double maxSalary) {

		if (minSalary < 0 || maxSalary < minSalary) {
			throw new RuntimeException("Invalid salary range");
		}

		return employeeRepository.findBySalaryBetween(minSalary, maxSalary);
	}

	@Override
	public Employee getEmployeeByEmail(String email) {
		return employeeRepository.findByEmail(email).orElseThrow(() -> new RuntimeException("Employee not found"));
	}

	@Override
	public boolean isEmailAlreadyExists(String email) {
		return employeeRepository.existsByEmail(email);
	}

	@Override
	public long getTotalEmployeeCount() { // TODO Auto-generated method stub
		return employeeRepository.count();
	}

	@Override
	public long getEmployeeCountByDepartment(String department) {
		return employeeRepository.countByDepartmentIgnoreCase(department);
	}

	@Override
	public double getAverageSalary() {
		return employeeRepository.getAverageSalary();
	}

	@Override
	public double getHighestSalary() {
		return employeeRepository.getHighestSalary();
	}

	@Override
	public double getLowestSalary() {
		return employeeRepository.getLowestSalary();
	}

	@Override
	public boolean employeeExists(Long id) {
		return employeeRepository.existsById(id);
	}

	@Override
	public boolean isEmployeeEligibleForBonus(Long id) {
		Employee employee = employeeRepository.findById(id)
				.orElseThrow(() -> new RuntimeException("Employee not found"));
		return employee.getSalary() >= 30000;
	}

	@Override
	public double calculateAnnualSalary(Long id) {
		Employee employee = employeeRepository.findById(id)
				.orElseThrow(() -> new RuntimeException("Employee not found"));
		return employee.getSalary() * 12;
	}

	@Override
	public double calculateBonus(Long id, double bonusPercentage) {
		Employee employee = employeeRepository.findById(id)
				.orElseThrow(() -> new RuntimeException("Employee not found"));

		if (bonusPercentage < 0 || bonusPercentage > 100) {
			throw new RuntimeException("Invalid bonus percentage");
		}

		return employee.getSalary() * bonusPercentage / 100;
	}

	@Override
	public void deactivateEmployee(Long id) {
		Employee employee = employeeRepository.findById(id)
				.orElseThrow(() -> new RuntimeException("Employee not found"));

		employee.setStatus("INACTIVE");

		employeeRepository.save(employee);
	}

	@Override
	public void activateEmployee(Long id) {
		Employee employee = employeeRepository.findById(id)
				.orElseThrow(() -> new RuntimeException("Employee not found"));

		employee.setStatus("ACTIVE");

		employeeRepository.save(employee);
	}

	@Override
	public List<Employee> getActiveEmployees() {
		return employeeRepository.findByStatus("ACTIVE");
	}

	@Override
	public List<Employee> getInactiveEmployees() {
		return employeeRepository.findByStatus("INACTIVE");
	}

}
