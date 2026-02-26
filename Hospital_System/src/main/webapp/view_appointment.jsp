<%@page import="com.itp.dao.AppointmentDao"%>
<%@page import="java.util.List"%>
<%@page import="com.itp.entity.Appointment"%>
<%@page import="com.itp.dao.DoctorDao"%>
<%@page import="com.itp.entity.Doctor"%>
<%@page import="com.itp.db.DBConnection"%>
<%@page import="com.itp.entity.User"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib prefix = "c" uri="http://java.sun.com/jsp/jstl/core"  %>
   <%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Appointment</title>

<%@include file="component/allCss.jsp"%>
<style>
.backImg {
	background: linear-gradient(rgba(0, 0, 0, .4), rgba(0, 0, 0, .4)),
		url("img/doct3.jpeg");
	background-size: cover;
	background-repeat: no-repeat;
	background-position: center;
	height: 250px;
	width: 100%;
}

.doctor-img {
	width: 100%;
	max-width: 350px;
}

.card {
	border-radius: 10px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
}
</style>

</head>
<body class="d-flex flex-column min-vh-100">
	<%@include file="component/navBar.jsp"%>
	
	<c:if test="${empty userObj }">
<c:redirect url="user_login.jsp"></c:redirect>
</c:if>
	<!-- Background Header -->
	<div class="container-fluid backImg"></div>

<div class="container-fluid backImg"></div>

<div class="container mt-5 mb-5 flex-grow-1">
    <div class="row align-items-center">

        <!-- Left Content -->
        <div class="col-md-8">
            <div class="card p-4">
                <h3 class="text-center">View Appointment</h3>
                <table class="table table-bordered">
                        <thead class="table-light">
                            <tr>
                                <th>Full Name</th>
                                <th>Gender</th>
                                <th>Age</th>
                                <th>Appoint Date</th>
                                <th>Diseases</th>
                                <th>Doctor Name</th>
                                 <th>Status</th>
                               
                            </tr>
                        </thead>

                        <tbody>
                          
                           <%
                          
                           User user = (User) session.getAttribute("userObj");

                           if(user == null){
                               response.sendRedirect("user_login.jsp");
                               return;
                           }
                          
                           AppointmentDao dao=new AppointmentDao(DBConnection.getCon());
                           DoctorDao dao2=new DoctorDao(DBConnection.getCon());
                           List<Appointment> list =dao.getAllAppointmentByLoginUser(user.getId());
                           for(Appointment ap:list)
                           {
                        	   Doctor d=dao2.getDoctorById(ap.getDoctorId());
                           %>
                           <tr>
                           <td><%=ap.getFullName()%></td>
                           <td><%=ap.getGender() %></td>
                           <td><%=ap.getAge() %></td>
                           <td><%=ap.getAppoinDate() %></td>
                           <td><%=ap.getDiseases() %></td>
                           <td><%=d.getFullName() %></td>
                           <td>
                           <%if("pending".equals(ap.getStatus())){%>
                           <a href="#" class="btn btn-sm btn-warning">Pending</a>
                           
                           
                           <% }else{%>
                               <%=ap.getStatus() %>
                           <%}
                           %>
                           </td>
                     
                           </tr>
                           
                           <%} 
                           %>
                           
                        </tbody>

                    </table>
            </div>
        </div>
        

        <!-- Doctor Image Right Side -->
        <div class="col-md-4 text-center">
            <img src="img/doct2.jpeg" class="doctor-img">
        </div>

    </div>
</div>

<%@include file="component/footer.jsp" %>
</body>
</html>