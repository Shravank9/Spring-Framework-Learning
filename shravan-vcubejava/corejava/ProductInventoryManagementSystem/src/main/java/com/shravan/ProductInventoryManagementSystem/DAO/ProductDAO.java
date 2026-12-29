package com.shravan.ProductInventoryManagementSystem.DAO;

import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;

import com.shravan.ProductInventoryManagementSystem.modal.Product;

public class ProductDAO {

	JdbcTemplate jdbcTemplate;

	public void setJdbcTemplate(JdbcTemplate jdbcTemplate) {
		this.jdbcTemplate = jdbcTemplate;
	}

	public int insertproduct(Product product) {

		String sql = "INSERT INTO products " + "(product_name, brand, category, description, price, quantity, "
				+ "supplier_name, supplier_email, manufacture_date, expiry_date, status) " + "VALUES ('"
				+ product.getProductName() + "', '" + product.getBrand() + "', '" + product.getCategory() + "', '"
				+ product.getDescription() + "', " + product.getPrice() + ", " + product.getQuantity() + ", '"
				+ product.getSupplierName() + "', '" + product.getSupplierEmail() + "', '"
				+ product.getManufactureDate() + "', '" + product.getExpiryDate() + "', '" + product.getStatus() + "')";

		return jdbcTemplate.update(sql);
	}

	public List<Product> getAllProduct() {
		String sql = "select * from products";

		return jdbcTemplate.query(sql, new RowMapperImpl());
	}

	public Product getProductByID(int id) {

		String sql = "select * from products where product_id= " + id;
		return jdbcTemplate.queryForObject(sql, new RowMapperImpl());
	}

	public int updateProductByID(int id, Product p) {

		String sql = "UPDATE products SET " + "product_name=?, " + "brand=?, " + "category=?, " + "description=?, "
				+ "price=?, " + "quantity=?, " + "supplier_name=?, " + "supplier_email=?, " + "manufacture_date=?, "
				+ "expiry_date=?, " + "status=? " + "WHERE product_id=?";

		return jdbcTemplate.update(sql, p.getProductName(), p.getBrand(), p.getCategory(), p.getDescription(),
				p.getPrice(), p.getQuantity(), p.getSupplierName(), p.getSupplierEmail(), p.getManufactureDate(),
				p.getExpiryDate(), p.getStatus(), id);
	}

	public void deleteByProductID(int id) {

		String sql = "delete from products where  product_id= " + id;

		jdbcTemplate.update(sql);

	}

}
