<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>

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

        <div class="collapse navbar-collapse" id="navbarSupportedContent">

            <!-- LEFT -->
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">

                <li class="nav-item">
                    <a class="nav-link text-white" href="home.jsp">HOME</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link text-white" href="patient.jsp">PATIENT</a>
                </li>

            </ul>

            <!-- RIGHT -->
            <ul class="navbar-nav ms-auto">

                <li class="nav-item dropdown">

                    <button class="btn btn-light dropdown-toggle"
                            type="button"
                            data-bs-toggle="dropdown">

                        <i class="fa-regular fa-user"></i>
                        ${sessionScope.doctorObj.fullName}

                    </button>

                    <ul class="dropdown-menu">
                        <li>
                            <a class="dropdown-item" href="edit_profile.jsp">
                                Edit Profile
                            </a>
                        </li>

                        <li>
                            <a class="dropdown-item"
                               href="${pageContext.request.contextPath}/doctorLogout">
                                Logout
                            </a>
                        </li>
                    </ul>

                </li>

            </ul>

        </div>
    </div>
</nav>