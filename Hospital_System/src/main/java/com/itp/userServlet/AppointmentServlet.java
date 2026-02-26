package com.itp.userServlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.itp.dao.AppointmentDao;
import com.itp.db.DBConnection;
import com.itp.entity.Appointment;

@WebServlet("/addAppointment")
public class AppointmentServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int userId=Integer.parseInt(req.getParameter("userid"));
		int doctor=Integer.parseInt(req.getParameter("doctor"));
		String  fullname=req.getParameter("fullname");
		String  gender=req.getParameter("gender");
		String  age=req.getParameter("age");
		String  appoint_date=req.getParameter("appoint_date");
		String  email=req.getParameter("email");
		String  phno=req.getParameter("phno");
		String  diseases=req.getParameter("diseases");
		String  address=req.getParameter("address");
		String  status=req.getParameter("status");
		
		Appointment ap=new Appointment(userId,doctor,fullname,gender,age,appoint_date,email,phno,diseases,address,"pending");
		AppointmentDao dao=new AppointmentDao(DBConnection.getCon());
		HttpSession session=req.getSession();
		
		if(dao.addAppointment(ap))
		{
			session.setAttribute("secMsg", "Appointment Sucessfully");
			resp.sendRedirect("user_appointment.jsp");
		}else {
			session.setAttribute("errorMsg", "something wrong on server");
			resp.sendRedirect("user_appointment.jsp");
		}
	}

}
