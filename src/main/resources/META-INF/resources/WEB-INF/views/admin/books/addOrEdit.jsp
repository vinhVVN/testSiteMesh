<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<title>${book.isEdit ? 'Cập nhật' : 'Thêm mới'} Sách</title>

<div class="row justify-content-center">
    <div class="col-md-10">
        <div class="card shadow border-0">
            <div class="card-header bg-primary text-white py-3">
                <h5 class="mb-0"><i class="fa-solid fa-book"></i> ${book.isEdit ? 'Cập nhật Sách' : 'Thêm Sách Mới'}</h5>
            </div>
            <div class="card-body p-4">
                
                <form:form action="/admin/books/saveOrUpdate" method="post" modelAttribute="book" enctype="multipart/form-data">
                    <form:hidden path="isEdit" />
                    
                    <c:if test="${book.isEdit}">
                        <form:hidden path="bookId" />
                    </c:if>
                    
                    <div class="row">
                        <div class="col-md-8">
                            <div class="mb-3">
                                <label class="form-label fw-bold">Tiêu đề sách <span class="text-danger">*</span></label>
                                <form:input path="title" cssClass="form-control" placeholder="Nhập tên sách..." />
                                <form:errors path="title" cssClass="text-danger small" />
                            </div>

                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label fw-bold">Mã ISBN</label>
                                    <form:input path="isbn" type="number" cssClass="form-control" />
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="form-label fw-bold">Giá bán (VNĐ)</label>
                                    <form:input path="price" type="number" step="0.01" cssClass="form-control" />
                                </div>
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label fw-bold">Mô tả</label>
                                <form:textarea path="description" rows="4" cssClass="form-control" />
                            </div>
                        </div>

                        <div class="col-md-4">
                            <div class="mb-3">
                                <label class="form-label fw-bold">Tác giả (Giữ Ctrl để chọn nhiều)</label>
                                <form:select path="authorIds" cssClass="form-select" multiple="true" size="5">
                                    <form:options items="${authorsList}" itemValue="authorId" itemLabel="authorName" />
                                </form:select>
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label fw-bold">Ngày xuất bản</label>
                                <form:input path="publishDate" type="date" cssClass="form-control" />
                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-bold">Nhà xuất bản</label>
                                <form:input path="publisher" cssClass="form-control" />
                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-bold">Số lượng</label>
                                <form:input path="quantity" type="number" cssClass="form-control" />
                            </div>

                            <div class="mb-3">
                                <label class="form-label fw-bold">Ảnh bìa</label>
                                <input type="file" class="form-control" name="coverImageFile" onchange="previewImage(this, 'bookCoverPreview')">
                                
                                <div class="mt-2 text-center border rounded p-2 bg-light">
                                    <c:if test="${not empty book.coverImage}">
                                        <img src="<c:url value='/upload/books/${book.coverImage}'/>" id="bookCoverPreview" class="img-fluid" style="max-height: 150px;">
                                    </c:if>
                                    <c:if test="${empty book.coverImage}">
                                        <img src="https://via.placeholder.com/150" id="bookCoverPreview" class="img-fluid" style="max-height: 150px; display: none;">
                                    </c:if>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="text-end mt-3 pt-3 border-top">
                        <a href="<c:url value='/admin/books'/>" class="btn btn-secondary me-2">Quay lại</a>
                        <button type="submit" class="btn btn-primary px-4"><i class="fa-solid fa-save"></i> Lưu dữ liệu</button>
                    </div>
                </form:form>

            </div>
        </div>
    </div>
</div>

<script>
    function previewImage(input, previewId) {
        if (input.files && input.files[0]) {
            var reader = new FileReader();
            reader.onload = function(e) {
                var img = document.getElementById(previewId);
                img.src = e.target.result;
                img.style.display = 'inline-block';
            }
            reader.readAsDataURL(input.files[0]);
        }
    }
</script>