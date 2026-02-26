package com.itp.doctorServlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.itp.dao.AppointmentDao;
import com.itp.dao.DoctorDao;
import com.itp.db.DBConnection;
import com.itp.entity.Doctor;

@WebServlet("/doctorUpdateProfile")
public class EditProfile extends HttpServlet  {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		try {
			String fullName=req.getParameter("fullname");
			String dob=req.getParameter("dob");
			String qualification=req.getParameter("qualification");
			String specialist=req.getParameter("specialist");
			String email=req.getParameter("email");
			String mobno=req.getParameter("mobno");
	
			int id= Integer.parseInt(req.getParameter("id"));
			
			Doctor d=new Doctor(id,fullName,dob,qualification,specialist,email,mobno,"");
			
			DoctorDao dao=new DoctorDao(DBConnection.getCon());
			HttpSession session = req.getSession();
			
			if(dao.editDoctorProfile(d)) {
				Doctor updateDoctor=dao.getDoctorById(id);
				session.setAttribute("secMsgd", " Doctor Details Updated");
				session.setAttribute("doctorObj", updateDoctor);
				resp.sendRedirect("doctor/edit_profile.jsp");
			}else {
				session.setAttribute("errorMsgd", "Something wrong ");
				resp.sendRedirect("doctor/edit_profile.jsp");
			}
		
	}catch(Exception e)
	{
		e.printStackTrace();
	}
	}
}
