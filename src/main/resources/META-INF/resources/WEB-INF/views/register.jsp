<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng ký tài khoản - BookWorm</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
    
    <style>
        body {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .register-container {
            background: #fff;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
            overflow: hidden;
            width: 100%;
            max-width: 900px;
            display: flex;
        }
        .register-image {
            background: url('https://images.unsplash.com/photo-1512820790803-83ca734da794?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80') no-repeat center center;
            background-size: cover;
            width: 45%;
            position: relative;
        }
        .register-image::after {
            content: '';
            position: absolute;
            top: 0; left: 0; right: 0; bottom: 0;
            background: rgba(0, 0, 0, 0.3);
        }
        .register-content {
            width: 55%;
            padding: 40px;
        }
        .register-image .text-overlay {
            position: absolute;
            bottom: 30px;
            left: 30px;
            right: 30px;
            color: white;
            z-index: 1;
        }
        .form-floating > .form-control:focus ~ label,
        .form-floating > .form-control:not(:placeholder-shown) ~ label {
            color: #0d6efd;
        }
        .form-control:focus {
            border-color: #0d6efd;
            box-shadow: 0 0 0 0.25rem rgba(13, 110, 253, 0.15);
        }
        .btn-register {
            background: linear-gradient(to right, #0061f2, #00c6f9);
            border: none;
            transition: all 0.3s;
        }
        .btn-register:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 97, 242, 0.4);
        }
        @media (max-width: 768px) {
            .register-container { flex-direction: column; max-width: 500px; margin: 20px; }
            .register-image { width: 100%; height: 200px; }
            .register-content { width: 100%; padding: 30px; }
            .register-image .text-overlay { display: none; }
        }
    </style>
</head>
<body>

    <div class="register-container">
        <div class="register-image d-none d-md-block">
            <div class="text-overlay">
                <h3 class="fw-bold">Gia nhập cộng đồng BookWorm</h3>
                <p class="mb-0 small">Khám phá hàng ngàn đầu sách hấp dẫn và chia sẻ niềm đam mê đọc sách.</p>
            </div>
        </div>

        <div class="register-content">
            <div class="text-center mb-4">
                <h2 class="fw-bold text-primary"><i class="fa-solid fa-user-plus"></i> Đăng Ký</h2>
                <p class="text-muted small">Điền thông tin để tạo tài khoản mới</p>
            </div>

            <c:if test="${not empty alert}">
                <div class="alert alert-danger alert-dismissible fade show py-2 small" role="alert">
                    <i class="fa-solid fa-circle-exclamation me-1"></i> ${alert}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <form:form action="/register" method="post" modelAttribute="user">
                
                <div class="row g-3">

                    <div class="col-md-6">
                        <div class="form-floating">
                            <form:input path="fullname" cssClass="form-control" id="fullname" placeholder="Họ và tên" />
                            <label for="fullname"><i class="fa-solid fa-id-card me-1 text-muted"></i> Họ và tên</label>
                            <form:errors path="fullname" cssClass="text-danger small mt-1" />
                        </div>
                    </div>

                    <div class="col-12">
                        <div class="form-floating">
                            <form:input path="email" type="email" cssClass="form-control" id="email" placeholder="name@example.com" />
                            <label for="email"><i class="fa-solid fa-envelope me-1 text-muted"></i> Email</label>
                            <form:errors path="email" cssClass="text-danger small mt-1" />
                        </div>
                    </div>

                    <div class="col-12">
                        <div class="form-floating">
                            <form:input path="phone" cssClass="form-control" id="phone" placeholder="Số điện thoại" />
                            <label for="phone"><i class="fa-solid fa-phone me-1 text-muted"></i> Số điện thoại</label>
                            <form:errors path="phone" cssClass="text-danger small mt-1" />
                        </div>
                    </div>

                    <div class="col-12">
                        <div class="form-floating">
                            <form:password path="password" cssClass="form-control" id="password" placeholder="Mật khẩu" />
                            <label for="password"><i class="fa-solid fa-lock me-1 text-muted"></i> Mật khẩu</label>
                            <form:errors path="password" cssClass="text-danger small mt-1" />
                        </div>
                    </div>
                </div>

                <div class="form-check mt-3 mb-4">
                    <input class="form-check-input" type="checkbox" value="" id="terms" required>
                    <label class="form-check-label small text-muted" for="terms">
                        Tôi đồng ý với <a href="#" class="text-decoration-none">Điều khoản dịch vụ</a> và <a href="#" class="text-decoration-none">Chính sách bảo mật</a>
                    </label>
                </div>

                <div class="d-grid">
                    <button type="submit" class="btn btn-primary btn-register text-white py-3 rounded-pill fw-bold shadow-sm">
                        <i class="fa-solid fa-paper-plane me-2"></i> ĐĂNG KÝ TÀI KHOẢN
                    </button>
                </div>

                <div class="text-center mt-4">
                    <p class="small text-muted mb-0">Đã có tài khoản? <a href="<c:url value='/login'/>" class="fw-bold text-primary text-decoration-none">Đăng nhập ngay</a></p>
                </div>

            </form:form>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>