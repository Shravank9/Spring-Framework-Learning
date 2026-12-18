package modal;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;

public class TestDriver {

	public static void main(String args[]) {
		
		ApplicationContext context =
			    new ClassPathXmlApplicationContext("modal/beans.xml");
		Student s=(Student)context.getBean("m1");

//		Student s = new Student();

//		s.setAddresss("hyderabad");
//		s.setMarks("100");
//		s.setName("Shiva");
//		s.setSid("01");

		System.out.println(s.getAddresss());
		System.out.println(s.getMarks());
		System.out.println(s.getName());
		System.out.println(s.getSid());

	}

}
