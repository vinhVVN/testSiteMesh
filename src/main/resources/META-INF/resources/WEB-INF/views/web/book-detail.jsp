<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<div class="row">
    <div class="col-4"><img src="${book.cover_image}" class="img-fluid"></div>
    <div class="col-8">
        <h3>${book.title}</h3>
        <p>Tác giả: <c:forEach items="${book.authors}" var="a">${a.authorName} </c:forEach></p>
        <p>Mô tả: ${book.description}</p>
        
        <hr>
        <h5>Reviews (${book.ratings.size()})</h5>
        <c:forEach items="${book.ratings}" var="r">
            <div class="border-bottom p-2">
                <strong>${r.user.fullname}</strong> - Rating: ${r.rating}/5
                <p>${r.reviewText}</p>
            </div>
        </c:forEach>

        <c:if test="${not empty sessionScope.account}">
            <form action="<c:url value='/books/${book.bookid}/review'/>" method="post" class="mt-3">
                <select name="rating" class="form-select mb-2">
                    <option value="5">5 Sao</option>
                    <option value="4">4 Sao</option>
                    </select>
                <textarea name="reviewText" class="form-control mb-2" placeholder="Nhập đánh giá..."></textarea>
                <button class="btn btn-success">Gửi</button>
            </form>
        </c:if>
    </div>
</div>
</body>
</html>