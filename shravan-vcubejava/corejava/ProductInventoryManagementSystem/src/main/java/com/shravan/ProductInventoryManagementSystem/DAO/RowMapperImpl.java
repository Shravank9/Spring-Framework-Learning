package com.shravan.ProductInventoryManagementSystem.DAO;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.shravan.ProductInventoryManagementSystem.modal.Product;

public class RowMapperImpl implements RowMapper<Product> {

	@Override
	public Product mapRow(ResultSet rs, int rowNum) throws SQLException {

		Product p = new Product();

		p.setProductId(rs.getInt("product_id"));
		p.setProductName(rs.getString("product_name"));
		p.setBrand(rs.getString("brand"));
		p.setCategory(rs.getString("category"));
		p.setDescription(rs.getString("description"));
		p.setPrice(rs.getDouble("price"));
		p.setQuantity(rs.getInt("quantity"));
		p.setSupplierName(rs.getString("supplier_name"));
		p.setSupplierEmail(rs.getString("supplier_email"));
		p.setManufactureDate(rs.getDate("manufacture_date"));
		p.setExpiryDate(rs.getDate("expiry_date"));
		p.setStatus(rs.getString("status"));
		p.setCreatedAt(rs.getTimestamp("created_at"));

		return p;
	}

}
