<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>고객상담 - (주)모터메이트</title>
    <link rel="stylesheet" as="style" crossorigin href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/static/pretendard.min.css" />
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
    <jsp:include page="/WEB-INF/views/common/header.jsp"><jsp:param name="active" value="inquiry"/></jsp:include>
    <section class="sub-hero">
        <div class="container">
            <span class="pill-badge">CUSTOMER SUPPORT</span>
            <h1>${inquiryType eq 'AS' ? '기술지원 및 A/S 접수' : '제품 구매 및 견적 상담'}</h1>
            <div style="display:flex; gap:10px; margin-top:18px;">
                <a href="${pageContext.request.contextPath}/inquiry?type=BUY" class="btn ${inquiryType eq 'BUY' ? 'btn-primary' : 'btn-outline'}">구매 · 견적 상담</a>
                <a href="${pageContext.request.contextPath}/inquiry?type=AS" class="btn ${inquiryType eq 'AS' ? 'btn-primary' : 'btn-outline'}">A/S · 기술지원 접수</a>
            </div>
        </div>
    </section>
    <section class="section">
        <div class="container inquiry-layout">
            <div class="glass-panel">
                <c:if test="${param.result eq 'ok'}">
                    <div class="alert alert-success">${inquiryType eq 'AS' ? 'A/S 접수가 완료되었습니다. 엔지니어 확인 후 신속히 연락드리겠습니다.' : '구매·견적 상담이 접수되었습니다. 담당자 검토 후 연락드리겠습니다.'}</div>
                </c:if>
                <form action="${pageContext.request.contextPath}/inquiry" method="post">
                    <input type="hidden" name="inquiryType" value="${inquiryType}">
                    <div class="form-row">
                        <div class="form-group">
                            <label class="form-label">회사명 / 현장명 <span class="req">*</span></label>
                            <input type="text" name="companyName" class="form-control" required>
                        </div>
                        <div class="form-group">
                            <label class="form-label">담당자 성함 <span class="req">*</span></label>
                            <input type="text" name="contactName" class="form-control" required>
                        </div>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label class="form-label">연락처 <span class="req">*</span></label>
                            <input type="text" name="phone" class="form-control" placeholder="010-0000-0000" required>
                        </div>
                        <div class="form-group">
                            <label class="form-label">대상 제품 모델</label>
                            <select name="productModel" class="form-control">
                                <option value="표준형 MOTORMATE">표준형 MOTORMATE</option>
                                <option value="바이패스형 MOTORMATE">바이패스형 MOTORMATE</option>
                                <option value="정역형 MOTORMATE">정역형 MOTORMATE</option>
                                <option value="기타/미정">기타 / 확인요청</option>
                            </select>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="form-label">이메일</label>
                        <input type="email" name="email" class="form-control" placeholder="example@company.co.kr">
                    </div>
                    <div class="form-group">
                        <label class="form-label">${inquiryType eq 'AS' ? '설치 현장, 증상 및 에러코드' : '전동기 용량(kW), 수량 및 문의사항'} <span class="req">*</span></label>
                        <textarea name="message" rows="5" class="form-control" required></textarea>
                    </div>
                    <button type="submit" class="btn btn-primary btn-lg btn-block">${inquiryType eq 'AS' ? 'A/S 접수하기' : '견적 · 구매상담 신청'}</button>
                </form>
            </div>
            <div class="glass-panel">
                <span class="section-eyebrow">DIRECT CONTACT</span>
                <h2 style="margin:8px 0 18px;">고객지원 및 기술영업 안내</h2>
                <p style="color:#CBD5E1; margin-bottom:10px;"><strong>대표전화:</strong> ${site.company_tel}</p>
                <p style="color:#CBD5E1; margin-bottom:10px;"><strong>팩스번호:</strong> ${site.company_fax}</p>
                <p style="color:#CBD5E1; margin-bottom:18px;"><strong>본사 주소:</strong> ${site.company_address}</p>
                <div style="padding:16px; background:rgba(7,14,26,0.6); border-radius:10px; font-size:0.9rem; color:var(--text-muted);">
                    평일 09:00 ~ 18:00 운영<br>터널 환기반 및 플랜트 긴급 A/S는 유선 연락 시 우선 지원됩니다.
                </div>
            </div>
        </div>
    </section>
    <jsp:include page="/WEB-INF/views/common/footer.jsp" />
</body>
</html>