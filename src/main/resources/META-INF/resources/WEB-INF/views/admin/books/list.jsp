<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<title>Quản lý Sách</title>

<div class="container-fluid px-4 mt-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h3 class="fw-bold text-dark"><i class="fa-solid fa-book text-primary"></i> Kho Sách</h3>
        <a href="<c:url value='/admin/books/add'/>" class="btn btn-primary shadow-sm">
            <i class="fa-solid fa-plus me-1"></i> Thêm sách mới
        </a>
    </div>

    <div class="card shadow-sm border-0">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead class="bg-light text-secondary">
                        <tr>
                            <th class="ps-4">Sách</th>
                            <th>Giá & Số lượng</th>
                            <th>Xuất bản</th>
                            <th class="text-center">Trạng thái</th>
                            <th class="text-center">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${books}" var="book">
                            <tr>
                                <td class="ps-4">
                                    <div class="d-flex align-items-center">
                                        <div class="flex-shrink-0">
                                            <img src="<c:url value='/upload/books/${book.coverImage}'/>" class="rounded border" style="width: 60px; height: 80px; object-fit: cover;" onerror="this.src='https://via.placeholder.com/60x80'">
                                        </div>
                                        <div class="flex-grow-1 ms-3">
                                            <h6 class="mb-0 fw-bold text-dark">${book.title}</h6>
                                            <small class="text-muted">ISBN: ${book.isbn}</small>
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    <div class="fw-bold text-primary"><fmt:formatNumber value="${book.price}" type="currency" currencySymbol="₫"/></div>
                                    <small>Kho: <span class="badge bg-secondary">${book.quantity}</span></small>
                                </td>
                                <td>
                                    <small class="d-block">${book.publisher}</small>
                                    <small class="text-muted"><fmt:formatDate value="${book.publishDate}" pattern="dd/MM/yyyy"/></small>
                                </td>
                                <td class="text-center">
                                    <c:choose>
                                        <c:when test="${book.quantity > 0}"><span class="badge bg-success-subtle text-success border border-success">Còn hàng</span></c:when>
                                        <c:otherwise><span class="badge bg-danger-subtle text-danger border border-danger">Hết hàng</span></c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="text-center">
                                    <a href="<c:url value='/admin/books/edit/${book.bookId}'/>" class="btn btn-light text-primary btn-sm me-1"><i class="fa-solid fa-pen-to-square"></i></a>
                                    <a href="<c:url value='/admin/books/delete/${book.bookId}'/>" onclick="return confirm('Xóa sách này?')" class="btn btn-light text-danger btn-sm"><i class="fa-solid fa-trash-can"></i></a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>