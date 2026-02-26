<%@page import="com.itp.entity.Specialist"%>
<%@page import="java.util.List"%>
<%@page import="com.itp.dao.SpecialistDao"%>
<%@page import="com.itp.db.DBConnection"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib prefix = "c" uri="http://java.sun.com/jsp/jstl/core"  %>
   <%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Profile</title>
<%@include file="../component/allCss.jsp" %>
</head>
<body>

<c:if test="${empty doctorObj }">
<c:redirect url="../doctor_login.jsp"></c:redirect>
</c:if>

<%@include file="navBar.jsp" %>
<div class="container p-4">
    <div class="row">
        <div class="col-md-4 ">
            <div class="card paint-card">

                <p class="text-center fs-3">Change Password</p>

            <c:if test="${not empty secMsg }">
            <p class="text-center text-success fs-5">${secMsg}</p>
            <c:remove var="secMsg"  scope="session"></c:remove>
            </c:if>
            
            <c:if test="${not empty errorMsg }">
            <p class="text-center text-danger fs-5">${errorMsg}</p>
            <c:remove var="errorMsg" scope="session"></c:remove>
            </c:if>
                <div class="card-body">
                    <form action="../doctorChnagePassword" method="post">

                        <div class="mb-3">
                            <label>Enter New Password</label>
                            <input type="password" name="newPassword"
                                   class="form-control" required>
                        </div>

                        <div class="mb-3">
                            <label>Enter Old Password</label>
                            <input type="password" name="oldPassword"
                                   class="form-control" required>
                        </div>

                          <input type="hidden" value="${doctorObj.id }" name="uid">
                        <button class="btn btn-success col-md-12">
                            Change Password
                        </button>

                    </form>
                </div>

            </div>
        </div>
        
        <div class="col-md-5 offset-md-2">
       
        <div class="card paint-card">
         <p class="text-center fs-3">Edit Profile</p>
         
         <c:if test="${not empty secMsgd }">
            <p class="text-center text-success fs-5">${secMsgd}</p>
            <c:remove var="secMsgd"  scope="session"></c:remove>
            </c:if>
            
            <c:if test="${not empty errorMsgd }">
            <p class="text-center text-danger fs-5">${errorMsgd}</p>
            <c:remove var="errorMsgd" scope="session"></c:remove>
            </c:if>
         
        <div class="card-body">
        <form action="../doctorUpdateProfile" method="post">

                        <div class="mb-3">
                            <label>Full Name</label>
                            <input type="text" name="fullname" class="form-control" value="${doctorObj.fullName}">
                        </div>

                        <div class="mb-3">
                            <label>DOB</label>
                            <input type="date" name="dob" class="form-control" value="${doctorObj.dob}">
                        </div>

                        <div class="mb-3">
                            <label>Qualification</label>
                            <input type="text" name="qualification" class="form-control" value="${doctorObj.qualification}">
                        </div>

                        <div class="mb-3">
                            <label>Specialist</label>
                            <select name="specialist" class="form-control" >
                                <option>${doctorObj.specialist}</option>
                                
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
                            <input type="email" readonly name="email" class="form-control" value="${doctorObj.email}">
                        </div>

                        <div class="mb-3">
                            <label>Mobile No</label>
                            <input type="text" name="mobno" class="form-control" value="${doctorObj.mobNo}">
                        </div>

                        <input type="hidden" name="id" value="${doctorObj.id }">

                        <!-- Submit Button -->
                        <div>
                            <button type="submit" class="btn btn-primary col-mb-12">
                                Update
                            </button>
                        </div>

                    </form>
        </div>
        </div>
        </div>
    </div>
</div>

<%@include file="../component/footer.jsp" %>
</body>
</html>