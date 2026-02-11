package com.company.crm.controller.sms;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.company.crm.dao.sms.SmsLogDao;
import com.company.crm.entity.Sms_Logs;

/**
 * Servlet implementation class SmslogServlet
 */
@WebServlet("/sms-logs")
public class SmslogServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public SmslogServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		// TODO Auto-generated method stub
		res.getWriter().append("Served at: ").append(req.getContextPath());
		  // 🔐 AUTH CHECK (Admin OR Counsellor)
        HttpSession session = req.getSession(false);
        if (session == null ||
           (session.getAttribute("adminUser") == null &&
            session.getAttribute("counsellorUser") == null)) {

            res.sendRedirect(req.getContextPath() + "/jsp/auth/admin-login.jsp");
            return;
        }

        SmsLogDao dao = new SmsLogDao();
        List<Sms_Logs> logs = dao.findAll();

        req.setAttribute("logs", logs);

        // forward to JSP
        req.getRequestDispatcher("/jsp/admin/sms-logs.jsp")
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
