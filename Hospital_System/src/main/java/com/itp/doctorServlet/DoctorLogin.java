package com.itp.doctorServlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.itp.dao.DoctorDao;
import com.itp.dao.UserDao;
import com.itp.db.DBConnection;
import com.itp.entity.Doctor;
import com.itp.entity.User;

@WebServlet("/doctorLogin")
public class DoctorLogin extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		 String email = req.getParameter("email");
	        String password = req.getParameter("password");

	        HttpSession session = req.getSession();
	        DoctorDao dao=new DoctorDao(DBConnection.getCon());
	       
	        Doctor doctor=dao.login(email, password);

	        if (doctor!=null) {

	            session.setAttribute("doctorObj", doctor);
	            resp.sendRedirect("doctor/index.jsp");

	        } else {

	            session.setAttribute("errorMsg", "Invalid Email & Password");
	            resp.sendRedirect("doctor_login.jsp");
	        }
	}

}
