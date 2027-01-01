package com.shravan.service;

import java.util.List;

import com.shravan.modal.Employee;

public interface EmployeeService {

	// Employee CRUD
	Employee createEmployee(Employee employee);

	Employee updateEmployee(Long id, Employee employee);

	// Search Employees
	List<Employee> searchByName(String name);

	List<Employee> getEmployeesByDepartment(String department);

	List<Employee> getEmployeesBySalaryRange(double minSalary, double maxSalary);

	Employee getEmployeeByEmail(String email);

	// Employee Business Operations
	boolean isEmailAlreadyExists(String email);

	long getTotalEmployeeCount();

	long getEmployeeCountByDepartment(String department);

	double getAverageSalary();

	double getHighestSalary();

	double getLowestSalary();

	// Employee Status / Validation
	boolean employeeExists(Long id);

	boolean isEmployeeEligibleForBonus(Long id);

	double calculateAnnualSalary(Long id);

	double calculateBonus(Long id, double bonusPercentage);

	// Employee Management
	void deactivateEmployee(Long id);

	void activateEmployee(Long id);

	List<Employee> getActiveEmployees();

	List<Employee> getInactiveEmployees();
}