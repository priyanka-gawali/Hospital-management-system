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
import com.itp.entity.Doctor;

@WebServlet("/updateDoctor")
public class UpdateDoctor extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		try {
			String fullName=req.getParameter("fullname");
			String dob=req.getParameter("dob");
			String qualification=req.getParameter("qualification");
			String specialist=req.getParameter("specialist");
			String email=req.getParameter("email");
			String mobno=req.getParameter("mobno");
			String password=req.getParameter("password");
			int id= Integer.parseInt(req.getParameter("id"));
			
			Doctor d=new Doctor(id,fullName,dob,qualification,specialist,email,mobno,password);
			
			DoctorDao dao=new DoctorDao(DBConnection.getCon());
			HttpSession session = req.getSession();
			
			if(dao.updateDoctor(d)) {
				
				session.setAttribute("secMsg", " Doctor Details Updated");
				resp.sendRedirect("admin/doctor.jsp");
			}else {
				session.setAttribute("errorMsg", "Something wrong ");
				resp.sendRedirect("admin/doctor.jsp");
			}
		
	}catch(Exception e)
	{
		e.printStackTrace();
	}
	}

	}


