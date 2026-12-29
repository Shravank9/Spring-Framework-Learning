
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>InventoryPro | Product Management</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<!-- Bootstrap Icons -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
      rel="stylesheet">

<style>

/* ================= GLOBAL ================= */

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    background: #f4f7fb;
    font-family: "Segoe UI", Arial, sans-serif;
    font-size: 16px;
    color: #1e293b;
}

/* ================= NAVBAR ================= */

.navbar-custom {
    background: #172554;
    padding: 18px 35px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.08);
}

.brand-name {
    color: white;
    font-size: 25px;
    font-weight: 700;
    letter-spacing: 0.5px;
}

.brand-name i {
    color: #60a5fa;
    margin-right: 10px;
}

.nav-subtitle {
    color: #cbd5e1;
    font-size: 15px;
    margin-left: 12px;
}

/* ================= MAIN CONTAINER ================= */

.main-container {
    max-width: 1600px;
    margin: auto;
    padding: 35px;
}

/* ================= PAGE HEADER ================= */

.page-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 20px;
    flex-wrap: wrap;
    margin-bottom: 30px;
}

.page-title {
    font-size: 32px;
    font-weight: 700;
    color: #172554;
    margin-bottom: 8px;
}

.page-description {
    color: #64748b;
    font-size: 17px;
}

.add-btn {
    background: #2563eb;
    color: white;
    border: none;
    padding: 14px 23px;
    border-radius: 9px;
    font-size: 16px;
    font-weight: 600;
    text-decoration: none;
    transition: 0.2s;
}

.add-btn:hover {
    background: #1d4ed8;
    color: white;
    transform: translateY(-2px);
}

/* ================= STATISTICS ================= */

.stats-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 25px;
    margin-bottom: 35px;
}

.stat-card {
    background: white;
    padding: 28px;
    border-radius: 14px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.04);
    border: 1px solid #e2e8f0;
}

.stat-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.stat-title {
    font-size: 16px;
    color: #64748b;
    font-weight: 600;
}

.stat-icon {
    width: 52px;
    height: 52px;
    border-radius: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 25px;
}

.icon-blue {
    background: #dbeafe;
    color: #2563eb;
}

.icon-green {
    background: #dcfce7;
    color: #16a34a;
}

.icon-purple {
    background: #f3e8ff;
    color: #9333ea;
}

.stat-value {
    font-size: 32px;
    font-weight: 700;
    margin-top: 20px;
    color: #172554;
}

/* ================= TABLE CARD ================= */

.table-card {
    background: white;
    border-radius: 14px;
    padding: 28px;
    border: 1px solid #e2e8f0;
    box-shadow: 0 4px 15px rgba(0,0,0,0.04);
}

.table-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 20px;
    flex-wrap: wrap;
    margin-bottom: 25px;
}

.table-title {
    font-size: 24px;
    font-weight: 700;
    color: #172554;
}

.table-subtitle {
    color: #64748b;
    font-size: 16px;
    margin-top: 5px;
}

/* ================= SEARCH ================= */

.search-box {
    position: relative;
    width: 320px;
    max-width: 100%;
}

.search-box i {
    position: absolute;
    left: 15px;
    top: 15px;
    color: #64748b;
    font-size: 18px;
}

.search-input {
    width: 100%;
    padding: 12px 15px 12px 43px;
    border: 1px solid #cbd5e1;
    border-radius: 9px;
    font-size: 16px;
    outline: none;
}

.search-input:focus {
    border-color: #2563eb;
    box-shadow: 0 0 0 3px rgba(37,99,235,0.12);
}

/* ================= TABLE ================= */

.table-responsive {
    overflow-x: auto;
    border-radius: 10px;
}

.product-table {
    width: 100%;
    min-width: 1500px;
    border-collapse: separate;
    border-spacing: 0;
    font-size: 16px;
}

.product-table thead th {
    background: #f1f5f9;
    color: #334155;
    font-size: 16px;
    font-weight: 700;
    padding: 20px 16px;
    white-space: nowrap;
    border-bottom: 2px solid #e2e8f0;
}

.product-table tbody td {
    padding: 20px 16px;
    border-bottom: 1px solid #e2e8f0;
    vertical-align: middle;
    color: #475569;
    font-size: 16px;
}

.product-table tbody tr:hover {
    background: #f8fafc;
}

.product-name {
    font-size: 17px;
    font-weight: 700;
    color: #172554;
}

.product-id {
    color: #64748b;
    font-weight: 600;
}

