package springboot01.modal;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;

public class TestDriver {

	
	public static void main(String args[]) {
		
		ApplicationContext context =new ClassPathXmlApplicationContext("springboot01/modal/beans.xml");
		Mobile m=(Mobile) context.getBean("m1");
		
		System.out.println(m.getModel());
		System.out.println(m.getName());
		System.out.println(m.getPrice());
		System.out.println(m);
		
	}
}

