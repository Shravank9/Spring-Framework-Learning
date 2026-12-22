package com.shravan.modal;

public class Order {
	
	
	 private int orderId;
	    private String orderDate;
	    private double totalAmount;
	    private String orderStatus;

	    private Customer customer;
	    private Product product;
	    private Payment payment;
	    
	    public Order() {}
	    
	    
		public int getOrderId() {
			return orderId;
		}
		public void setOrderId(int orderId) {
			this.orderId = orderId;
		}
		public String getOrderDate() {
			return orderDate;
		}
		public void setOrderDate(String orderDate) {
			this.orderDate = orderDate;
		}
		public double getTotalAmount() {
			return totalAmount;
		}
		public void setTotalAmount(double totalAmount) {
			this.totalAmount = totalAmount;
		}
		public String getOrderStatus() {
			return orderStatus;
		}
		public void setOrderStatus(String orderStatus) {
			this.orderStatus = orderStatus;
		}
		public Customer getCustomer() {
			return customer;
		}
		public void setCustomer(Customer customer) {
			this.customer = customer;
		}
		public Product getProduct() {
			return product;
		}
		public void setProduct(Product product) {
			this.product = product;
		}
		public Payment getPayment() {
			return payment;
		}
		public void setPayment(Payment payment) {
			this.payment = payment;
		}


		public Order(int orderId, String orderDate, double totalAmount, String orderStatus, Customer customer,
				Product product, Payment payment) {
			super();
			this.orderId = orderId;
			this.orderDate = orderDate;
			this.totalAmount = totalAmount;
			this.orderStatus = orderStatus;
			this.customer = customer;
			this.product = product;
			this.payment = payment;
		}
		
		
	    
	    
	    

}
