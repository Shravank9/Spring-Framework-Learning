
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>InventoryPro | Edit Product</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<!-- Bootstrap Icons -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
      rel="stylesheet">

<style>

* {
    box-sizing: border-box;
}

body {
    background: #f4f7fb;
    font-family: "Segoe UI", Arial, sans-serif;
    font-size: 17px;
    color: #1e293b;
    margin: 0;
}

/* NAVBAR */

.navbar-custom {
    background: #172554;
    padding: 20px 35px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.08);
}

.brand-name {
    color: white;
    font-size: 26px;
    font-weight: 700;
}

.brand-name i {
    color: #60a5fa;
    margin-right: 10px;
}

.nav-subtitle {
    color: #cbd5e1;
    font-size: 16px;
    margin-left: 12px;
}

/* MAIN */

.main-container {
    max-width: 1150px;
    margin: auto;
    padding: 40px 25px;
}

/* HEADER */

.page-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 20px;
    margin-bottom: 30px;
}

.page-title {
    font-size: 34px;
    font-weight: 700;
    color: #172554;
    margin-bottom: 10px;
}

.page-description {
    font-size: 18px;
    color: #64748b;
}

.back-btn {
    background: white;
    color: #334155;
    border: 1px solid #cbd5e1;
    padding: 12px 20px;
    border-radius: 9px;
    text-decoration: none;
    font-size: 17px;
    font-weight: 600;
}

.back-btn:hover {
    background: #f1f5f9;
}

/* FORM CARD */

.form-card {
    background: white;
    border: 1px solid #e2e8f0;
    border-radius: 16px;
    padding: 40px;
    box-shadow: 0 5px 20px rgba(0,0,0,0.04);
}

/* SECTION */

.form-section {
    margin-bottom: 35px;
}

.section-heading {
    font-size: 23px;
    font-weight: 700;
    color: #172554;
    padding-bottom: 15px;
    border-bottom: 1px solid #e2e8f0;
    margin-bottom: 25px;
}

.section-heading i {
    color: #2563eb;
    margin-right: 10px;
}

/* LABELS */

.form-label {
    font-size: 17px;
    font-weight: 600;
    color: #334155;
    margin-bottom: 10px;
}

.required {
    color: #dc2626;
}

/* INPUTS */

.form-control,
.form-select {
    font-size: 17px;
    padding: 14px 16px;
    border: 1px solid #cbd5e1;
    border-radius: 9px;
    min-height: 54px;
}

.form-control:focus,
.form-select:focus {
    border-color: #2563eb;
    box-shadow: 0 0 0 4px rgba(37,99,235,0.12);
}

.form-control[readonly] {
    background: #f1f5f9;
    color: #64748b;
}

textarea.form-control {
    min-height: 130px;
    resize: vertical;
}

/* HELP TEXT */

.form-text {
    font-size: 15px;
    color: #64748b;
    margin-top: 8px;
}

/* BUTTONS */

.button-section {
    display: flex;
    justify-content: flex-end;
    gap: 15px;
    padding-top: 25px;
    border-top: 1px solid #e2e8f0;
    flex-wrap: wrap;
}

.cancel-btn {
    background: white;
    color: #334155;
    border: 1px solid #cbd5e1;
    padding: 14px 25px;
    border-radius: 9px;
    font-size: 17px;
    font-weight: 600;
    text-decoration: none;
}

.cancel-btn:hover {
    background: #f1f5f9;
}

.update-btn {
    background: #2563eb;
    color: white;
    border: none;
    padding: 14px 28px;
    border-radius: 9px;
    font-size: 17px;
    font-weight: 700;
}

.update-btn:hover {
    background: #1d4ed8;
}

/* FOOTER */

.footer {
    text-align: center;
    color: #64748b;
    font-size: 16px;
    padding: 30px 15px;
}

/* RESPONSIVE */

@media (max-width: 768px) {

    .main-container {
        padding: 25px 15px;
    }

    .form-card {
        padding: 25px 20px;
    }

    .page-title {
        font-size: 28px;
    }

    .navbar-custom {
        padding: 18px 20px;
    }

    .nav-subtitle {
        display: block;
        margin-left: 0;
        margin-top: 5px;
    }

    .button-section {
        flex-direction: column-reverse;
    }

    .button-section a,
    .button-section button {
        width: 100%;
        text-align: center;
    }
}

</style>

</head>

<body>

<!-- NAVBAR -->

<nav class="navbar-custom">

    <div class="brand-name">
        <i class="bi bi-box-seam"></i>InventoryPro

        <span class="nav-subtitle">
            Product Management System
        </span>
    </div>

</nav>

<!-- MAIN -->

