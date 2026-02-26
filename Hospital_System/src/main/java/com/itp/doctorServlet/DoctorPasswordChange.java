package com.itp.doctorServlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.itp.dao.DoctorDao;
import com.itp.db.DBConnection;

@WebServlet("/doctorChnagePassword")
public class DoctorPasswordChange extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		int uid = Integer.parseInt(req.getParameter("uid"));
		String oldPassword = req.getParameter("oldPassword");
		String newPassword = req.getParameter("newPassword");

		HttpSession session = req.getSession();
		DoctorDao dao = new DoctorDao(DBConnection.getCon());

		if (dao.checkOldPassword(uid, oldPassword)) {

			boolean f = dao.changePassword(uid, newPassword);

			if (f) {
				session.setAttribute("secMsg", "Password Changed Successfully");
			} else {
				session.setAttribute("errorMsg", "Something went wrong");
			}

		} else {
			session.setAttribute("errorMsg", "Old Password Incorrect");
		}

		resp.sendRedirect("doctor/edit_profile.jsp");
	}

}
