<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="sitemesh" uri="http://www.opensymphony.com/sitemesh/decorator" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Admin - <sitemesh:write property="title"/></title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
    
    <style>
        body { background-color: #f4f6f9; }
        #wrapper { display: flex; width: 100%; align-items: stretch; }
        #sidebar-wrapper {
            min-width: 250px;
            max-width: 250px;
            min-height: 100vh;
            background: #343a40;
            color: #fff;
            transition: all 0.3s;
        }
        #sidebar-wrapper .sidebar-heading { padding: 1.5rem; font-size: 1.2rem; font-weight: bold; border-bottom: 1px solid #4b545c; }
        #sidebar-wrapper .list-group-item {
            background-color: transparent;
            color: #cfd8dc;
            border: none;
            padding: 15px 20px;
        }
        #sidebar-wrapper .list-group-item:hover { background-color: #495057; color: #fff; text-decoration: none; }
        #sidebar-wrapper .list-group-item.active { background-color: #0d6efd; color: #fff; }
        
        #page-content-wrapper { width: 100%; }
        .navbar-admin { box-shadow: 0 2px 4px rgba(0,0,0,.08); }
    </style>
    
    <sitemesh:write property="head"/>
</head>
<body>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>
<div id="wrapper">
    <div id="sidebar-wrapper">
        <div class="sidebar-heading text-center"><i class="fa-solid fa-user-shield"></i> ADMIN CP</div>
        <div class="list-group list-group-flush mt-3">
            <a href="<c:url value='/admin/home'/>" class="list-group-item list-group-item-action"><i class="fa-solid fa-gauge me-2"></i> Dashboard</a>
            <a href="<c:url value='/admin/categories'/>" class="list-group-item list-group-item-action"><i class="fa-solid fa-layer-group me-2"></i> Danh mục</a>
            <a href="<c:url value='/admin/books'/>" class="list-group-item list-group-item-action"><i class="fa-solid fa-book me-2"></i> Quản lý Sách</a>
            <a href="<c:url value='/admin/authors'/>" class="list-group-item list-group-item-action"><i class="fa-solid fa-feather me-2"></i> Quản lý Tác giả</a>
            
            <a href="<c:url value='/home'/>" class="list-group-item list-group-item-action mt-5 border-top border-secondary"><i class="fa-solid fa-arrow-left me-2"></i> Về trang chủ</a>
            <a href="<c:url value='/logout'/>" class="list-group-item list-group-item-action text-danger"><i class="fa-solid fa-right-from-bracket me-2"></i> Đăng xuất</a>
        </div>
    </div>
    <div id="page-content-wrapper">
        <nav class="navbar navbar-expand-lg navbar-light bg-white border-bottom navbar-admin px-4 py-3">
            <h4 class="mb-0 text-secondary">Hệ thống quản lý</h4>
            
            <div class="collapse navbar-collapse" id="navbarSupportedContent">
                <ul class="navbar-nav ms-auto mt-2 mt-lg-0">
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle fw-bold" href="#" id="navbarDropdown" role="button" data-bs-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                            <i class="fa-solid fa-circle-user me-1"></i> ${sessionScope.account.fullname}
                        </a>
                        <div class="dropdown-menu dropdown-menu-end shadow" aria-labelledby="navbarDropdown">
                            <a class="dropdown-item" href="<c:url value='/user/profile'/>">Hồ sơ cá nhân</a>
                            <div class="dropdown-divider"></div>
                            <a class="dropdown-item text-danger" href="<c:url value='/logout'/>">Đăng xuất</a>
                        </div>
                    </li>
                </ul>
            </div>
        </nav>

        <div class="container-fluid py-4">
            <sitemesh:write property="body"/>
        </div>
    </div>
    </div>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>