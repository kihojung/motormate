package kr.co.motormate.controller;

import kr.co.motormate.dao.*;
import kr.co.motormate.model.InquiryDTO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.*;

@WebServlet(urlPatterns = {"/main", "/company", "/tech", "/product", "/cases", "/board", "/board/view", "/inquiry"})
public class FrontController extends HttpServlet {
    private final MainDAO x = new MainDAO();
    private final InquiryDAO y = new InquiryDAO();
    private final ContentDAO z = new ContentDAO();
    private final ProductDAO p = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("site", z.getAllContentMap());
        String path = req.getServletPath();
        String viewPath;
        switch (path) {
            case "/company": req.setAttribute("certList", y.getPortfolioList("CERT")); viewPath = "/WEB-INF/views/sub/company.jsp"; break;
            case "/tech": req.setAttribute("productList", p.getAllProducts()); viewPath = "/WEB-INF/views/sub/tech.jsp"; break;
            case "/product":
                List<Map<String, Object>> prods = p.getAllProducts();
                String tab = req.getParameter("tab");
                if (tab == null || tab.isEmpty()) tab = "overview";
                Map<String, Object> cur = p.getProductByTab(tab);
                if (cur == null && !prods.isEmpty()) cur = prods.get(0);
                req.setAttribute("productList", prods);
                req.setAttribute("currentProd", cur);
                req.setAttribute("tab", tab);
                viewPath = "/WEB-INF/views/sub/product.jsp"; break;
            case "/cases": req.setAttribute("caseList", y.getPortfolioList("CASE")); viewPath = "/WEB-INF/views/sub/cases.jsp"; break;
            case "/board":
                String cat = req.getParameter("cat"); if (cat == null || cat.isEmpty()) cat = "NOTICE";
                req.setAttribute("cat", cat); req.setAttribute("boardTitle", getCategoryTitle(cat)); req.setAttribute("boardList", y.getBoardList(cat));
                viewPath = "/WEB-INF/views/sub/board.jsp"; break;
            case "/board/view": req.setAttribute("post", y.getBoardDetail(Integer.parseInt(req.getParameter("id")))); viewPath = "/WEB-INF/views/sub/board_view.jsp"; break;
            case "/inquiry":
                String type = req.getParameter("type"); if (!"AS".equals(type)) type = "BUY";
                req.setAttribute("inquiryType", type); req.setAttribute("productList", p.getAllProducts()); viewPath = "/WEB-INF/views/sub/inquiry.jsp"; break;
            default: req.setAttribute("noticeList", x.getRecentNotices()); req.setAttribute("productList", p.getAllProducts()); viewPath = "/WEB-INF/views/index.jsp"; break;
        }
        req.getRequestDispatcher(viewPath).forward(req, resp);
    }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        if ("/inquiry".equals(req.getServletPath())) {
            InquiryDTO dto = new InquiryDTO();
            String type = "AS".equals(req.getParameter("inquiryType")) ? "AS" : "BUY";
            dto.setInquiryType(type); dto.setCompanyName(req.getParameter("companyName"));
            dto.setContactName(req.getParameter("contactName")); dto.setPhone(req.getParameter("phone"));
            dto.setEmail(req.getParameter("email")); dto.setProductModel(req.getParameter("productModel"));
            dto.setMessage(req.getParameter("message"));
            boolean saved = y.insertInquiry(dto);
            resp.sendRedirect(req.getContextPath() + "/inquiry?type=" + type + "&result=" + (saved ? "ok" : "fail"));
        }
    }
    private String getCategoryTitle(String cat) {
        switch (cat) { case "QNA": return "Q&A"; case "TECH_DOC": return "\uAE30\uC220\uC790\uB8CC"; case "FORM": return "가종 서식"; case "CATALOG": return "제품카다로그"; default: return "공지사항"; }
    }
}
