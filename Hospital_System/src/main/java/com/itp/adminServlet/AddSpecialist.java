package com.itp.adminServlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.itp.dao.SpecialistDao;
import com.itp.db.DBConnection;
import com.itp.entity.User;


@WebServlet("/addSpecialist")
public class AddSpecialist extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String name=req.getParameter("name");
		
		SpecialistDao dao=new SpecialistDao(DBConnection.getCon());
		boolean f=dao.addSpecialist(name);
		
		HttpSession session = req.getSession();
		
		 if (f) {

	            session.setAttribute("secMsg", "Specialist Added");
	            resp.sendRedirect("admin/index.jsp");

	        } else {

	            session.setAttribute("errorMsg", "Something  wrong on server");
	            resp.sendRedirect("admin/index.jsp");
	        }
	}

}
