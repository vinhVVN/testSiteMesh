<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<nav class="navbar navbar-expand-lg navbar-dark bg-primary sticky-top shadow-sm" style="background: linear-gradient(to right, #2c3e50, #4ca1af);">
    <div class="container">
        <a class="navbar-brand fw-bold fs-4" href="<c:url value='/home'/>">
            <i class="fa-solid fa-book-open-reader me-2"></i>BookGK
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="mainNav">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                <li class="nav-item"><a class="nav-link" href="<c:url value='/home'/>">Trang chủ</a></li>
                <li class="nav-item"><a class="nav-link" href="<c:url value='/books'/>">Sách hay</a></li>
                <c:if test="${sessionScope.account.admin}">
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">Quản trị</a>
                        <ul class="dropdown-menu shadow">
                            <li><a class="dropdown-item" href="<c:url value='/admin/home'/>"><i class="fa-solid fa-gauge me-2"></i>Dashboard</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li><a class="dropdown-item" href="<c:url value='/admin/categories'/>">Danh mục</a></li>
                            <li><a class="dropdown-item" href="<c:url value='/admin/authors'/>">Tác giả</a></li>
                            <li><a class="dropdown-item" href="<c:url value='/admin/books'/>">Sách</a></li>
                        </ul>
                    </li>
                </c:if>
            </ul>

            <form class="d-flex mx-auto w-50" action="<c:url value='/books'/>" method="get">
                <div class="input-group">
                    <input class="form-control border-0 rounded-start-pill" type="search" name="keyword" placeholder="Tìm kiếm sách, tác giả...">
                    <button class="btn btn-light rounded-end-pill text-primary" type="submit"><i class="fa-solid fa-search"></i></button>
                </div>
            </form>

            <ul class="navbar-nav ms-auto">
                <c:choose>
                    <c:when test="${empty sessionScope.account}">
                        <li class="nav-item"><a class="nav-link" href="<c:url value='/login'/>">Đăng nhập</a></li>
                        <li class="nav-item"><a class="nav-link btn btn-light text-primary ms-2 px-3 rounded-pill" href="<c:url value='/register'/>">Đăng ký</a></li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle d-flex align-items-center" href="#" data-bs-toggle="dropdown">
                                <c:if test="${not empty sessionScope.account.images}">
                                    <img src="<c:url value='/upload/user/${sessionScope.account.images}'/>" class="rounded-circle me-2 border border-2 border-white" width="35" height="35" style="object-fit:cover;">
                                </c:if>
                                <c:if test="${empty sessionScope.account.images}">
                                    <div class="rounded-circle me-2 bg-light text-primary d-flex align-items-center justify-content-center" style="width:35px; height:35px;"><i class="fa-solid fa-user"></i></div>
                                </c:if>
                                <span>${sessionScope.account.fullname}</span>
                            </a>
                            <ul class="dropdown-menu dropdown-menu-end shadow">
                                <li><a class="dropdown-item" href="<c:url value='/user/profile'/>"><i class="fa-solid fa-id-card me-2"></i>Hồ sơ</a></li>
                                <li><hr class="dropdown-divider"></li>
                                <li><a class="dropdown-item text-danger" href="<c:url value='/logout'/>"><i class="fa-solid fa-right-from-bracket me-2"></i>Đăng xuất</a></li>
                            </ul>
                        </li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>