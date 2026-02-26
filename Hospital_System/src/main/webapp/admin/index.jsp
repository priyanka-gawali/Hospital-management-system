<%@page import="com.itp.entity.Doctor"%>
<%@page import="java.util.List"%>
<%@page import="com.itp.dao.AppointmentDao"%>
<%@page import="com.itp.dao.DoctorDao"%>
<%@page import="com.itp.entity.Appointment"%>
<%@page import="com.itp.db.DBConnection"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
     <%@ taglib prefix = "c" uri="http://java.sun.com/jsp/jstl/core"%>
   <%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<%@include file="../component/allCss.jsp" %>
<style>
html, body {
    height: 100%;
}

body {
    display: flex;
    flex-direction: column;
    min-height: 100vh;
}

.container {
    flex: 1;
}
        body {
            background-color: #f4f6f9;
        }

        .dashboard-card {
            border-radius: 10px;
            padding: 30px;
            text-align: center;
            background: #fff;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            transition: 0.3s;
        }

        .dashboard-card:hover {
            transform: translateY(-5px);
        }

        .icon {
            font-size: 40px;
            color: #198754;
        }

        .title {
            font-size: 20px;
            color: #198754;
            font-weight: 500;
        }

        .count {
            font-size: 22px;
            font-weight: 600;
            color: #198754;
        }
    </style>
</head>
<body>
<%@include file="navBar.jsp" %>

<div class="container py-5">

 <h2 class="text-center mb-4 ">Admin Dashboard</h2>

<c:if test="${not empty secMsg }">
            <p class="text-center text-success fs-5">${secMsg}</p>
            <c:remove var="secMsg"  scope="session"></c:remove>
            </c:if>
            
            <c:if test="${not empty errorMsg }">
            <p class="text-center text-danger fs-5">${errorMsg}</p>
            <c:remove var="errorMsg" scope="session"></c:remove>
            </c:if>

   
   <%
   DoctorDao dao=new DoctorDao(DBConnection.getCon());
   %>

    <div class="row g-4 justify-content-center">

        <!-- Doctor -->
        <div class="col-md-4">
            <div class="dashboard-card">
                <i class="fa-solid fa-user-doctor"></i>
              <p class="fs-4 text-center">Doctor<br><%=dao.countDoctor() %>
              </p>
               
            </div>
        </div>

        <!-- User -->
        <div class="col-md-4">
            <div class="dashboard-card">
               <i class="fa-solid fa-user"></i>
                 <p class="fs-4 text-center">User<br><%=dao.countUser() %>
                 </p>
                
            </div>
        </div>

        <!-- Appointment -->
        <div class="col-md-4">
            <div class="dashboard-card">
               <i class="fa-solid fa-business-time"></i>
                 <p class="fs-4 text-center">Total Appointment<br><%=dao.countAppointment() %>
                 </p>
                
            </div>
        </div>

        <!-- Specialist -->
        <div class="col-md-4 mt-2">
        <div class="card paint-card" data-bs-toggle="modal" data-bs-target="#exampleModal">
            <div class="dashboard-card">
                <i class="fa-solid fa-book-medical"></i>
                 <p class="fs-4 text-center">Specialist<br><%=dao.countSpecialist() %>
                 </p>
                  
            </div>
            </div>
        </div>

    </div>

</div>


<!-- Modal -->
<div class="modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="exampleModalLabel">Modal title</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
        <form action="../addSpecialist" method="post">
        <div class="form-group">
        <label>Enter Specialist Name:</label>
        <input type="text" name="name" class="form-control">
        
        </div>
        
       <div class="text-center mt-3" >
       <button type="submit" class="btn btn-primary">Add</button>
       </div>
        </form>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
       
      </div>
    </div>
  </div>
</div>






<%@include file="../component/footer.jsp" %>
</body>
</html>