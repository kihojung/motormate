package kr.co.motormate.controller;

import kr.co.motormate.dao.AdminDAO;
import kr.co.motormate.dao.ContentDAO;
import kr.co.motormate.dao.InquiryDAO;
import kr.co.motormate.dao.ProductDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

@WebServlet(urlPatterns = {
    "/admin", "/admin/login", "/admin/logout",
    "/admin/inquiries", "/admin/inquiry/status",
    "/admin/content", "/admin/content/save",
    "/admin/products", "/admin/product/save", "/admin/product/delete",
    "/admin/boards", "/admin/board/write", "/admin/board/delete",
    "/admin/portfolios", "/admin/portfolio/write", "/admin/portfolio/delete"
})
@MultipartConfig(fileSizeThreshold = 1024 * 1024, maxFileSize = 1024 * 1024 * 20, maxRequestSize = 1024 * 1024 * 25)
public class AdminController extends HttpServlet {
    private static final String ADMIN_ID = "admin";
    private static final String ADMIN_PW = "motormate2026!";

    private final AdminDAO adminDAO = new AdminDAO();
    private final InquiryDAO inquiryDAO = new InquiryDAO();
    private final ContentDAO contentDAO = new ContentDAO();
    private final ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getServletPath();
        if ("/admin".equals(path) || "/admin/login".equals(path)) {
            if (isLoggedIn(req)) {
                resp.sendRedirect(req.getContextPath() + "/admin/inquiries?type=BUY");
                return;
            }
            req.getRequestDispatcher("/WEB-INF/views/admin/login.jsp").forward(req, resp);
            return;
        }
        if ("/admin/logout".equals(path)) {
            req.getSession().invalidate();
            resp.sendRedirect(req.getContextPath() + "/admin");
            return;
        }
        if (!isLoggedIn(req)) {
            resp.sendRedirect(req.getContextPath() + "/admin");
            return;
        }

