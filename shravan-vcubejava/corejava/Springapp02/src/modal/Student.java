package modal;

public class Student {

	
	private String name;
	private String addresss;
	private String sid;
	private String marks;
	
	public Student() {
		
	}
	
	public Student(String name, String addresss, String sid, String marks) {
		super();
		this.name = name;
		this.addresss = addresss;
		this.sid = sid;
		this.marks = marks;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getAddresss() {
		return addresss;
	}

	public void setAddresss(String addresss) {
		this.addresss = addresss;
	}

	public String getSid() {
		return sid;
	}

	public void setSid(String sid) {
		this.sid = sid;
	}

	public String getMarks() {
		return marks;
	}

	public void setMarks(String marks) {
		this.marks = marks;
	}
	
	
	
}