.description-cell {
    min-width: 320px;
    max-width: 420px;
    white-space: normal;
    line-height: 1.7;
    font-size: 16px;
    color: #475569;
}

.price {
    font-size: 17px;
    font-weight: 700;
    color: #172554;
    white-space: nowrap;
}

.quantity {
    font-size: 17px;
    font-weight: 700;
}

.supplier-cell {
    min-width: 180px;
    white-space: normal;
    line-height: 1.5;
}

.date-cell {
    white-space: nowrap;
}

/* ================= STATUS ================= */

.status-badge {
    padding: 8px 13px;
    border-radius: 20px;
    font-size: 14px;
    font-weight: 700;
    display: inline-block;
}

.status-active {
    background: #dcfce7;
    color: #166534;
}

.status-inactive {
    background: #fee2e2;
    color: #991b1b;
}

/* ================= ACTION BUTTONS ================= */

.action-buttons {
    display: flex;
    gap: 10px;
}

.edit-btn {
    background: #eff6ff;
    color: #2563eb;
    border: 1px solid #bfdbfe;
    padding: 9px 14px;
    border-radius: 7px;
    text-decoration: none;
    font-size: 15px;
    font-weight: 600;
}

.edit-btn:hover {
    background: #2563eb;
    color: white;
}

.delete-btn {
    background: #fff1f2;
    color: #e11d48;
    border: 1px solid #fecdd3;
    padding: 9px 14px;
    border-radius: 7px;
    text-decoration: none;
    font-size: 15px;
    font-weight: 600;
}

.delete-btn:hover {
    background: #e11d48;
    color: white;
}

/* ================= EMPTY STATE ================= */

.empty-state {
    text-align: center;
    padding: 60px 20px;
}

.empty-state i {
    font-size: 55px;
    color: #94a3b8;
}

.empty-state h4 {
    margin-top: 20px;
    font-size: 24px;
    font-weight: 700;
    color: #172554;
}

.empty-state p {
    font-size: 17px;
    color: #64748b;
}

/* ================= FOOTER ================= */

.footer {
    text-align: center;
    color: #64748b;
    font-size: 15px;
    padding: 30px 15px;
}

/* ================= RESPONSIVE ================= */

@media (max-width: 900px) {

    .main-container {
        padding: 20px;
    }

    .stats-grid {
        grid-template-columns: 1fr;
    }

    .page-title {
        font-size: 27px;
    }

    .table-card {
        padding: 20px;
    }

    .navbar-custom {
        padding: 18px 20px;
    }
}

</style>

</head>

<body>

<!-- NAVBAR -->

<nav class="navbar-custom">
    <div class="brand-name">
        <i class="bi bi-box-seam"></i>InventoryPro
        <span class="nav-subtitle">Product Management System</span>
    </div>
</nav>

<!-- MAIN -->

