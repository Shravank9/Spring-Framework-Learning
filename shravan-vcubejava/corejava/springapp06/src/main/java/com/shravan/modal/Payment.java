package com.shravan.modal;

public class Payment {

	private int paymentId;
	private String paymentMode;
	private String transactionId;
	private String paymentStatus;
	private double amount;

	public Payment() {

	}

	public Payment(int paymentId, String paymentMode, String transactionId, String paymentStatus, double amount) {
		super();
		this.paymentId = paymentId;
		this.paymentMode = paymentMode;
		this.transactionId = transactionId;
		this.paymentStatus = paymentStatus;
		this.amount = amount;
	}

	public int getPaymentId() {
		return paymentId;
	}

	public void setPaymentId(int paymentId) {
		this.paymentId = paymentId;
	}

	public String getPaymentMode() {
		return paymentMode;
	}

	public void setPaymentMode(String paymentMode) {
		this.paymentMode = paymentMode;
	}

	public String getTransactionId() {
		return transactionId;
	}

	public void setTransactionId(String transactionId) {
		this.transactionId = transactionId;
	}

	public String getPaymentStatus() {
		return paymentStatus;
	}

	public void setPaymentStatus(String paymentStatus) {
		this.paymentStatus = paymentStatus;
	}

	public double getAmount() {
		return amount;
	}

	public void setAmount(double amount) {
		this.amount = amount;
	}

}