<div class="main-container">

    <!-- PAGE HEADER -->

    <div class="page-header">

        <div>

            <h1 class="page-title">
                <i class="bi bi-pencil-square me-2"></i>
                Edit Product
            </h1>

            <p class="page-description">
                Update product information, stock, pricing and supplier details.
            </p>

        </div>

        <a href="${pageContext.request.contextPath}/"
           class="back-btn">

            <i class="bi bi-arrow-left me-2"></i>
            Back to Inventory

        </a>

    </div>

    <!-- FORM CARD -->

    <div class="form-card">

        <form action="${pageContext.request.contextPath}/updateProduct/${product.productId}"
              method="post">

            <!-- BASIC DETAILS -->

            <div class="form-section">

                <h2 class="section-heading">
                    <i class="bi bi-box-seam"></i>
                    Basic Product Information
                </h2>

                <div class="row g-4">

                    <div class="col-md-6">

                        <label class="form-label">
                            Product ID
                        </label>

                        <input type="text"
                               class="form-control"
                               value="${product.productId}"
                               readonly>

                    </div>

                    <div class="col-md-6">

                        <label class="form-label">
                            Product Name <span class="required">*</span>
                        </label>

                        <input type="text"
                               name="productName"
                               class="form-control"
                               value="${product.productName}"
                               required>

                    </div>

                    <div class="col-md-6">

                        <label class="form-label">
                            Brand <span class="required">*</span>
                        </label>

                        <input type="text"
                               name="brand"
                               class="form-control"
                               value="${product.brand}"
                               required>

                    </div>

                    <div class="col-md-6">

                        <label class="form-label">
                            Category <span class="required">*</span>
                        </label>

                        <select name="category"
                                class="form-select"
                                required>

                            <option value="Electronics"
                                ${product.category == 'Electronics' ? 'selected' : ''}>
                                Electronics
                            </option>

                            <option value="Furniture"
                                ${product.category == 'Furniture' ? 'selected' : ''}>
                                Furniture
                            </option>

                            <option value="Clothing"
                                ${product.category == 'Clothing' ? 'selected' : ''}>
                                Clothing
                            </option>

                            <option value="Food"
                                ${product.category == 'Food' ? 'selected' : ''}>
                                Food
                            </option>

                            <option value="Accessories"
                                ${product.category == 'Accessories' ? 'selected' : ''}>
                                Accessories
                            </option>

                            <option value="Other"
                                ${product.category == 'Other' ? 'selected' : ''}>
                                Other
                            </option>

                        </select>

                    </div>

                    <div class="col-12">

                        <label class="form-label">
                            Product Description
                        </label>

                        <textarea name="description"
                                  class="form-control"
                                  rows="4">${product.description}</textarea>

                        <div class="form-text">
                            Provide specifications or other important product details.
                        </div>

                    </div>

                </div>

            </div>

            <!-- STOCK AND PRICE -->

            <div class="form-section">

                <h2 class="section-heading">
                    <i class="bi bi-currency-rupee"></i>
                    Stock & Pricing
                </h2>

                <div class="row g-4">

                    <div class="col-md-6">

                        <label class="form-label">
                            Price (₹) <span class="required">*</span>
                        </label>

                        <input type="number"
                               name="price"
                               class="form-control"
                               value="${product.price}"
                               min="0"
                               step="0.01"
                               required>

                    </div>

                    <div class="col-md-6">

                        <label class="form-label">
                            Quantity <span class="required">*</span>
                        </label>

                        <input type="number"
                               name="quantity"
                               class="form-control"
                               value="${product.quantity}"
                               min="0"
                               required>

                    </div>

                </div>

            </div>

            <!-- SUPPLIER DETAILS -->

            <div class="form-section">

                <h2 class="section-heading">
                    <i class="bi bi-truck"></i>
                    Supplier Information
                </h2>

                <div class="row g-4">

                    <div class="col-md-6">

                        <label class="form-label">
                            Supplier Name <span class="required">*</span>
                        </label>

                        <input type="text"
                               name="supplierName"
                               class="form-control"
                               value="${product.supplierName}"
                               required>

                    </div>

                    <div class="col-md-6">

                        <label class="form-label">
                            Supplier Email <span class="required">*</span>
                        </label>

                        <input type="email"
                               name="supplierEmail"
                               class="form-control"
                               value="${product.supplierEmail}"
                               required>

                    </div>

                </div>

            </div>

            <!-- DATE AND STATUS -->

            <div class="form-section">

                <h2 class="section-heading">
                    <i class="bi bi-calendar-check"></i>
                    Product Lifecycle & Status
                </h2>

                <div class="row g-4">

                    <div class="col-md-6">

                        <label class="form-label">
                            Manufacture Date
                        </label>

                        <input type="date"
                               name="manufactureDate"
                               class="form-control"
                               value="${product.manufactureDate}">

                    </div>

                    <div class="col-md-6">

                        <label class="form-label">
                            Expiry Date
                        </label>

                        <input type="date"
                               name="expiryDate"
                               class="form-control"
                               value="${product.expiryDate}">

                    </div>

                    <div class="col-md-6">

                        <label class="form-label">
                            Product Status <span class="required">*</span>
                        </label>

                        <select name="status"
                                class="form-select"
                                required>

                            <option value="Active"
                                ${product.status == 'Active' ? 'selected' : ''}>
                                Active
                            </option>

                            <option value="Inactive"
                                ${product.status == 'Inactive' ? 'selected' : ''}>
                                Inactive
                            </option>

                        </select>

                    </div>

                    <div class="col-md-6">

                        <label class="form-label">
                            Created At
                        </label>

                        <input type="text"
                               class="form-control"
                               value="${product.createdAt}"
                               readonly>

                    </div>

                </div>

            </div>

            <!-- BUTTONS -->

            <div class="button-section">

                <a href="${pageContext.request.contextPath}/"
                   class="cancel-btn">

                    <i class="bi bi-x-circle me-2"></i>
                    Cancel

                </a>

                <button type="submit"
                        class="update-btn">

                    <i class="bi bi-check-circle me-2"></i>
                    Update Product

                </button>

            </div>

        </form>

    </div>

    <!-- FOOTER -->

    <div class="footer">

        <i class="bi bi-box-seam me-1"></i>
        InventoryPro &copy; 2026 | Product Inventory Management System

    </div>

</div>

</body>
</html>
