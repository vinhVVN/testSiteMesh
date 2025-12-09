<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<title>Trang chủ - BookWorm</title>

<div class="bg-dark text-white rounded-3 p-5 mb-5 shadow" style="background: url('https://source.unsplash.com/random/1200x400?library,books') no-repeat center center; background-size: cover; position: relative;">
    <div style="position: absolute; top: 0; left: 0; right: 0; bottom: 0; background: rgba(0,0,0,0.6); border-radius: inherit;"></div>
    <div class="position-relative z-1 text-center py-5">
        <h1 class="display-4 fw-bold">Khám phá thế giới tri thức</h1>
        <p class="lead mb-4">Hàng ngàn đầu sách đang chờ bạn khám phá. Giảm giá 20% cho thành viên mới.</p>
        <a href="<c:url value='/books'/>" class="btn btn-primary btn-lg px-5 rounded-pill shadow">Mua ngay</a>
    </div>
</div>

<div class="container mb-5">
    <h3 class="fw-bold mb-4 text-center text-primary"><i class="fa-solid fa-fire"></i> Sách Nổi Bật</h3>
    <div class="row row-cols-1 row-cols-md-4 g-4">
        <c:forEach items="${books}" var="book" end="7"> 
            <div class="col">
                <div class="card h-100 border-0 shadow-sm hover-shadow transition-card">
                    <div class="position-relative overflow-hidden">
                        <img src="<c:url value='/upload/books/${book.coverImage}'/>" class="card-img-top" alt="${book.title}" style="height: 300px; object-fit: cover;">
                        <span class="badge bg-danger position-absolute top-0 end-0 m-2 shadow">-15%</span>
                    </div>
                    <div class="card-body">
                        <h6 class="card-title fw-bold text-truncate" title="${book.title}">${book.title}</h6>
                        <p class="card-text text-muted small text-truncate">${book.publisher}</p>
                        <div class="d-flex justify-content-between align-items-center">
                            <span class="text-primary fw-bold">${book.price} đ</span>
                            <small class="text-warning"><i class="fa-solid fa-star"></i> 4.5</small>
                        </div>
                    </div>
                    <div class="card-footer bg-white border-top-0 pt-0">
                        <a href="<c:url value='/books/${book.bookId}'/>" class="btn btn-outline-primary w-100 rounded-pill mt-2">Xem chi tiết</a>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

<style>
    .hover-shadow:hover { transform: translateY(-5px); box-shadow: 0 .5rem 1rem rgba(0,0,0,.15)!important; }
    .transition-card { transition: all 0.3s ease; }
</style>