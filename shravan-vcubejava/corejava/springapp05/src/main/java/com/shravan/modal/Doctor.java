package com.shravan.modal;

public class Doctor  {
	
	
	   private int doctorId;
	    private String doctorName;
	    private String qualification;
	    private double consultationFee;
	    private Department department;
	    
	    
		public int getDoctorId() {
			return doctorId;
		}
		public void setDoctorId(int doctorId) {
			this.doctorId = doctorId;
		}
		public String getDoctorName() {
			return doctorName;
		}
		public void setDoctorName(String doctorName) {
			this.doctorName = doctorName;
		}
		public String getQualification() {
			return qualification;
		}
		public void setQualification(String qualification) {
			this.qualification = qualification;
		}
		public double getConsultationFee() {
			return consultationFee;
		}
		public void setConsultationFee(double consultationFee) {
			this.consultationFee = consultationFee;
		}
		public Department getDepartment() {
			return department;
		}
		public void setDepartment(Department department) {
			this.department = department;
		}
		public Doctor(int doctorId, String doctorName, String qualification, double consultationFee,
				Department department) {
			super();
			this.doctorId = doctorId;
			this.doctorName = doctorName;
			this.qualification = qualification;
			this.consultationFee = consultationFee;
			this.department = department;
		}
		
		
	    
	    
	    

}
