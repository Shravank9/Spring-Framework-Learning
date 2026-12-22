package com.shravan.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import com.shravan.modal.Address;
import com.shravan.modal.Category;
import com.shravan.modal.Customer;
import com.shravan.modal.Order;
import com.shravan.modal.Payment;
import com.shravan.modal.Product;

@Configuration
public class Appconfig {

	@Bean(name = "address")
	public Address address() {
		return new Address(101, "12-4", "KPHB", "Hyderabad", "Telangana", "500072");

	}

	@Bean(name = "customre")
	public Customer customer() {
		return new Customer(1, "Rahul", "rahul@gmail.com", "9876543210", address());
	}

	@Bean(name = "category")
	public Category category() {
		Category n = new Category();

		n.setCategoryId(10);
		n.setCategoryName("Electronics");
		n.setDepartment("Electronic Gadgets");
		n.setDescription("IT Prducts");

		return n;
	}

	@Bean(name = "product")
	public Product product() {
		Product p = new Product();

		p.setBrand("Dell");
		p.setCategory(category());
		p.setPrice(65000);
		p.setProductId(101);
		p.setProductName("Laptop");
		p.setQuantity(10);

		return p;
	}

	@Bean(name = "payment")
	public Payment payment() {
		return new Payment(501, "UPI", "TXN123456", "SUCCESS", 65000.0);
	}
@Bean(name="order")
	public Order order() {
		return new Order(1001, "15-12-2026", 65000.0, "CONFIRMED", customer(), product(), payment());
	}

}
