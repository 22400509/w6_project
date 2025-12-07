<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
  <title>${u.title}</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Jua&display=swap" rel="stylesheet">
  <style>
    body { background-color: #f8f9fa; }
    .post-container {
      background: white;
      padding: 50px;
      border-radius: 15px;
      box-shadow: 0 4px 20px rgba(0,0,0,0.05);
      margin-top: 30px;
      margin-bottom: 30px;
    }
    .title-font, .top { font-family: "Jua", sans-serif; }
    .content-area {
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
      font-size: 1.1rem;
      line-height: 1.8;
      color: #333;
      white-space: pre-wrap;
      min-height: 200px;
    }
    .category-badge {
      background-color: #e9ecef;
      color: #495057;
      padding: 5px 12px;
      border-radius: 20px;
      font-size: 0.9rem;
      font-weight: bold;
      font-family: sans-serif;
    }
    .footer-wrapper { font-family: sans-serif; }
  </style>
</head>
<body class="d-flex flex-column min-vh-100">

<div class="top"><jsp:include page="../common/top.jsp" /></div>

<div class="flex-grow-1 container" style="max-width: 800px;">

  <div class="post-container">

    <div class="border-bottom pb-2 mb-0" style="margin-bottom: 0px !important;">
      <div class="d-flex justify-content-between align-items-center mb-3">
        <span class="category-badge">${u.category}</span>
        <span class="text-muted small">
                    <c:choose>
                      <c:when test="${u.is_public eq 'on' || u.is_public eq '공개'}">공개</c:when>
                      <c:otherwise>비공개</c:otherwise>
                    </c:choose>
                </span>
      </div>

      <h1 class="fw-bold mb-3 title-font" style="font-size: 2.5rem;">${u.title}</h1>

      <div class="d-flex align-items-center text-muted">
        <span class="fw-bold text-dark me-3">${u.writer}</span>
        <span class="text-muted small">
                    <fmt:formatDate value="${u.regdate}" pattern="yyyy-MM-dd"/>
                    | 조회수: ${u.view}
                </span>
      </div>
    </div>

    <div class="content-area">
      <c:if test="${not empty u.image}">
        <div class="text-center mb-3" style="margin-top: -100px">
          <img src="${pageContext.request.contextPath}/resources/upload/${u.image}"
               class="img-fluid rounded shadow-sm"
               style="max-width: 100%; max-height: 600px;"
               alt="첨부이미지">
        </div>
      </c:if>

      <div style="margin-top: -100px">${u.content}</div>
    </div>

    <div class="d-flex justify-content-end gap-2 mt-4 pt-3 border-top title-font">
      <a href="../list" class="btn btn-outline-secondary px-4">목록으로</a>
      <a href="../editform/${u.id}" class="btn btn-primary px-4">수정하기</a>
      <a href="../deleteok/${u.id}" class="btn btn-danger px-4"
         onclick="return confirm('정말 삭제 하시겠습니까?')">삭제하기</a>
    </div>

  </div>

</div>

<div class="footer-wrapper"><jsp:include page="../common/bottom.jsp" /></div>

</body>
</html>