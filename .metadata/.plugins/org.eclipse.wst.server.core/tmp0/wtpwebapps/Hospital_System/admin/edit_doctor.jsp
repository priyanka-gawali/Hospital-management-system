<%@page import="java.util.List"%>
<%@page import="com.itp.dao.SpecialistDao"%>
<%@page import="com.itp.entity.Specialist"%>
<%@page import="com.itp.db.DBConnection"%>
<%@page import="com.itp.dao.DoctorDao"%>
<%@page import="com.itp.entity.Doctor"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Doctor</title>
    <%@include file="../component/allCss.jsp"%>
    
    
<style>
.card-shadow {
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
	border-radius: 10px;
}
</style>

</head>
<body class="bg-light">

	<%@include file="../component/navBar.jsp"%>

	<div class="container-fluid p-4">
		<div class="row">

			<!-- Left Side : Add Doctor -->
			<div class="col-md-4 offset-md-4">
				<div class="card card-shadow">
					<div class="card-body">

						<h3 class="text-center mb-4">Edit Doctor Details</h3>

						<c:if test="${not empty secMsg }">
							<p class="text-center text-success fs-5">${secMsg}</p>
							<c:remove var="secMsg" scope="session"></c:remove>
						</c:if>

						<c:if test="${not empty errorMsg }">
							<p class="text-center text-danger fs-5">${errorMsg}</p>
							<c:remove var="errorMsg" scope="session"></c:remove>
						</c:if>



						<%
						int id = Integer.parseInt(request.getParameter("id"));
						DoctorDao dao2 = new DoctorDao(DBConnection.getCon());
						Doctor d = dao2.getDoctorById(id);
						%>

						<form action="../updateDoctor" method="post">

							<div class="mb-3">
								<label>Full Name</label> <input type="text" name="fullname"
									class="form-control" value="<%=d.getFullName()%>">
							</div>

							<div class="mb-3">
								<label>DOB</label> <input type="date" name="dob"
									class="form-control" value="<%=d.getDob()%>">
							</div>

							<div class="mb-3">
								<label>Qualification</label> <input type="text"
									name="qualification" class="form-control"
									value="<%=d.getQualification()%>">
							</div>

							<div class="mb-3">
								<label>Specialist</label> <select name="specialist"
									class="form-control">
									<option>--select--</option>

									<%
									SpecialistDao dao = new SpecialistDao(DBConnection.getCon());
									List<Specialist> list = dao.getAllSpecialist();

									for (Specialist s : list) {
										String spec = s.getSpecialistName();
									%>

									<option value="<%=spec%>"
										<%=spec.equals(d.getSpecialist()) ? "selected" : ""%>>
										<%=spec%>
									</option>

									<%
									}
									%>
								</select>
							</div>

							<div class="mb-3">
								<label>Email</label> <input type="email" name="email"
									class="form-control" value="<%=d.getEmail()%>">
							</div>

							<div class="mb-3">
								<label>Mobile No</label> <input type="text" name="mobno"
									class="form-control" value="<%=d.getMobNo()%>">
							</div>

							<!-- Added Password Field -->
							<div class="mb-3">
								<label>Password</label> <input type="text" name="password"
									class="form-control" value="<%=d.getPassword()%>">
							</div>
							<input type="hidden" name="id" value="<%=d.getId()%>">

							<!-- Submit Button -->
							<div>
								<button type="submit" class="btn btn-primary col-mb-12">
									Update</button>
							</div>

						</form>

					</div>
				</div>
			</div>
</body>
</html>