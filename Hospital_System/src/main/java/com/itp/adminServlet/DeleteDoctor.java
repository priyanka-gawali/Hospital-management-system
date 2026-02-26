package com.itp.adminServlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.itp.dao.DoctorDao;
import com.itp.db.DBConnection;

@WebServlet("/deleteDoctor")
public class DeleteDoctor extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		
		int id=Integer.parseInt(req.getParameter("id"));
		
		DoctorDao dao=new DoctorDao(DBConnection.getCon());
		HttpSession session = req.getSession();
		
		if(dao.deleteDoctor(id)) {
			
			session.setAttribute("secMsg", "Doctor Deleted");
			resp.sendRedirect("admin/doctor.jsp");
		}else {
			session.setAttribute("errorMsg", "Something wrong ");
			resp.sendRedirect("admin/doctor.jsp");
		}
	}
}

	