        switch (path) {
            case "/admin/content":
                String grp = req.getParameter("grp");
                if (grp == null || grp.isEmpty()) grp = "MAIN";
                req.setAttribute("activeMenu", "content");
                req.setAttribute("grp", grp);
                req.setAttribute("contentList", contentDAO.getContentListByGroup(grp));
                req.getRequestDispatcher("/WEB-INF/views/admin/content.jsp").forward(req, resp);
                break;

            case "/admin/products":
                req.setAttribute("activeMenu", "products");
                req.setAttribute("productList", productDAO.getAllProducts());
                String editTab = req.getParameter("edit");
                if (editTab != null && !editTab.isEmpty()) {
                    req.setAttribute("editProd", productDAO.getProductByTab(editTab));
                }
                req.setAttribute("ftpImages", scanProductImages());
                req.getRequestDispatcher("/WEB-INF/views/admin/products.jsp").forward(req, resp);
                break;

            case "/admin/boards":
                String cat = req.getParameter("cat");
                if (cat == null || cat.isEmpty()) cat = "NOTICE";
                req.setAttribute("activeMenu", "boards");
                req.setAttribute("cat", cat);
                req.setAttribute("boardList", inquiryDAO.getBoardList(cat));
                req.getRequestDispatcher("/WEB-INF/views/admin/boards.jsp").forward(req, resp);
                break;

            case "/admin/portfolios":
                String pType = req.getParameter("type");
                if (!"CERT".equals(pType)) pType = "CASE";
                req.setAttribute("activeMenu", "portfolios");
                req.setAttribute("pType", pType);
                req.setAttribute("portfolioList", inquiryDAO.getPortfolioList(pType));
                req.getRequestDispatcher("/WEB-INF/views/admin/portfolios.jsp").forward(req, resp);
                break;

            case "/admin/inquiries":
            default:
                String type = req.getParameter("type");
                if (!"AS".equals(type)) type = "BUY";
                req.setAttribute("activeMenu", "AS".equals(type) ? "inq_as" : "inq_buy");
                req.setAttribute("type", type);
                req.setAttribute("inquiryList", adminDAO.getInquiriesByType(type));
                req.getRequestDispatcher("/WEB-INF/views/admin/inquiries.jsp").forward(req, resp);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String path = req.getServletPath();

        if ("/admin/login".equals(path)) {
            if (ADMIN_ID.equals(req.getParameter("adminId")) && ADMIN_PW.equals(req.getParameter("adminPw"))) {
                HttpSession session = req.getSession();
                session.setAttribute("adminLoggedIn", true);
                session.setMaxInactiveInterval(3600);
                resp.sendRedirect(req.getContextPath() + "/admin/inquiries?type=BUY");
            } else {
                resp.sendRedirect(req.getContextPath() + "/admin?error=1");
            }
            return;
        }
        if (!isLoggedIn(req)) {
            resp.sendRedirect(req.getContextPath() + "/admin");
            return;
        }

        if ("/admin/inquiry/status".equals(path)) {
            String type = req.getParameter("type");
            adminDAO.updateInquiryStatus(Integer.parseInt(req.getParameter("inquiryId")), req.getParameter("status"));
            resp.sendRedirect(req.getContextPath() + "/admin/inquiries?type=" + type + "&msg=ok");
        } else if ("/admin/content/save".equals(path)) {
            String grp = req.getParameter("grp");
            Map<String, String> updates = new HashMap<>();
            Enumeration<String> names = req.getParameterNames();
            while (names.hasMoreElements()) {
                String paramName = names.nextElement();
                if (paramName.startsWith("c_")) {
                    updates.put(paramName.substring(2), req.getParameter(paramName));
                }
            }
            contentDAO.updateContents(updates);
            resp.sendRedirect(req.getContextPath() + "/admin/content?grp=" + grp + "&msg=saved");
        } else if ("/admin/product/save".equals(path)) {
            String tabCode = req.getParameter("tabCode").trim();
            int sortOrder = 1;
            try { sortOrder = Integer.parseInt(req.getParameter("sortOrder")); } catch (Exception ignored) {}
            productDAO.saveProduct(
                req.getParameter("prodId"),
                tabCode,
                req.getParameter("tabName"),
                req.getParameter("badgeText"),
                req.getParameter("title"),
                req.getParameter("summary"),
                req.getParameter("contentHtml"),
                req.getParameter("imagePath"),
                sortOrder
            );
            resp.sendRedirect(req.getContextPath() + "/admin/products?edit=" + tabCode + "&msg=saved");
        } else if ("/admin/product/delete".equals(path)) {
            productDAO.deleteProduct(Integer.parseInt(req.getParameter("prodId")));
            resp.sendRedirect(req.getContextPath() + "/admin/products?msg=deleted");
        } else if ("/admin/board/write".equals(path)) {
            String category = req.getParameter("category");
            String[] fileInfo = saveUploadedFile(req, "attachFile", "board");
            adminDAO.insertBoard(category, req.getParameter("title"), req.getParameter("content"), req.getParameter("isNotice"), fileInfo[0], fileInfo[1]);
            resp.sendRedirect(req.getContextPath() + "/admin/boards?cat=" + category + "&msg=saved");
        } else if ("/admin/board/delete".equals(path)) {
            adminDAO.deleteBoard(Integer.parseInt(req.getParameter("boardId")));
            resp.sendRedirect(req.getContextPath() + "/admin/boards?cat=" + req.getParameter("cat") + "&msg=deleted");
        } else if ("/admin/portfolio/write".equals(path)) {
            String itemType = req.getParameter("itemType");
            String[] fileInfo = saveUploadedFile(req, "thumbFile", "portfolio");
            if (fileInfo[0] != null) {
                adminDAO.insertPortfolio(itemType, req.getParameter("title"), req.getParameter("summary"), fileInfo[0]);
            }
            resp.sendRedirect(req.getContextPath() + "/admin/portfolios?type=" + itemType + "&msg=saved");
        } else if ("/admin/portfolio/delete".equals(path)) {
            adminDAO.deletePortfolio(Integer.parseInt(req.getParameter("itemId")));
            resp.sendRedirect(req.getContextPath() + "/admin/portfolios?type=" + req.getParameter("type") + "&msg=deleted");
        }
    }

    private List<String> scanProductImages() {
        List<String> list = new ArrayList<>();
        String[] subFolders = {"/assets/img/product", "/assets/img/legacy"};
        for (String folder : subFolders) {
            String realPath = getServletContext().getRealPath(folder);
            if (realPath != null) {
                File dir = new File(realPath);
                File[] files = dir.listFiles();
                if (files != null) {
                    for (File f : files) {
                        if (f.isFile()) list.add(folder + "/" + f.getName());
                    }
                }
            }
        }
        return list;
    }

    private boolean isLoggedIn(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        return session != null && Boolean.TRUE.equals(session.getAttribute("adminLoggedIn"));
    }

    private String[] saveUploadedFile(HttpServletRequest req, String partName, String subDir) throws IOException, ServletException {
        Part filePart = req.getPart(partName);
        if (filePart == null || filePart.getSize() == 0) return new String[]{null, null};
        String origName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
        int dotIdx = origName.lastIndexOf(".");
        String ext = dotIdx > -1 ? origName.substring(dotIdx) : "";
        String savedName = UUID.randomUUID().toString() + ext;
        String uploadDirPath = getServletContext().getRealPath("/uploads/" + subDir);
        File uploadDir = new File(uploadDirPath);
        if (!uploadDir.exists()) uploadDir.mkdirs();
        filePart.write(uploadDirPath + File.separator + savedName);
        return new String[]{"/uploads/" + subDir + "/" + savedName, origName};
    }
}