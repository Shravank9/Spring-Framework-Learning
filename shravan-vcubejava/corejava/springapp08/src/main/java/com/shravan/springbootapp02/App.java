package com.shravan.springbootapp02;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;

import com.shravan.modal.Laptop;

/**
 * Hello world!
 *
 */
public class App {
	public static void main( String[] args )
    {
    	
    	ApplicationContext context=new ClassPathXmlApplicationContext("beans.xml");
    	
    	Laptop l=(Laptop)context.getBean("m");
    	
    	
        System.out.println( "Hello World!" );
    	System.out.println(l.getBrand());
    	System.out.println(l.getModel());
    	System.out.println(l.getName());
    	System.out.println(l.getPrice());


    }
}
