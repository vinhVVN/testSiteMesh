<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<div class="container-fluid px-4 mt-4">
    <h3 class="fw-bold mb-4">Tổng quan hệ thống</h3>
    
    <div class="row g-4">
        <div class="col-xl-3 col-md-6">
            <div class="card bg-primary text-white mb-4 shadow border-0 h-100 rounded-3">
                <div class="card-body d-flex align-items-center justify-content-between">
                    <div>
                        <h6 class="text-uppercase opacity-75 small fw-bold">Tổng Sách</h6>
                        <h2 class="fw-bold mb-0">${countVideos}</h2> </div>
                    <i class="fa-solid fa-book fa-3x opacity-50"></i>
                </div>
                <div class="card-footer d-flex align-items-center justify-content-between border-0 bg-primary-subtle">
                    <a class="small text-white stretched-link text-decoration-none" href="#">Xem chi tiết</a>
                    <div class="small text-white"><i class="fas fa-angle-right"></i></div>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-md-6">
            <div class="card bg-success text-white mb-4 shadow border-0 h-100 rounded-3">
                 <div class="card-body d-flex align-items-center justify-content-between">
                    <div>
                        <h6 class="text-uppercase opacity-75 small fw-bold">Doanh thu</h6>
                        <h2 class="fw-bold mb-0">15.2M</h2>
                    </div>
                    <i class="fa-solid fa-sack-dollar fa-3x opacity-50"></i>
                </div>
            </div>
        </div>
        </div>
</div>