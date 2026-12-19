package com.shravan.springbootapp03;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;

import com.shravan.modal.Student;

/**
 * Hello world!
 *
 */
public class App 
{
    public static void main( String[] args )
    {
    	
        System.out.println( "Hello World!" );

    	
    	ApplicationContext context =new ClassPathXmlApplicationContext("beans.xml");
    	Student s=(Student)context.getBean("s");
    	
    	
    	System.out.println(s.getName());
    	System.out.println(s.getSid());
    	System.out.println(s.getAddress().getPincode());
    	System.out.println(s.getAddress().getCity());
    	System.out.println(s.getAddress().getDistrict());
    	System.out.println(s.getAddress().getState());
    
    	
    	
    }
}
