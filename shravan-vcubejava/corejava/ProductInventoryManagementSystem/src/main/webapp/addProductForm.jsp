
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Add Product | InventoryPro</title>

<!-- Bootstrap 5 -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<!-- Bootstrap Icons -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
      rel="stylesheet">

<style>

:root {
    --primary: #4f46e5;
    --primary-hover: #4338ca;
    --bg: #f5f7fb;
    --border: #e5e7eb;
    --text-muted: #6b7280;
}

* {
    box-sizing: border-box;
}

body {
    font-family: 'Segoe UI', Arial, sans-serif;
    background: var(--bg);
    color: #111827;
    margin: 0;
}

/* Navbar */

.navbar-custom {
    background: #111827;
    padding: 16px 35px;
    color: white;
}

.brand {
    font-size: 22px;
    font-weight: 700;
    color: white;
    text-decoration: none;
}

.brand i {
    color: #818cf8;
    margin-right: 10px;
}

.nav-link-custom {
    color: #d1d5db;
    text-decoration: none;
    font-size: 14px;
}

.nav-link-custom:hover {
    color: white;
}

/* Main content */

.main-container {
    max-width: 1050px;
    margin: 40px auto;
    padding: 0 20px;
}

.page-heading {
    margin-bottom: 28px;
}

.page-heading h1 {
    font-size: 28px;
    font-weight: 700;
    margin-bottom: 8px;
}

.page-heading p {
    color: var(--text-muted);
    margin: 0;
    font-size: 14px;
}

/* Form card */

.form-card {
    background: white;
    border: 1px solid var(--border);
    border-radius: 15px;
    box-shadow: 0 5px 25px rgba(0,0,0,0.03);
    overflow: hidden;
}

.form-header {
    padding: 25px 30px;
    border-bottom: 1px solid var(--border);
    display: flex;
    align-items: center;
    gap: 15px;
}

.header-icon {
    width: 48px;
    height: 48px;
    border-radius: 12px;
    background: #eef2ff;
    color: var(--primary);
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 22px;
}

.form-header h4 {
    margin: 0;
    font-size: 18px;
    font-weight: 700;
}

.form-header p {
    margin: 5px 0 0;
    font-size: 13px;
    color: var(--text-muted);
}

.form-body {
    padding: 30px;
}

/* Sections */

.section-heading {
    font-size: 15px;
    font-weight: 700;
    margin-bottom: 22px;
    display: flex;
    align-items: center;
    gap: 10px;
}

.section-heading i {
    color: var(--primary);
    font-size: 18px;
}

.form-section {
    margin-bottom: 35px;
}

/* Form fields */

.form-label {
    font-size: 13px;
    font-weight: 600;
    color: #374151;
    margin-bottom: 8px;
}

.form-control,
.form-select {
    border: 1px solid #d1d5db;
    border-radius: 9px;
    padding: 11px 13px;
    font-size: 14px;
    background-color: white;
}

.form-control:focus,
.form-select:focus {
    border-color: var(--primary);
    box-shadow: 0 0 0 3px rgba(79,70,229,0.12);
}

textarea {
    resize: vertical;
}

.field-hint {
    font-size: 11px;
    color: #9ca3af;
    margin-top: 6px;
}

/* Buttons */

.form-footer {
    border-top: 1px solid var(--border);
    padding: 22px 30px;
    background: #fafbfc;
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 15px;
    flex-wrap: wrap;
}

.btn-save {
    background: var(--primary);
    color: white;
    border: none;
    border-radius: 9px;
    padding: 12px 24px;
    font-size: 14px;
    font-weight: 600;
    transition: 0.2s;
}

.btn-save:hover {
    background: var(--primary-hover);
    color: white;
    transform: translateY(-1px);
    box-shadow: 0 4px 12px rgba(79,70,229,0.2);
}

.btn-cancel {
    background: white;
    color: #374151;
    border: 1px solid #d1d5db;
    border-radius: 9px;
    padding: 12px 22px;
    font-size: 14px;
    font-weight: 600;
    text-decoration: none;
    transition: 0.2s;
}

.btn-cancel:hover {
    background: #f3f4f6;
    color: #111827;
}

.footer-text {
    font-size: 12px;
    color: #9ca3af;
}

/* Responsive */

@media(max-width: 600px) {

    .navbar-custom {
        padding: 15px 20px;
    }

    .main-container {
        margin: 25px auto;
    }

    .form-body {
        padding: 20px;
    }

    .form-header {
        padding: 20px;
    }

    .form-footer {
        padding: 20px;
    }

    .page-heading h1 {
        font-size: 23px;
    }

}

</style>

</head>

<body>

<!-- Navbar -->

<nav class="navbar-custom d-flex justify-content-between align-items-center">

    <a href="${pageContext.request.contextPath}/" class="brand">
        <i class="bi bi-box-seam"></i> InventoryPro
    </a>

    <a href="${pageContext.request.contextPath}/"
       class="nav-link-custom">

        <i class="bi bi-arrow-left"></i>
        Back to Dashboard

    </a>

