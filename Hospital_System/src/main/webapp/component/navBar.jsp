<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">



</head>

<body>

<nav class="navbar navbar-expand-lg navbar-light bg-success">
    <div class="container-fluid">

        <a class="navbar-brand text-white" href="index.jsp">
            <i class="fa-solid fa-hospital-user"></i> Medi Home
        </a>

        <button class="navbar-toggler" type="button"
            data-bs-toggle="collapse"
            data-bs-target="#navbarSupportedContent">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse"
            id="navbarSupportedContent">

            <ul class="navbar-nav ms-auto mb-2 mb-lg-0">

                <!-- User NOT Logged In -->
                <c:if test="${empty sessionScope.userObj}">

                    <li class="nav-item">
                        <a class="nav-link text-white" href="admin_login.jsp">
                            <i class="fa-solid fa-right-to-bracket"></i> Admin
                        </a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link text-white" href="doctor_login.jsp">
                            Doctor
                        </a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link text-white" href="user_appointment.jsp">
                            Appointment
                        </a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link text-white" href="user_login.jsp">
                            User
                        </a>
                    </li>

                </c:if>


                <!-- User Logged In -->
                <c:if test="${not empty sessionScope.userObj}">

                    <li class="nav-item">
                        <a class="nav-link text-white" href="user_appointment.jsp">
                            Appointment
                        </a>
                    </li>

                    <li class="nav-item">
                        <a class="nav-link text-white" href="view_appointment.jsp">
                            View Appointment
                        </a>
                    </li>

                    <!-- User Dropdown -->
                    <li class="nav-item dropdown">

                        <button
                            class="btn btn-light dropdown-toggle ms-2"
                            type="button"
                            data-bs-toggle="dropdown">

                            <i class="fa-regular fa-user"></i>
                            ${sessionScope.userObj.fullName}

                        </button>

                        <ul class="dropdown-menu">
                            <li>
                                <a class="dropdown-item" href="change_password.jsp">
                                    Change Password
                                </a>
                            </li>

                            <li>
                                <a class="dropdown-item" href="userLogout">
                                    Logout
                                </a>
                            </li>
                        </ul>

                    </li>

                </c:if>

            </ul>
        </div>
    </div>
</nav>




</body>
</html>