<%@page import="com.itp.entity.Doctor"%>
<%@page import="java.util.List"%>
<%@page import="com.itp.dao.AppointmentDao"%>
<%@page import="com.itp.dao.DoctorDao"%>
<%@page import="com.itp.entity.Appointment"%>
<%@page import="com.itp.db.DBConnection"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib prefix = "c" uri="http://java.sun.com/jsp/jstl/core"  %>
   <%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Doctor Dashboard</title>
<%@include file="../component/allCss.jsp" %>
</head>
<body class="d-flex flex-column min-vh-100">
<c:if test="${empty sessionScope.doctorObj}">
    <c:redirect url="../doctor_login.jsp"/>
</c:if>

<%@include file="navBar.jsp" %>

<div class="container p-5 flex-grow-1">

    <p class="text-center fs-3">Doctor Dashboard</p>

<!-- Doctor -->
<%
  Doctor d=(Doctor)session.getAttribute("doctorObj");
   DoctorDao dao=new DoctorDao(DBConnection.getCon());
   %>

      <div class="container p-5">
    <div class="row">

        <!-- Doctor Card -->
        <div class="col-md-4 offset-md-2">
            <div class="card paint-card">
                <div class="card-body text-center text-success">
                    <i class="fa-solid fa-user-doctor fa-3x"></i>

 <p class="fs-4 text-center">Doctor<br><%=dao.countDoctor() %>
                 </p>
                </div>
            </div>
        </div>

        <!-- Appointment Card -->
        <div class="col-md-4">
            <div class="card paint-card">
                <div class="card-body text-center text-success">
                    <i class="fa-solid fa-business-time fa-3x"></i>

                    <p class="fs-4 text-center">Total Appointment<br><%=dao.countAppointmentByDoctorId(d.getId()) %>
                 </p>
                
                </div>
            </div>
        </div>

    </div>
</div>
</div>

<%@include file="../component/footer.jsp" %>
</body>
</html>