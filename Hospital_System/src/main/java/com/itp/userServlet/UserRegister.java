package com.itp.userServlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.itp.dao.UserDao;
import com.itp.db.DBConnection;
import com.itp.entity.User;

@WebServlet("/user_register")
public class UserRegister extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		try {
			String fullName=req.getParameter("fullname");
			String email=req.getParameter("email");
			String password=req.getParameter("password");
			
			User u=new User(fullName,email,password);
			
			UserDao dao=new UserDao(DBConnection.getCon());
			
			boolean f=dao.register(u);
			 HttpSession session = req.getSession();  
			
			if(f)
			{
				session.setAttribute("secMsg","Register Sucessfully Done");
				resp.sendRedirect("signup.jsp");
				
				
			}else {
				session.setAttribute("errorMsg","something went wrong on server");
				resp.sendRedirect("signup.jsp");
				
			}
			
		}catch(Exception e)
		{
			e.printStackTrace();
		}
	}
	

}
