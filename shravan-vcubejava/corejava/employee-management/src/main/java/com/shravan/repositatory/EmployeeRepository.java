package com.shravan.repositatory;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.shravan.modal.Employee;

@Repository
public interface EmployeeRepository extends JpaRepository<Employee, Long> {

	List<Employee> findByNameContainingIgnoreCase(String name);

	List<Employee> findByDepartmentIgnoreCase(String department);

	List<Employee> findBySalaryBetween(double minSalary, double maxSalary);

	Optional<Employee> findByEmail(String email);

	boolean existsByEmail(String email);

	long countByDepartmentIgnoreCase(String department);

	List<Employee> findByStatus(String status);

	@Query("SELECT AVG(e.salary) FROM Employee e")
	Double getAverageSalary();

	@Query("SELECT MAX(e.salary) FROM Employee e")
	Double getHighestSalary();

	@Query("SELECT MIN(e.salary) FROM Employee e")
	Double getLowestSalary();

}
