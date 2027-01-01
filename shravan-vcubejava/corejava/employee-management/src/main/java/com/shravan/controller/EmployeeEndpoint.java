
package com.shravan.controller;

import org.springframework.ws.server.endpoint.annotation.Endpoint;
import org.springframework.ws.server.endpoint.annotation.PayloadRoot;
import org.springframework.ws.server.endpoint.annotation.RequestPayload;
import org.springframework.ws.server.endpoint.annotation.ResponsePayload;

import com.shravan.modal.Employee;
import com.shravan.service.EmployeeService;
import com.shravan.soapemployee.wsdl.CreateEmployeeRequest;
import com.shravan.soapemployee.wsdl.CreateEmployeeResponse;

@Endpoint
public class EmployeeEndpoint {

    private static final String NAMESPACE =
            "http://example.com/soapemployee";

    private final EmployeeService employeeService;

    public EmployeeEndpoint(EmployeeService employeeService) {
        this.employeeService = employeeService;
    }

    // CREATE EMPLOYEE
    @PayloadRoot(
            namespace = NAMESPACE,
            localPart = "createEmployeeRequest")
    @ResponsePayload
    public CreateEmployeeResponse createEmployee(
            @RequestPayload CreateEmployeeRequest request) {

        // Convert SOAP request into Employee entity
        Employee employee = new Employee();

        employee.setName(request.getName());
        employee.setEmail(request.getEmail());
        employee.setDepartment(request.getDepartment());
        employee.setSalary(request.getSalary());

        // Save employee using service layer
        Employee savedEmployee =
                employeeService.createEmployee(employee);

        // Prepare SOAP response
        CreateEmployeeResponse response =
                new CreateEmployeeResponse();

        // Map saved employee details into SOAP response
        com.shravan.soapemployee.wsdl.Employee responseEmployee =
                new com.shravan.soapemployee.wsdl.Employee();

        responseEmployee.setId(savedEmployee.getId());
        responseEmployee.setName(savedEmployee.getName());
        responseEmployee.setEmail(savedEmployee.getEmail());
        responseEmployee.setDepartment(savedEmployee.getDepartment());
        responseEmployee.setSalary(savedEmployee.getSalary());
        responseEmployee.setStatus(savedEmployee.getStatus());

        response.setEmployee(responseEmployee);
        response.setMessage("Employee created successfully");

        return response;
    }
}
