<%@page import="com.itp.entity.Doctor"%>
<%@page import="java.util.List"%>
<%@page import="com.itp.dao.AppointmentDao"%>
<%@page import="com.itp.entity.Appointment"%>
<%@page import="com.itp.db.DBConnection"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Patient Details</title>
<%@include file="../component/allCss.jsp"%>
</head>
<body class="d-flex flex-column min-vh-100">
	<c:if test="${empty sessionScope.doctorObj}">
		<c:redirect url="../doctor_login.jsp" />
	</c:if>
	<%@include file="navBar.jsp"%>

<div class="container my-4 flex-grow-1">
	<div class="col-md-12">
		<div class="card paint-card">
			<div class="card-body">
				<p class="fs-3 text-center text-center">Patient Details</p>
				<c:if test="${not empty secMsg }">
					<p class="text-center text-success fs-5">${secMsg}</p>
					<c:remove var="secMsg" scope="session"></c:remove>
				</c:if>

				<c:if test="${not empty errorMsg }">
					<p class="text-center text-danger fs-5">${errorMsg}</p>
					<c:remove var="errorMsg" scope="session"></c:remove>
				</c:if>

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
							<th>Status</th>
							<th>Action</th>

						</tr>
					</thead>

					<tbody>
						<%
						Doctor d = (Doctor) session.getAttribute("doctorObj");

						if (d == null) {
							response.sendRedirect("user_login.jsp");
							return;
						}

						AppointmentDao dao = new AppointmentDao(DBConnection.getCon());
						List<Appointment> list = dao.getAllAppointmentByDoctorLogin(d.getId());
						for (Appointment ap : list) {
						%>
						<tr>
							<td><%=ap.getFullName()%></td>
							<td><%=ap.getGender()%></td>
							<td><%=ap.getAge()%></td>
							<td><%=ap.getAppoinDate()%></td>
							<td><%=ap.getEmail()%></td>
							<td><%=ap.getPhno()%></td>
							<td><%=ap.getDiseases()%></td>
							<td><%=ap.getStatus()%></td>
							<td>
								<%
								if ("Pending".equalsIgnoreCase(ap.getStatus())) {
								%> <a href="comment.jsp?id=<%=ap.getId()%>"
								class="btn btn-success btn-sm">Comment</a> <%
 } else {
 %> <a href="#" class="btn btn-success btn-sm disabled">Comment</a> <%
 }
 %>
							</td>

						</tr>

						<%
						}
						%>


					</tbody>

				</table>
			</div>
		</div>
	</div>
	</div>
	<%@include file="../component/footer.jsp" %>
</body>
</html>