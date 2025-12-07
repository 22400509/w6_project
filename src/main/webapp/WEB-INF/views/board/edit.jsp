<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
    <title>게시물 수정</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Jua&display=swap" rel="stylesheet">
    <style>
        body { background-color: #f4f4f4; }
        h1 { text-align: center; margin-bottom: 50px; }
        .footer-wrapper { font-family: sans-serif; }
        .top, .title-font, .form-font {
            font-family: "Jua", sans-serif; font-weight: 400; font-style: normal;
        }
    </style>
</head>
<body class="d-flex flex-column min-vh-100">

<div class="top"><jsp:include page="../common/top.jsp" /></div>

<div class="flex-grow-1">
    <h1 class="fw-bold title-font mt-5">게시물 수정</h1>

    <div class="container bg-white p-4 rounded shadow-sm mb-5" style="max-width: 700px;">

        <form action="../editok" method="post" class="form-font" enctype="multipart/form-data">

            <input type="hidden" name="id" value="${u.id}">
            <input type="hidden" name="image" value="${u.image}">

            <div class="row mb-3">
                <label for="title" class="col-sm-2 col-form-label fw-bold">제목:</label>
                <div class="col-sm-10">
                    <input type="text" class="form-control" id="title" name="title" value="${u.title}" required />
                </div>
            </div>

            <div class="row mb-3">
                <label for="writer" class="col-sm-2 col-form-label fw-bold">작성자:</label>
                <div class="col-sm-10">
                    <input type="text" class="form-control" id="writer" name="writer" value="${u.writer}" required />
                </div>
            </div>

            <div class="row mb-3">
                <label for="category" class="col-sm-2 col-form-label fw-bold">카테고리:</label>
                <div class="col-sm-10">
                    <select class="form-select" id="category" name="category">
                        <option value="공지사항" ${u.category == '공지사항' ? 'selected' : ''}>공지사항</option>
                        <option value="자유게시판" ${u.category == '자유게시판' ? 'selected' : ''}>자유게시판</option>
                        <option value="질문답변" ${u.category == '질문답변' ? 'selected' : ''}>질문답변</option>
                    </select>
                </div>
            </div>

            <div class="row mb-3">
                <label for="content" class="col-sm-2 col-form-label fw-bold">내용:</label>
                <div class="col-sm-10">
                    <textarea class="form-control" id="content" name="content" style="height: 150px;" required>${u.content}</textarea>
                </div>
            </div>

            <div class="row mb-3">
                <label class="col-sm-2 col-form-label fw-bold">공개글:</label>
                <div class="col-sm-10 d-flex align-items-center">
                    <div class="form-check">
                        <input class="form-check-input" type="checkbox" id="isPublic" name="is_public" value="공개"
                        ${u.is_public == '공개' || u.is_public == 'on' ? 'checked' : ''} />
                        <label class="form-check-label" for="isPublic">
                            이 글을 공개로 설정합니다.
                        </label>
                    </div>
                </div>
            </div>

            <div class="row mb-3">
                <label for="image" class="col-sm-2 col-form-label fw-bold">이미지:</label>
                <div class="col-sm-10">
                    <p class="text-muted small mb-1">
                        <span class="text-danger">*</span> 이미지를 변경하려면 파일을 선택하세요. (선택 안 하면 기존 이미지 유지)
                    </p>
                    <input type="file" class="form-control mb-2" id="image" name="photo">

                    <c:if test="${not empty u.image}">
                        <div class="mb-3 text-center border p-2 rounded bg-light">
                            <p class="small text-muted mb-1">▼ 현재 등록된 이미지</p>
                            <img src="${pageContext.request.contextPath}/resources/upload/${u.image}"
                                 class="img-fluid rounded" style="max-height: 200px;" alt="첨부이미지">
                        </div>
                    </c:if>
                </div>
            </div>

            <hr class="my-4">

            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                <a href="../view/${u.id}" class="btn btn-secondary btn-lg me-md-2">취소</a>
                <input type="submit" class="btn btn-primary btn-lg" onclick="return confirm('정말 수정 하시겠습니까?')" value="수정하기" />
            </div>

        </form>

    </div>
</div>

<div class="footer-wrapper"><jsp:include page="../common/bottom.jsp" /></div>

</body>
</html>