package com.shravan.modal;

public class Address {

	private String city;
	private String pincode;
	private String state;
	private String district;
	
	
	public String getCity() {
		return city;
	}
	public void setCity(String city) {
		this.city = city;
	}
	public String getPincode() {
		return pincode;
	}
	public void setPincode(String pincode) {
		this.pincode = pincode;
	}
	public String getState() {
		return state;
	}
	public void setState(String state) {
		this.state = state;
	}
	public String getDistrict() {
		return district;
	}
	public void setDistrict(String district) {
		this.district = district;
	}
	
	
	public Address(String city, String pincode, String state, String district) {
		this.city = city;
		this.pincode = pincode;
		this.state = state;
		this.district = district;
	}
	
	
	
	
	

}
