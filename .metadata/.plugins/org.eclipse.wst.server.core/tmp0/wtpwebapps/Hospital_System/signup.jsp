<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
   <%@ taglib prefix = "c" uri="http://java.sun.com/jsp/jstl/core"  %>
   <%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sign up</title>
<%@include file="component/allCss.jsp" %>

 <style>
        .login-card {
            width: 100%;
            max-width: 400px;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
            background-color: #ffffff;
        }

        .btn-login {
            background-color: #198754;
            border: none;
        }

        .btn-login:hover {
            background-color: #157347;
        }
    </style>
</head>
<body>
<%@include file="component/navBar.jsp" %>

   <div class="container vh-100 d-flex justify-content-center align-items-start">
        <div class="login-card mt-5">  <!-- mt-5 moves it slightly down from top -->
            <h4 class="text-center mb-4"> User Register</h4>
            
            <c:if test="${not empty secMsg }">
            <p class="text-center text-success fs-3">${secMsg}</p>
            <c:remove var="secMsg"  scope="session"></c:remove>
            </c:if>
            
            <c:if test="${not empty errorMsg }">
            <p class="text-center text-danger fs-3">${errorMsg}</p>
            <c:remove var="errorMsg" scope="session"></c:remove>
            </c:if>

            <form action="user_register" method="post">
             <div class="mb-3">
                    <label class="form-label">Full Name</label>
                    <input type="text" name="fullname" class="form-control">
                </div>
                <div class="mb-3">
                    <label class="form-label">Email address</label>
                    <input type="email" name="email" class="form-control">
                </div>

                <div class="mb-3">
                    <label class="form-label">Password</label>
                    <input type="password" name="password" class="form-control">
                </div>

                <div class="d-grid">
                    <button type="submit" class="btn btn-login">Register</button>
                </div>
            </form>
            
        </div>
    </div>



	
 <%@include file="component/footer.jsp" %> 
</body>
</html>