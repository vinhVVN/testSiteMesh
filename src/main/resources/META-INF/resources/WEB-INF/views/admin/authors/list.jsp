<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<title>Quản lý Tác giả</title>

<div class="container-fluid px-4 mt-4">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h3 class="fw-bold text-dark"><i class="fa-solid fa-feather-pointed text-primary"></i> Danh sách Tác giả</h3>
        <a href="<c:url value='/admin/authors/add'/>" class="btn btn-primary shadow-sm">
            <i class="fa-solid fa-plus me-1"></i> Thêm mới
        </a>
    </div>

    <div class="card shadow-sm border-0 mb-4">
        <div class="card-header bg-white py-3">
            <form action="<c:url value='/admin/authors'/>" method="get" class="d-flex justify-content-end">
                <div class="input-group" style="max-width: 300px;">
                    <input type="text" name="keyword" class="form-control" placeholder="Tìm tên tác giả..." value="${param.keyword}">
                    <button class="btn btn-outline-secondary" type="submit"><i class="fa-solid fa-search"></i></button>
                </div>
            </form>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead class="bg-light text-secondary">
                        <tr>
                            <th class="py-3 ps-4">ID</th>
                            <th class="py-3">Họ và Tên</th>
                            <th class="py-3">Ngày sinh</th>
                            <th class="py-3 text-center">Hành động</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${authorPage.content}" var="author">
                            <tr>
                                <td class="ps-4 fw-bold text-muted">#${author.authorId}</td>
                                <td class="fw-semibold">${author.authorName}</td>
                                <td><fmt:formatDate value="${author.dateOfBirth}" pattern="dd/MM/yyyy"/></td>
                                <td class="text-center">
                                    <a href="<c:url value='/admin/authors/edit/${author.authorId}'/>" class="btn btn-sm btn-outline-warning me-1"><i class="fa-solid fa-pen"></i></a>
                                    <a href="<c:url value='/admin/authors/delete/${author.authorId}'/>" onclick="return confirm('Xóa tác giả này?')" class="btn btn-sm btn-outline-danger"><i class="fa-solid fa-trash"></i></a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
        <div class="card-footer bg-white py-3">
            <nav>
                <ul class="pagination justify-content-center mb-0">
                    <c:if test="${authorPage.totalPages > 1}">
                        <li class="page-item ${authorPage.first ? 'disabled' : ''}">
                            <a class="page-link" href="?page=0&size=${authorPage.size}">Đầu</a>
                        </li>
                        <c:forEach begin="0" end="${authorPage.totalPages - 1}" var="i">
                            <li class="page-item ${i == authorPage.number ? 'active' : ''}">
                                <a class="page-link" href="?page=${i}&size=${authorPage.size}">${i + 1}</a>
                            </li>
                        </c:forEach>
                        <li class="page-item ${authorPage.last ? 'disabled' : ''}">
                            <a class="page-link" href="?page=${authorPage.totalPages - 1}&size=${authorPage.size}">Cuối</a>
                        </li>
                    </c:if>
                </ul>
            </nav>
        </div>
    </div>
</div>