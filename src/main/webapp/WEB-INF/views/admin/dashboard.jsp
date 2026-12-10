<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>관리자 대시보드 - (주)모터메이트</title>
    <link rel="stylesheet" as="style" crossorigin href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/static/pretendard.min.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
    <header class="gnb">
        <div class="container gnb-inner">
            <a href="${pageContext.request.contextPath}/admin/dashboard" class="logo"><span>⚙️</span><span>MOTORMATE ADMIN</span></a>
            <div style="display:flex; gap:12px;">
                <a href="${pageContext.request.contextPath}/main" target="_blank" class="btn btn-outline">사이트 바로가기</a>
                <a href="${pageContext.request.contextPath}/admin/logout" class="btn btn-primary">로그아웃</a>
            </div>
        </div>
    </header>
    <section class="section">
        <div class="container" style="display:flex; flex-direction:column; gap:32px;">
            <div class="glass-panel">
                <h2 style="margin-bottom:16px;">📩 고객 구매 및 A/S 문의 접수 현황</h2>
                <table class="spec-table">
                    <thead>
                        <tr><th>구분</th><th>회사/담당자</th><th>연락처</th><th>관심모델</th><th>문의내용</th><th>접수일</th><th>상태</th></tr>
                    </thead>
                    <tbody>
                        <c:forEach var="inq" items="${inquiryList}">
                            <tr>
                                <td><span class="badge-notice">${inq.inquiryType}</span></td>
                                <td><strong>${inq.companyName}</strong><br>${inq.contactName}</td>
                                <td>${inq.phone}<br>${inq.email}</td>
                                <td>${inq.productModel}</td>
                                <td style="white-space:pre-line; font-size:0.88rem;">${inq.message}</td>
                                <td>${inq.createdAt}</td>
                                <td>
                                    <form action="${pageContext.request.contextPath}/admin/inquiry/status" method="post">
                                        <input type="hidden" name="inquiryId" value="${inq.inquiryId}">
                                        <input type="hidden" name="status" value="${inq.status eq 'WAIT' ? 'DONE' : 'WAIT'}">
                                        <button type="submit" class="btn ${inq.status eq 'WAIT' ? 'btn-primary' : 'btn-outline'}" style="padding:5px 10px; font-size:0.8rem;">
                                            ${inq.status eq 'WAIT' ? '답변완료 처리' : '✔ 처리완료'}
                                        </button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty inquiryList}">
                            <tr><td colspan="7" style="text-align:center; padding:24px; color:var(--text-muted);">접수된 문의가 없습니다.</td></tr>
                        </c:if>
                    </tbody>
                </table>
            </div>

            <div class="inquiry-layout">
                <div class="glass-panel">
                    <h3 style="margin-bottom:16px;">📝 게시판 / 자료실 새 글 등록</h3>
                    <form action="${pageContext.request.contextPath}/admin/board/write" method="post" enctype="multipart/form-data">
                        <div class="form-row">
                            <div class="form-group">
                                <label class="form-label">분류</label>
                                <select name="category" class="form-control">
                                    <option value="NOTICE">공지사항</option>
                                    <option value="QNA">Q&A</option>
                                    <option value="TECH_DOC">기술자료실</option>
                                    <option value="FORM">각종 서식</option>
                                    <option value="CATALOG">제품 카다로그</option>
                                </select>
                            </div>
                            <div class="form-group">
                                <label class="form-label">상단 고정</label>
                                <select name="isNotice" class="form-control"><option value="N">일반글</option><option value="Y">상단 공지</option></select>
                            </div>
                        </div>
                        <div class="form-group"><label class="form-label">제목</label><input type="text" name="title" class="form-control" required></div>
                        <div class="form-group"><label class="form-label">내용</label><textarea name="content" rows="4" class="form-control" required></textarea></div>
                        <div class="form-group"><label class="form-label">첨부파일</label><input type="file" name="attachFile" class="form-control"></div>
                        <button type="submit" class="btn btn-primary btn-block">게시글 등록하기</button>
                    </form>
                </div>

                <div class="glass-panel">
                    <h3 style="margin-bottom:16px;">🖼️ 현장 적용사례 / 인증서 등록</h3>
                    <form action="${pageContext.request.contextPath}/admin/portfolio/write" method="post" enctype="multipart/form-data">
                        <div class="form-group">
                            <label class="form-label">구분</label>
                            <select name="itemType" class="form-control"><option value="CASE">현장 적용사례</option><option value="CERT">인증서 및 특허</option></select>
                        </div>
                        <div class="form-group"><label class="form-label">제목 / 현장명</label><input type="text" name="title" class="form-control" required></div>
                        <div class="form-group"><label class="form-label">요약 설명</label><input type="text" name="summary" class="form-control"></div>
                        <div class="form-group"><label class="form-label">대표 이미지</label><input type="file" name="thumbFile" accept="image/*" class="form-control" required></div>
                        <button type="submit" class="btn btn-primary btn-block">갤러리 / 인증서 등록</button>
                    </form>
                </div>
            </div>
        </div>
    </section>
</body>
</html>