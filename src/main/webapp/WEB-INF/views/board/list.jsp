<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<html>
<head>
    <title>게시판 목록</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Jua&display=swap" rel="stylesheet">
    <style>
        body { background-color: #f4f4f4; }
        h1 { text-align: center; margin-bottom: 50px; }
        tbody { font-family: sans-serif; }
        .footer-wrapper { font-family: sans-serif; }
        .top,.top-font, .input-group, .jj { font-family: "Jua", sans-serif; }
        .gray { color: #5d5d5d; font-size: 0.9rem; }
    </style>
</head>
<body class="d-flex flex-column min-vh-100">

<div class="top"><jsp:include page="../common/top.jsp" /></div>

<div class="flex-grow-1">
    <h1 class="fw-bold top-font">메인 게시판</h1>

    <div class="container bg-white p-4 rounded shadow-sm mb-5 pb-5"
         style="max-width: 800px; height: auto; min-height: 600px; overflow: visible;">

        <form action="list" method="get" class="d-flex justify-content-center mb-4">
            <div class="input-group" style="max-width: 500px;">
                <select name="key" class="form-select" style="max-width: 100px;">
                    <option value="title">제목</option>
                    <option value="writer">작성자</option>
                    <option value="content">내용</option>
                </select>
                <select name="viewOrUpdate" class="form-select" style="max-width: 120px;">
                    <option value="date">최신순</option>
                    <option value="viewH">조회수↑</option>
                    <option value="viewL">조회수↓</option>
                </select>
                <input type="text" name="word" class="form-control" placeholder="검색어 입력">
                <button class="btn btn-primary" type="submit">검색</button>
                <a href="list" class="btn btn-secondary">초기화</a>
            </div>
        </form>

        <div class="d-flex justify-content-end mb-3">
            <a href="add" class="btn btn-primary fw-bold">새 글 쓰기</a>
        </div>

        <table class="table table-hover align-middle">
            <tbody>
            <c:forEach items="${list}" var="u" varStatus="status">
                <tr>
                    <td class="text-center" style="width: 50px;">
                            ${fn:length(list) - status.index}
                    </td>

                    <td class="text-center" style="width: 80px;">
                        <span class="badge bg-secondary text-light">${u.category}</span>
                    </td>

                    <td>
                        <a href="view/${u.id}" class="text-decoration-none text-dark fw-bold d-block">
                                ${u.title}
                        </a>
                        <div class="gray mt-1">
                            작성자: ${u.writer} &nbsp;|&nbsp; ${u.regdate} &nbsp;|&nbsp; 조회수: ${u.view}
                        </div>
                    </td>

                    <td class="text-center" style="width: 80px;">
                        <c:if test="${not empty u.image}">
                            <img src="${pageContext.request.contextPath}/resources/upload/${u.image}"
                                 class="img-fluid rounded" style="max-height: 50px; width: auto;" alt="img">
                        </c:if>
                    </td>

                    <td class="text-center" style="width: 70px;">
                        <a href="view/${u.id}" class="btn btn-secondary btn-sm jj">보기</a>
                    </td>
                </tr>
            </c:forEach>

            <c:if test="${empty list}">
                <tr><td colspan="5" class="text-center py-4">등록된 게시글이 없습니다.</td></tr>
            </c:if>
            </tbody>
        </table>
    </div>
</div>

<div class="footer-wrapper"><jsp:include page="../common/bottom.jsp" /></div>

</body>
</html>