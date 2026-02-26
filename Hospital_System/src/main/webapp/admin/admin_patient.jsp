<%@page import="com.itp.entity.Doctor"%>
<%@page import="java.util.List"%>
<%@page import="com.itp.dao.AppointmentDao"%>
<%@page import="com.itp.dao.DoctorDao"%>
<%@page import="com.itp.entity.Appointment"%>
<%@page import="com.itp.db.DBConnection"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Patient Detail</title>
<%@include file="../component/allCss.jsp" %>

</head>
<body>

<%@include file="navBar.jsp" %>

<br>

<body class="d-flex flex-column min-vh-100">
			<div class="card-body">
				<p class="fs-3 text-center ">Patient Details</p>
				

				<table class="table">

					<thead class="table-light">
						<tr>
							<th>Full Name</th>
							<th>Gender</th>
							<th>Age</th>
							<th>Appoint Date</th>
							<th>Email</th>
							<th>Mob No</th>
							<th>Diseases</th>
							<th>Doctor Name</th>
							<th>Address</th>
							<th>Status</th>
							

						</tr>
					</thead>

					<tbody>
		<%
		AppointmentDao dao = new AppointmentDao(DBConnection.getCon());
		DoctorDao dao2=new DoctorDao(DBConnection.getCon());
		List<Appointment> list = dao.getAllAppointment(); 
		for (Appointment ap : list) {
			Doctor d=dao2.getDoctorById(ap.getDoctorId());
			%>
			<tr>
							<td><%=ap.getFullName()%></td>
							<td><%=ap.getGender()%></td>
							<td><%=ap.getAge()%></td>
							<td><%=ap.getAppoinDate()%></td>
							<td><%=ap.getEmail()%></td>
							<td><%=ap.getPhno()%></td>
							<td><%=ap.getDiseases()%></td>
							<td><%=d.getFullName()%></td>
							<td><%=ap.getAddress()%></td>
							<td><%=ap.getStatus()%></td>

						</tr>
			<%
			} 
			%>
	
					</tbody>

				</table>
			</div>
		</div>
	</div>
	
	<%@include file="../component/footer.jsp" %>
</body>
</html>