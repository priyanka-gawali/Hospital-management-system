<%@page import="java.util.List"%>
<%@page import="com.itp.dao.SpecialistDao"%>
<%@page import="com.itp.entity.Specialist"%>
<%@page import="com.itp.db.DBConnection"%>
<%@page import="com.itp.dao.DoctorDao"%>
<%@page import="com.itp.entity.Doctor"%>

  <%@ taglib prefix = "c" uri="http://java.sun.com/jsp/jstl/core"  %>
   <%@page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Doctor</title>
<%@include file="../component/allCss.jsp" %>

<style>
.card-shadow {
    box-shadow: 0 4px 12px rgba(0,0,0,0.15);
    border-radius: 10px;
}
</style>

</head>

<%@include file="navBar.jsp" %>
<body class="bg-light">

<div class="container-fluid p-4">
    <div class="row">

        <!-- Left Side : Add Doctor -->
        <div class="col-md-4">
            <div class="card card-shadow">
                <div class="card-body">

                    <h3 class="text-center mb-4">Add Doctor</h3>
                    
                    <c:if test="${not empty secMsg }">
            <p class="text-center text-success fs-5">${secMsg}</p>
            <c:remove var="secMsg"  scope="session"></c:remove>
            </c:if>
            
            <c:if test="${not empty errorMsg }">
            <p class="text-center text-danger fs-5">${errorMsg}</p>
            <c:remove var="errorMsg" scope="session"></c:remove>
            </c:if>

                    <form action="../addDoctor" method="post">

                        <div class="mb-3">
                            <label>Full Name</label>
                            <input type="text" name="fullname" class="form-control">
                        </div>

                        <div class="mb-3">
                            <label>DOB</label>
                            <input type="date" name="dob" class="form-control">
                        </div>

                        <div class="mb-3">
                            <label>Qualification</label>
                            <input type="text" name="qualification" class="form-control">
                        </div>

                        <div class="mb-3">
                            <label>Specialist</label>
                            <select name="specialist" class="form-control">
                                <option>--select--</option>
                                
                                <% 
                                SpecialistDao dao=new SpecialistDao(DBConnection.getCon());
                                List<Specialist> list=dao.getAllSpecialist();
                                for(Specialist s:list)
                                {
                                %>
                                <option><%=s .getSpecialistName()%></option>
                                
                                <%
                                } 
                                %>
                               
                                
                            </select>
                        </div>

                        <div class="mb-3">
                            <label>Email</label>
                            <input type="email" name="email" class="form-control">
                        </div>

                        <div class="mb-3">
                            <label>Mobile No</label>
                            <input type="text" name="mobno" class="form-control">
                        </div>

                        <!-- Added Password Field -->
                        <div class="mb-3">
                            <label>Password</label>
                            <input type="password" name="password" class="form-control">
                        </div>

                        <!-- Submit Button -->
                        <div>
                            <button type="submit" class="btn btn-primary col-mb-12">
                                Submit
                            </button>
                        </div>

                    </form>

                </div>
            </div>
        </div>


        <!-- Right Side : Doctor Details -->
          <div class="col-md-8">
            <div class="card card-shadow">
                <div class="card-body">

                    <h3 class="text-center mb-4">Doctor Details</h3>

                    <table class="table table-bordered">
                        <thead class="table-light">
                            <tr>
                                <th>Full Name</th>
                                <th>DOB</th>
                                <th>Qualification</th>
                                <th>Specialist</th>
                                <th>Email</th>
                                <th>Mob No</th>
                                 <th>Password</th>
                                <th>Action</th>
                            </tr>
                        </thead>

                        <tbody>
                          
                           <%
                           DoctorDao dao2=new DoctorDao(DBConnection.getCon());
                           List<Doctor> list2 =dao2.getAllDoctor();
                           for(Doctor d:list2)
                           {%>
                           <tr>
                           <td><%=d.getFullName()%></td>
                           <td><%=d.getDob() %></td>
                           <td><%=d.getQualification() %></td>
                           <td><%=d.getSpecialist() %></td>
                           <td><%=d.getEmail() %></td>
                           <td><%=d.getMobNo() %></td>
                           <td><%=d.getPassword() %></td>
                           
                           <td>
                            <a href="edit_doctor.jsp?id=<%= d.getId() %>" 
                             class="btn btn-sm btn-primary">Edit</a>
                           <a href="../deleteDoctor?id=<%= d.getId() %>" 
                             class="btn btn-sm btn-danger">Delete</a>
                           
                           </td>
                           </tr>
                           
                           <%} 
                           %>
                           
                        </tbody>

                    </table>

                </div>
            </div>
        </div>

    </div>
</div>

<%@include file="../component/footer.jsp" %>
</body>
</html>