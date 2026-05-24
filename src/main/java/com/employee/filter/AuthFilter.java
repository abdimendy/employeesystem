package com.employee.filter;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * Protects all application pages except login and static assets.
 */
@WebFilter("/*")
public class AuthFilter implements Filter {

    @Override
    public void init(javax.servlet.FilterConfig filterConfig) {
        // no initialization required
    }

    @Override
    public void destroy() {
        // no cleanup required
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        if (isPublicRequest(req)) {
            chain.doFilter(request, response);
            return;
        }

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("adminUser") == null) {
            res.sendRedirect(req.getContextPath() + "/index.jsp");
            return;
        }
        chain.doFilter(request, response);
    }

    private boolean isPublicRequest(HttpServletRequest req) {
        String path = req.getServletPath();
        if (path == null || path.isEmpty() || "/".equals(path)) {
            return true;
        }
        if ("/index.jsp".equals(path) || "/index.html".equals(path) || "/LoginServlet".equals(path) || "/error.jsp".equals(path)) {
            return true;
        }
        if (path.startsWith("/css/") || path.startsWith("/js/")) {
            return true;
        }
        String lower = path.toLowerCase();
        return lower.endsWith(".css") || lower.endsWith(".js") || lower.endsWith(".ico")
                || lower.endsWith(".png") || lower.endsWith(".jpg") || lower.endsWith(".svg")
                || lower.endsWith(".woff") || lower.endsWith(".woff2");
    }
}
