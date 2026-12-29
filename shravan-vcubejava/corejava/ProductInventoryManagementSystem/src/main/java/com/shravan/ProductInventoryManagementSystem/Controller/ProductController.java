package com.shravan.ProductInventoryManagementSystem.Controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import com.shravan.ProductInventoryManagementSystem.DAO.ProductDAO;
import com.shravan.ProductInventoryManagementSystem.modal.Product;

@Controller

public class ProductController {

	@Autowired
	ProductDAO productDAO;

	@RequestMapping("/")
	public String getPage(Model model) {

		List<Product> product = productDAO.getAllProduct();
		model.addAttribute("products", product);

		return "index";

	}

	@RequestMapping(value = "/addProductForm", method = RequestMethod.GET)
	public String getFormPage(Model model) {
		model.addAttribute("product", new Product());
		return "addProductForm";

	}

	@RequestMapping(value = "/addProduct", method = RequestMethod.POST)
	public String addProduct(@ModelAttribute Product product) {
		productDAO.insertproduct(product);
		return "redirect:/";
	}

	@GetMapping("/deleteProduct/{id}")
	public String deleteByProductID(@PathVariable("id") int id) {

		productDAO.deleteByProductID(id);

		return "redirect:/";

	}

	@GetMapping("/editProduct/{id}")
	public String editProductByID(@PathVariable("id") int id, Model model) {

		Product product = productDAO.getProductByID(id);
		model.addAttribute("product", product);
		return "editProduct";

	}

	@RequestMapping(value = "/updateProduct/{id}", method = RequestMethod.POST)
	public String updateProductByID(@PathVariable("id") int id, Product product) {

		productDAO.updateProductByID(id, product);
		return "redirect:/";
	}

}
