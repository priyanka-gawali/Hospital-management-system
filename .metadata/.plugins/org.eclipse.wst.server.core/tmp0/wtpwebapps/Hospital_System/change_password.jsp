<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
      <%@ taglib prefix = "c" uri="http://java.sun.com/jsp/jstl/core"  %>
   <%@page isELIgnored="false" %>
   
   
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Chnage Password</title>
<%@include file="component/allCss.jsp"%>
</head>
<body>


<c:if test="${empty userObj }">
<c:redirect url="user_login.jsp"></c:redirect>
</c:if>

<%@include file="component/navBar.jsp"%>


<div class="container p-4">
    <div class="row">
        <div class="col-md-4 offset-md-4">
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
                    <form action="UserChangePassword" method="post">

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

                          <input type="hidden" value="${userObj.id }" name="uid">
                        <button class="btn btn-success col-md-12">
                            Change Password
                        </button>

                    </form>
                </div>

            </div>
        </div>
    </div>
</div>
</body>
</html>