</nav>

<!-- Main content -->

<div class="main-container">

    <!-- Heading -->

    <div class="page-heading">

        <h1>Add New Product</h1>

        <p>
            Add a new item to your inventory and manage its stock details.
        </p>

    </div>

    <!-- Form card -->

    <div class="form-card">

        <div class="form-header">

            <div class="header-icon">
                <i class="bi bi-plus-circle"></i>
            </div>

            <div>
                <h4>Product Information</h4>

                <p>
                    Fill in the product details below to add it to your inventory.
                </p>
            </div>

        </div>

        <form action="${pageContext.request.contextPath}/addProduct"
              method="post">

            <div class="form-body">

                <!-- Basic details -->

                <div class="form-section">

                    <div class="section-heading">
                        <i class="bi bi-box"></i>
                        Basic Product Details
                    </div>

                    <div class="row g-4">

                        <div class="col-md-6">

                            <label class="form-label">
                                Product Name <span class="text-danger">*</span>
                            </label>

                            <input type="text"
                                   class="form-control"
                                   name="productName"
                                   placeholder="Enter product name"
                                   required>

                        </div>

                        <div class="col-md-6">

                            <label class="form-label">Brand</label>

                            <input type="text"
                                   class="form-control"
                                   name="brand"
                                   placeholder="Enter brand name">

                        </div>

                        <div class="col-md-6">

                            <label class="form-label">Category</label>

                            <input type="text"
                                   class="form-control"
                                   name="category"
                                   placeholder="Enter product category">

                        </div>

                        <div class="col-md-6">

                            <label class="form-label">Description</label>

                            <input type="text"
                                   class="form-control"
                                   name="description"
                                   placeholder="Short product description">

                        </div>

                    </div>

                </div>

                <!-- Stock and price -->

                <div class="form-section">

                    <div class="section-heading">
                        <i class="bi bi-graph-up"></i>
                        Stock & Pricing
                    </div>

                    <div class="row g-4">

                        <div class="col-md-6">

                            <label class="form-label">
                                Price (₹) <span class="text-danger">*</span>
                            </label>

                            <input type="number"
                                   class="form-control"
                                   name="price"
                                   step="0.01"
                                   min="0"
                                   placeholder="0.00"
                                   required>

                        </div>

                        <div class="col-md-6">

                            <label class="form-label">
                                Stock Quantity <span class="text-danger">*</span>
                            </label>

                            <input type="number"
                                   class="form-control"
                                   name="quantity"
                                   min="0"
                                   placeholder="Enter available quantity"
                                   required>

                        </div>

                        <div class="col-md-6">

                            <label class="form-label">Manufacture Date</label>

                            <input type="date"
                                   class="form-control"
                                   name="manufactureDate">

                        </div>

                        <div class="col-md-6">

                            <label class="form-label">Expiry Date</label>

                            <input type="date"
                                   class="form-control"
                                   name="expiryDate">

                        </div>

                    </div>

                </div>

                <!-- Supplier -->

                <div class="form-section">

                    <div class="section-heading">
                        <i class="bi bi-truck"></i>
                        Supplier Information
                    </div>

                    <div class="row g-4">

                        <div class="col-md-6">

                            <label class="form-label">Supplier Name</label>

                            <input type="text"
                                   class="form-control"
                                   name="supplierName"
                                   placeholder="Enter supplier name">

                        </div>

                        <div class="col-md-6">

                            <label class="form-label">Supplier Email</label>

                            <input type="email"
                                   class="form-control"
                                   name="supplierEmail"
                                   placeholder="supplier@example.com">

                        </div>

                    </div>

                </div>

                <!-- Status -->

                <div class="form-section mb-0">

                    <div class="section-heading">
                        <i class="bi bi-toggle-on"></i>
                        Product Status
                    </div>

                    <div class="row g-4">

                        <div class="col-md-6">

                            <label class="form-label">
                                Status <span class="text-danger">*</span>
                            </label>

                            <select class="form-select"
                                    name="status"
                                    required>

                                <option value="">Select Product Status</option>

                                <option value="Active">Active</option>

                                <option value="Inactive">Inactive</option>

                            </select>

                            <div class="field-hint">
                                Choose whether this product is currently active.
                            </div>

                        </div>

                    </div>

                </div>

            </div>

            <!-- Footer buttons -->

            <div class="form-footer">

                <div class="footer-text">
                    <i class="bi bi-info-circle"></i>
                    Product ID and Created At are generated automatically.
                </div>

                <div class="d-flex gap-3">

                    <a href="${pageContext.request.contextPath}/"
                       class="btn-cancel">

                        <i class="bi bi-x-lg"></i>
                        Cancel

                    </a>

                    <button type="submit" class="btn-save">

                        <i class="bi bi-plus-circle"></i>
                        Save Product

                    </button>

                </div>

            </div>

        </form>

    </div>

</div>

</body>
</html>
