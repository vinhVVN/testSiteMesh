<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<title>Hồ sơ cá nhân</title>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-10">
            <div class="card shadow border-0 overflow-hidden">
                <div class="card-header bg-gradient bg-primary text-white p-4 text-center">
                    <div class="position-relative d-inline-block">
                        <img src="${not empty user.images ? '/upload/user/' + user.images : 'https://via.placeholder.com/150'}" 
                             class="rounded-circle border border-4 border-white shadow" 
                             style="width: 120px; height: 120px; object-fit: cover;" 
                             id="avatarPreview">
                        <label for="avatarUpload" class="position-absolute bottom-0 end-0 bg-light text-primary rounded-circle p-2 shadow cursor-pointer" style="width:35px;height:35px; display:flex;align-items:center;justify-content:center; cursor:pointer;">
                            <i class="fa-solid fa-camera"></i>
                        </label>
                    </div>
                    <h4 class="mt-3 fw-bold">${user.fullname}</h4>
                    <p class="mb-0 opacity-75">@${user.username}</p>
                </div>

                <div class="card-body p-5">
                    <c:if test="${not empty message}"><div class="alert alert-success">${message}</div></c:if>
                    
                    <form action="" method="post" enctype="multipart/form-data">
                        <input type="file" id="avatarUpload" name="images" hidden onchange="document.getElementById('avatarPreview').src = window.URL.createObjectURL(this.files[0])">
                        
                        <div class="row g-4">
                            <div class="col-md-6">
                                <label class="form-label fw-bold text-muted small">HỌ VÀ TÊN</label>
                                <input type="text" class="form-control" name="fullname" value="${user.fullname}">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold text-muted small">EMAIL</label>
                                <input type="email" class="form-control" name="email" value="${user.email}" readonly style="background-color: #f8f9fa;">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold text-muted small">SỐ ĐIỆN THOẠI</label>
                                <input type="text" class="form-control" name="phone" value="${user.phone}">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold text-muted small">VAI TRÒ</label>
                                <input type="text" class="form-control" value="${user.admin ? 'Quản trị viên' : 'Thành viên'}" disabled>
                            </div>
                        </div>

                        <div class="text-end mt-5">
                            <button type="submit" class="btn btn-primary px-5 rounded-pill shadow-sm">Lưu thay đổi</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>