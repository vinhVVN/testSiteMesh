<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<title>${author.isEdit ? 'Cập nhật' : 'Thêm'} Tác giả</title>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow-lg border-0 rounded-4">
                <div class="card-header bg-primary text-white py-3 rounded-top-4 text-center">
                    <h4 class="mb-0 fw-bold">${author.isEdit ? 'CHỈNH SỬA THÔNG TIN' : 'THÊM TÁC GIẢ MỚI'}</h4>
                </div>
                <div class="card-body p-4">
                    <form:form action="/admin/authors/saveOrUpdate" method="post" modelAttribute="author">
                        <form:hidden path="isEdit" />
                        <form:hidden path="authorId" />

                        <div class="form-floating mb-3">
                            <form:input path="authorName" cssClass="form-control" id="nameInput" placeholder="Nhập tên"/>
                            <label for="nameInput">Họ và tên tác giả</label>
                            <form:errors path="authorName" cssClass="text-danger small ms-1" />
                        </div>

                        <div class="form-floating mb-4">
                            <form:input path="dateOfBirth" type="date" cssClass="form-control" id="dobInput" placeholder="Ngày sinh"/>
                            <label for="dobInput">Ngày sinh</label>
                        </div>

                        <div class="d-grid gap-2">
                            <button type="submit" class="btn btn-primary btn-lg rounded-pill shadow-sm">
                                <i class="fa-solid fa-save me-2"></i> Lưu dữ liệu
                            </button>
                            <a href="<c:url value='/admin/authors'/>" class="btn btn-light text-secondary rounded-pill">Hủy bỏ</a>
                        </div>
                    </form:form>
                </div>
            </div>
        </div>
    </div>
</div>