package com.company.crm.controller.sms;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.company.crm.dao.sms.SmsTemplateDAO;

/**
 * Servlet implementation class SmsPageServlet
 */
@WebServlet("/SmsPageServlet")
public class SmsPageServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public SmsPageServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		// TODO Auto-generated method stub
		res.getWriter().append("Served at: ").append(req.getContextPath());
			
		 // 🔐 ROLE CHECK (ADD THIS AT TOP)
		HttpSession session = req.getSession(false);

		if (session == null ||
		   (session.getAttribute("adminUser") == null &&
		    session.getAttribute("counsellorUser") == null)) {

		    res.sendRedirect(
		        req.getContextPath() + "/jsp/auth/admin-login.jsp"
		    );
		    return;
		}
		
		SmsTemplateDAO dao = new SmsTemplateDAO();
        req.setAttribute("templates", dao.findActiveTemplates());

        req.getRequestDispatcher("/jsp/admin/sms.jsp")
           .forward(req, res);
		
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
