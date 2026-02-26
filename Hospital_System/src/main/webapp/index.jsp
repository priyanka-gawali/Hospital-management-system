<%@page import="com.itp.db.DBConnection" %>
<%@page import="java.sql.Connection" %>

<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Index Page</title>
<%@include file="component/allCss.jsp" %>


<style>
.feature-card{
    border-radius:10px;
    box-shadow:0 8px 20px rgba(0,0,0,0.15);  /* Shadow */
    padding:20px;
    background:white;
    transition:0.3s;
}

.feature-card:hover{
    transform:translateY(-5px);
}

.section-bg{
    background:#f8f9fa;
    padding:50px 0;
}
.doctor-img{
    margin-left:40px;
}

.team-card{
    border-radius:10px;
    box-shadow:0 6px 18px rgba(0,0,0,0.12);
    transition:0.3s;
    background:white;
}

.team-card:hover{
    transform:translateY(-8px);
    box-shadow:0 14px 30px rgba(0,0,0,0.2);
}



</style>

</head>
<body>
<%@include file="component/navBar.jsp" %>



<div id="carouselExampleControls" class="carousel slide" data-bs-ride="carousel">

  <div class="carousel-inner">

    <div class="carousel-item active">
      <img src="img/doctor.jpg" class="d-block w-100" height="600">
    </div>

    <div class="carousel-item">
      <img src="img/images.jpeg" class="d-block w-100" height="600">
    </div>

    <div class="carousel-item">
      <img src="img/doctor-day-slide1.png" class="d-block w-100" height="600">
    </div>

  </div>

  <button class="carousel-control-prev" type="button"
          data-bs-target="#carouselExampleControls"
          data-bs-slide="prev">
    <span class="carousel-control-prev-icon"></span>
  </button>

  <button class="carousel-control-next" type="button"
          data-bs-target="#carouselExampleControls"
          data-bs-slide="next">
    <span class="carousel-control-next-icon"></span>
  </button>

</div>

<div class="container-fluid section-bg">

    <h2 class="text-center mb-5">Key Features of our Hospital</h2>

    <div class="container">
        <div class="row align-items-center">

            <!-- Left Cards -->
            <div class="col-md-8">
                <div class="row g-4">

                    <div class="col-md-6">
                        <div class="feature-card">
                            <h5>100% Safety</h5>
                            <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Voluptatem, inventore</p>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <div class="feature-card">
                            <h5>Clean Environment</h5>
                            <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Voluptatem, inventore</p>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <div class="feature-card">
                            <h5>Friendly Doctors</h5>
                            <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Voluptatem, inventore</p>
                        </div>
                    </div>

                    <div class="col-md-6">
                        <div class="feature-card">
                            <h5>Medical Research</h5>
                            <p>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Voluptatem, inventore</p>
                        </div>
                    </div>

                </div>
            </div>

            <!-- Right Image -->
            <div class="col-md-4 text-center">
                <img src="img/doctor-posing-portrait-free-photo.jpg" class="img-fluid" alt="doctor">
            </div>

        </div>
    </div>

</div>

<div class="container-fluid bg-light py-5">

    <h2 class="text-center mb-5">
        <span class="text-black px-3 py-1">Our Team</span>
    </h2>

    <div class="container">
        <div class="row g-4">

            <!-- Doctor 1 -->
            <div class="col-md-3">
                <div class="card team-card text-center p-3">
                    <img src="img/doc1.jpeg" class="img-fluid rounded mx-auto" style="height:250px; object-fit:cover;">
                    <h5 class="mt-3 mb-1">Samuani Simi</h5>
                    <p class="text-muted">(CEO & Chairman)</p>
                </div>
            </div>

            <!-- Doctor 2 -->
            <div class="col-md-3">
                <div class="card team-card text-center p-3">
                    <img src="img/doct2.jpeg" class="img-fluid rounded mx-auto" style="height:250px; object-fit:cover;">
                    <h5 class="mt-3 mb-1">Dr. Siva Kumar</h5>
                    <p class="text-muted">(Chief Doctor)</p>
                </div>
            </div>

            <!-- Doctor 3 -->
            <div class="col-md-3">
                <div class="card team-card text-center p-3">
                    <img src="img/doct3.jpeg" class="img-fluid rounded mx-auto" style="height:250px; object-fit:cover;">
                    <h5 class="mt-3 mb-1">Dr. Niuise Paule</h5>
                    <p class="text-muted">(Chief Doctor)</p>
                </div>
            </div>

            <!-- Doctor 4 -->
            <div class="col-md-3">
                <div class="card team-card text-center p-3">
                    <img src="img/doctor.jpg" class="img-fluid rounded mx-auto" style="height:250px; object-fit:cover;">
                    <h5 class="mt-3 mb-1">Dr. Mathue Samuel</h5>
                    <p class="text-muted">(Chief Doctor)</p>
                </div>
            </div>

        </div>
    </div>

</div>

<%@include file="component/footer.jsp" %>



</body>
</html>