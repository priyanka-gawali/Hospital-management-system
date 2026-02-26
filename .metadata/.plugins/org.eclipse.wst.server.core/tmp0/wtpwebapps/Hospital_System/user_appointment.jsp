<%@page import="com.itp.db.DBConnection"%>
<%@page import="java.sql.Connection"%>
<%@page import="com.itp.dao.DoctorDao"%>
<%@page import="com.itp.entity.Doctor"%>
<%@page import="java.util.List"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Appointment</title>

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

<body>

	<%@include file="component/navBar.jsp"%>

	<!-- Background Header -->
	<div class="container-fluid backImg"></div>


	<!-- Main Section -->
	<div class="container mt-5 mb-5">
		<div class="row align-items-center">

			<!-- Doctor Image -->
			<div class="col-md-4 text-center">
				<img src="img/doct2.jpeg" class="doctor-img">
			</div>

			<!-- Appointment Form -->
			<div class="col-md-8">
				<div class="card p-4">

					<h3 class="text-center mb-4">User Appointment</h3>

					<c:if test="${not empty secMsg}">
						<p class="text-center text-success fs-5">${secMsg}</p>
						<c:remove var="secMsg" scope="session" />
					</c:if>

					<c:if test="${not empty errorMsg}">
						<p class="text-center text-danger fs-5">${errorMsg}</p>
						<c:remove var="errorMsg" scope="session" />
					</c:if>

					<form action="addAppointment" method="post">

						<input type="hidden" name="userid" value="${sessionScope.userObj.id}">
						<div class="row mb-3">
							<div class="col">
								<label>Full Name</label> <input type="text" name="fullname"
									class="form-control">
							</div>

							<div class="col">
								<label>Gender</label> <select class="form-control" name="gender">
									<option>Select</option>
									<option>Male</option>
									<option>Female</option>
									<option>Other</option>
								</select>
							</div>
						</div>

						<div class="row mb-3">
							<div class="col">
								<label>Age</label> <input type="number" class="form-control"
									name="age">
							</div>

							<div class="col">
								<label>Appointment Date</label> <input type="date"
									class="form-control" name="appoint_date">
							</div>
						</div>

						<div class="row mb-3">
							<div class="col">
								<label>Email</label> <input type="email" class="form-control"
									name="email">
							</div>

							<div class="col">
								<label>Phone No</label> <input type="text" class="form-control"
									name="phno">
							</div>
						</div>

						<div class="row mb-3">
							<div class="col">
								<label>Diseases</label> <input type="text" class="form-control"
									name="diseases">
							</div>

							<div class="col">
								<label>Doctor</label> <select class="form-control" name="doctor">
									<option>--select--</option>
									<%
									DoctorDao dao = new DoctorDao(DBConnection.getCon());
									List<Doctor> list = dao.getAllDoctor();
									for (Doctor d : list) {
									%>
									<option value="<%=d.getId()%>">
										<%=d.getFullName()%> (<%=d.getSpecialist()%>)
									</option>
									<%
									}
									%>
								</select>
							</div>
						</div>

						<div class="mb-3">
							<label>Full Address</label>
							<textarea class="form-control" name="address" rows="2"></textarea>
						</div>

						<c:if test="${empty userObj}">
							<a href="user_login.jsp" class="btn btn-success col-md-6 offset-md-3">Submit</a>
						</c:if>

						<c:if test="${not empty userObj}">
							<button class="btn btn-success col-md-6 offset-md-3">Submit</button>
						</c:if>

					</form>

				</div>
			</div>

		</div>
	</div>

<%@include file="component/footer.jsp" %>
</body>
</html>