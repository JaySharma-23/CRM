/*
 * package com.company.crm.controller.filter;
 * 
 * import java.io.IOException; import javax.servlet.*; import
 * javax.servlet.annotation.WebFilter; import javax.servlet.http.*;
 * 
 * @WebFilter("/jsp/admin/*") public class AdminAuthFilter implements Filter {
 * 
 * @Override public void doFilter(ServletRequest request, ServletResponse
 * response, FilterChain chain) throws IOException, ServletException {
 * 
 * HttpServletRequest req = (HttpServletRequest) request; HttpServletResponse
 * resp = (HttpServletResponse) response;
 * 
 * HttpSession session = req.getSession(false);
 * 
 * if (session == null || session.getAttribute("adminUser") == null) {
 * resp.sendRedirect(req.getContextPath() + "/jsp/auth/login.jsp"); return; }
 * 
 * chain.doFilter(request, response); } }
 */

package com.company.crm.controller.filter;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;

public class AdminAuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response,
                         FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;

        HttpSession session = req.getSession(false);

        boolean loggedIn = (session != null && session.getAttribute("adminUser") != null);

        if (!loggedIn) {
            // ✅ Redirect to landing page, NOT old login.jsp
            resp.sendRedirect(req.getContextPath() + "/index.jsp");
            return;
        }

        chain.doFilter(request, response);
    }
}
