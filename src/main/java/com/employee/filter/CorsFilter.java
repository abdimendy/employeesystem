package com.employee.filter;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Arrays;
import java.util.List;

/**
 * Allows browser requests from Vercel (or other frontends) when not using Vercel rewrites.
 * Set env FRONTEND_URL=https://your-app.vercel.app (comma-separated for multiple).
 */
@WebFilter("/*")
public class CorsFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        String origin = req.getHeader("Origin");
        if (origin != null && isAllowed(origin)) {
            res.setHeader("Access-Control-Allow-Origin", origin);
            res.setHeader("Access-Control-Allow-Credentials", "true");
            res.setHeader("Access-Control-Allow-Methods", "GET, POST, OPTIONS");
            res.setHeader("Access-Control-Allow-Headers", "Content-Type, Authorization");
            res.setHeader("Vary", "Origin");
        }

        if ("OPTIONS".equalsIgnoreCase(req.getMethod())) {
            res.setStatus(HttpServletResponse.SC_OK);
            return;
        }

        chain.doFilter(request, response);
    }

    private boolean isAllowed(String origin) {
        String env = System.getenv("FRONTEND_URL");
        if (env == null || env.trim().isEmpty()) {
            return origin.contains(".vercel.app");
        }
        List<String> allowed = Arrays.asList(env.split(","));
        for (String a : allowed) {
            String t = a.trim();
            if (!t.isEmpty() && origin.equalsIgnoreCase(t)) {
                return true;
            }
        }
        return false;
    }
}
