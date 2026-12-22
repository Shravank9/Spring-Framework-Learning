package com.shravan.springbootapp06;

import org.springframework.context.ApplicationContext;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;

import com.shravan.config.Appconfig;
import com.shravan.modal.Address;
import com.shravan.modal.Category;
import com.shravan.modal.Customer;
import com.shravan.modal.Order;
import com.shravan.modal.Payment;
import com.shravan.modal.Product;

/**
 * Hello world!
 *
 */
public class App {
	public static void main(String[] args) {
		System.out.println("Hello World!");

		ApplicationContext context = new AnnotationConfigApplicationContext(Appconfig.class);

		Address address = context.getBean(Address.class);
		Customer customer = context.getBean(Customer.class);
		Category category = context.getBean(Category.class);
		Product product = context.getBean(Product.class);
		Payment payment = context.getBean(Payment.class);
		Order order = context.getBean(Order.class);

		System.out.println("\n========== ADDRESS DETAILS ==========");
		System.out.println("Address ID: " + address.getAddressId());
		System.out.println("House Number: " + address.getHouseNumber());
		System.out.println("Street: " + address.getStreet());
		System.out.println("City: " + address.getCity());
		System.out.println("State: " + address.getState());
		System.out.println("Pincode: " + address.getPincode());

		System.out.println("\n========== CUSTOMER DETAILS ==========");
		System.out.println("Customer ID: " + customer.getCustomerId());
		System.out.println("Customer Name: " + customer.getCustomerName());
		System.out.println("Email: " + customer.getEmail());
		System.out.println("Mobile Number: " + customer.getMobileNumber());

		System.out.println("\n========== CATEGORY DETAILS ==========");
		System.out.println("Category ID: " + category.getCategoryId());
		System.out.println("Category Name: " + category.getCategoryName());
		System.out.println("Description: " + category.getDescription());
		System.out.println("Department: " + category.getDepartment());

		System.out.println("\n========== PRODUCT DETAILS ==========");
		System.out.println("Product ID: " + product.getProductId());
		System.out.println("Product Name: " + product.getProductName());
		System.out.println("Brand: " + product.getBrand());
		System.out.println("Price: " + product.getPrice());
		System.out.println("Quantity: " + product.getQuantity());

		System.out.println("\n========== PAYMENT DETAILS ==========");
		System.out.println("Payment ID: " + payment.getPaymentId());
		System.out.println("Payment Mode: " + payment.getPaymentMode());
		System.out.println("Transaction ID: " + payment.getTransactionId());
		System.out.println("Payment Status: " + payment.getPaymentStatus());
		System.out.println("Amount: " + payment.getAmount());

		System.out.println("\n========== ORDER DETAILS ==========");
		System.out.println("Order ID: " + order.getOrderId());
		System.out.println("Order Date: " + order.getOrderDate());
		System.out.println("Total Amount: " + order.getTotalAmount());
		System.out.println("Order Status: " + order.getOrderStatus());

		System.out.println("Customer Name: " + order.getCustomer().getCustomerName());
		System.out.println("Product Name: " + order.getProduct().getProductName());
		System.out.println("Payment Mode: " + order.getPayment().getPaymentMode());
		
	}
}