<div class="main-container">

    <!-- PAGE HEADER -->

    <div class="page-header">

        <div>
            <h1 class="page-title">Inventory Dashboard</h1>

            <p class="page-description">
                Manage products, stock levels, suppliers and inventory value.
            </p>
        </div>

        <a href="${pageContext.request.contextPath}/addProductForm"
           class="add-btn">

            <i class="bi bi-plus-circle me-2"></i>
            Add New Product

        </a>

    </div>

    <!-- STATISTICS -->

    <div class="stats-grid">

        <!-- TOTAL PRODUCTS -->

        <div class="stat-card">

            <div class="stat-header">

                <span class="stat-title">Total Products</span>

                <div class="stat-icon icon-blue">
                    <i class="bi bi-box-seam"></i>
                </div>

            </div>

            <div class="stat-value">
                <c:out value="${products.size()}" />
            </div>

        </div>

        <!-- TOTAL STOCK -->

        <div class="stat-card">

            <div class="stat-header">

                <span class="stat-title">Total Stock Quantity</span>

                <div class="stat-icon icon-green">
                    <i class="bi bi-stack"></i>
                </div>

            </div>

            <div class="stat-value">

                <c:set var="totalStock" value="0" />

                <c:forEach var="p" items="${products}">
                    <c:set var="totalStock"
                           value="${totalStock + p.quantity}" />
                </c:forEach>

                <c:out value="${totalStock}" />

            </div>

        </div>

        <!-- INVENTORY VALUE -->

        <div class="stat-card">

            <div class="stat-header">

                <span class="stat-title">Inventory Value</span>

                <div class="stat-icon icon-purple">
                    <i class="bi bi-currency-rupee"></i>
                </div>

            </div>

            <div class="stat-value">

                <c:set var="totalValue" value="0" />

                <c:forEach var="p" items="${products}">
                    <c:set var="totalValue"
                           value="${totalValue + (p.price * p.quantity)}" />
                </c:forEach>

                ₹<c:out value="${totalValue}" />

            </div>

        </div>

    </div>

    <!-- PRODUCT TABLE -->

    <div class="table-card">

        <div class="table-header">

            <div>

                <h2 class="table-title">
                    <i class="bi bi-list-ul me-2"></i>
                    Product Inventory
                </h2>

                <p class="table-subtitle">
                    View and manage all products in your inventory.
                </p>

            </div>

            <div class="search-box">

                <i class="bi bi-search"></i>

                <input type="text"
                       id="searchInput"
                       class="search-input"
                       placeholder="Search products, brands, suppliers...">

            </div>

        </div>

        <div class="table-responsive">

            <table class="product-table" id="productTable">

                <thead>

                    <tr>
                        <th>Product ID</th>
                        <th>Product Name</th>
                        <th>Brand</th>
                        <th>Category</th>
                        <th>Description</th>
                        <th>Price</th>
                        <th>Quantity</th>
                        <th>Supplier</th>
                        <th>Supplier Email</th>
                        <th>Manufacture Date</th>
                        <th>Expiry Date</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>

                </thead>

                <tbody>

                    <c:forEach var="p" items="${products}">

                        <tr>

                            <td class="product-id">
                                #${p.productId}
                            </td>

                            <td>
                                <div class="product-name">
                                    ${p.productName}
                                </div>
                            </td>

                            <td>
                                ${p.brand}
                            </td>

                            <td>
                                ${p.category}
                            </td>

                            <td class="description-cell">
                                ${p.description}
                            </td>

                            <td class="price">
                                ₹${p.price}
                            </td>

                            <td class="quantity">
                                ${p.quantity}
                            </td>

                            <td class="supplier-cell">
                                ${p.supplierName}
                            </td>

                            <td class="supplier-cell">
                                ${p.supplierEmail}
                            </td>

                            <td class="date-cell">
                                ${p.manufactureDate}
                            </td>

                            <td class="date-cell">
                                ${p.expiryDate}
                            </td>

                            <td>

                                <c:choose>

                                    <c:when test="${p.status == 'Active'}">

                                        <span class="status-badge status-active">
                                            <i class="bi bi-check-circle me-1"></i>
                                            Active
                                        </span>

                                    </c:when>

                                    <c:otherwise>

                                        <span class="status-badge status-inactive">
                                            <i class="bi bi-x-circle me-1"></i>
                                            Inactive
                                        </span>

                                    </c:otherwise>

                                </c:choose>

                            </td>

                            <td>

                                <div class="action-buttons">

                                    <a href="${pageContext.request.contextPath}/editProduct/${p.productId}"
                                       class="edit-btn">

                                        <i class="bi bi-pencil-square me-1"></i>
                                        Edit

                                    </a>

                                    <a href="${pageContext.request.contextPath}/deleteProduct/${p.productId}"
                                       class="delete-btn"
                                       onclick="return confirm('Are you sure you want to delete this product?');">

                                        <i class="bi bi-trash me-1"></i>
                                        Delete

                                    </a>

                                </div>

                            </td>

                        </tr>

                    </c:forEach>

                </tbody>

            </table>

        </div>

        <!-- EMPTY STATE -->

        <c:if test="${empty products}">

            <div class="empty-state">

                <i class="bi bi-box-seam"></i>

                <h4>No Products Available</h4>

                <p>
                    Start building your inventory by adding your first product.
                </p>

                <a href="${pageContext.request.contextPath}/addProductForm"
                   class="add-btn">

                    <i class="bi bi-plus-circle me-2"></i>
                    Add Your First Product

                </a>

            </div>

        </c:if>

    </div>

    <!-- FOOTER -->

    <div class="footer">

        <i class="bi bi-box-seam me-1"></i>
        InventoryPro &copy; 2026 | Product Inventory Management System

    </div>

</div>

<!-- SEARCH FUNCTION -->

<script>

document.getElementById("searchInput").addEventListener("keyup", function() {

    let searchValue = this.value.toLowerCase();

    let rows = document.querySelectorAll("#productTable tbody tr");

    rows.forEach(function(row) {

        let rowText = row.textContent.toLowerCase();

        if (rowText.includes(searchValue)) {
            row.style.display = "";
        } else {
            row.style.display = "none";
        }

    });

});

</script>

</body>
</html>
