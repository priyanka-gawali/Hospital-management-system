<%@page import="com.itp.dao.AppointmentDao"%>
<%@page import="com.itp.db.DBConnection"%>
<%@page import="com.itp.entity.Appointment"%>


<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Patient Comment</title>

<%@include file="../component/allCss.jsp"%>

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
</style>

</head>
<body>

<!-- Doctor Login Check -->
<c:if test="${empty sessionScope.doctorObj}">
    <c:redirect url="../doctor_login.jsp"/>
</c:if>



<%@include file="navBar.jsp"%>

<div class="container-fluid backImg p-5">
    <p class="text-center fs-2 text-white"></p>
</div>

<div class="container p-3">
    <div class="row">

        <div class="col-md-6 offset-md-3">
            <div class="card paint-card">
                <div class="card-body">

                    <p class="text-center fs-4">Patient Comment</p>
                    
                    <% int id =Integer.parseInt(request.getParameter("id"));
                    AppointmentDao dao=new AppointmentDao(DBConnection.getCon());
                    
                    Appointment ap=dao.getAllAppointmentById(id);
                    
 %>

                    <form class="row" action="../updateStatus" method="post">

                        <div class="col-md-6">
                            <label>Patient Name</label>
                            <input type="text" readonly value="<%=ap.getFullName() %>" class="form-control">
                        </div>

                        <div class="col-md-6">
                            <label>Age</label>
                            <input type="text" readonly value="<%=ap.getAge() %>" class="form-control">
                        </div>

                        <div class="col-md-6">
                            <br>
                            <label>Mob No</label>
                            <input type="text" readonly value="<%=ap.getPhno() %>" class="form-control">
                        </div>

                        <div class="col-md-6">
                            <br>
                            <label>Diseases</label>
                            <input type="text" readonly value="<%=ap.getDiseases() %>" class="form-control">
                        </div>

                        <div class="col-md-12">
                            <br>
                            <label>Comment</label>
                            <textarea required name="comm" class="form-control" rows="3"></textarea>
                        </div>

                        <input type="hidden" name="id" value="<%=ap.getId() %>">
                        <input type="hidden" name="did" value="<%=ap.getDoctorId() %>">

                        <button class="mt-3 btn btn-primary col-md-6 offset-md-3">
                            Submit
                        </button>

                    </form>

                </div>
            </div>
        </div>

    </div>
</div>
</body>
</html>