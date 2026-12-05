<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="in.co.rays.bean.UserBean, in.co.rays.model.CartModel"%>
<%
UserBean headerUser = (UserBean) session.getAttribute("user");
String ctx = request.getContextPath();

// role_id 1 = admin, 2 = customer (apne roles table ke hisaab se badlo)
boolean isAdmin = headerUser != null && headerUser.getRoleId() == 1L;

int cartCount = 0;
if (headerUser != null) {
	try {
		cartCount = new CartModel().findByUser(headerUser.getId()).size();
	} catch (Exception e) {
		cartCount = 0;
	}
}
%>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@500;700&display=swap"
	rel="stylesheet">
<style>
.store-navbar {
	padding: 6px 0;
	background: #94102a;
	box-shadow: 0 3px 14px rgba(80, 14, 25, 0.22);
	font-family: "Playfair Display", Georgia, serif;
}

.store-navbar .navbar-brand {
	margin: 0;
	padding: 0;
}

.store-navbar .navbar-brand img {
	display: block;
	width: auto;
	height: 80px;
}

.store-navbar .nav-link {
	color: #ffe9b8;
	font-weight: 500;
	border: 1px solid transparent;
	border-radius: 0.6rem;
	padding: 0.45rem 0.8rem;
}

.store-navbar a.nav-link:hover, .store-navbar a.nav-link:focus {
	color: #fff;
	border-color: #d9a033;
	background-color: rgba(217, 160, 51, 0.18);
}

.store-navbar .navbar-toggler {
	border-color: #d9a033;
}

.store-navbar .navbar-toggler:focus {
	box-shadow: 0 0 0 0.2rem rgba(217, 160, 51, 0.45);
}

.store-navbar .welcome-label {
	color: #f3c15a;
	font-style: italic;
}

.store-navbar .cart-badge {
	background-color: #f3c15a;
	color: #6f0719;
	font-size: 0.75rem;
	font-weight: 700;
	border-radius: 999px;
	padding: 0.15rem 0.5rem;
	margin-left: 0.25rem;
}
</style>

<nav class="navbar navbar-expand-lg store-navbar" data-bs-theme="dark"
	aria-label="Main navigation">
	<div class="container-fluid ps-2 pe-3">
		<a class="navbar-brand" href="<%=ctx%>/jsp/Welcome.jsp"> <img
			src="<%=ctx%>/images/outfit-creations-logo.svg" alt="Outfit Creations">
		</a>
		<button class="navbar-toggler" type="button" data-bs-toggle="collapse"
			data-bs-target="#storeNavbar" aria-controls="storeNavbar"
			aria-expanded="false" aria-label="Toggle navigation">
			<span class="navbar-toggler-icon"></span>
		</button>
		<div class="collapse navbar-collapse" id="storeNavbar">
			<div class="navbar-nav ms-auto align-items-lg-center">
				<a class="nav-link" href="<%=ctx%>/ProductListCtl">Shop</a>
				<%
				if (headerUser != null) {
				%>
				<span class="welcome-label nav-link">Hi, <%=headerUser.getFirstName()%></span>
				<a class="nav-link" href="<%=ctx%>/jsp/Welcome.jsp">Home</a>

				<%
				if (isAdmin) {
				%>
				<a class="nav-link" href="<%=ctx%>/UserCtl">Add User</a>
				<a class="nav-link" href="<%=ctx%>/UserListCtl">User List</a>
				<a class="nav-link" href="<%=ctx%>/ProductCtl">Add Product</a>
				<a class="nav-link" href="<%=ctx%>/ProductListCtl">Product List</a>
				<%
				}
				%>

				<a class="nav-link" href="<%=ctx%>/CartCtl"> Cart<span
					class="cart-badge"><%=cartCount%></span>
				</a>
				<a class="nav-link" href="<%=ctx%>/MyOrdersCtl">My Orders</a>
				<a class="nav-link" href="<%=ctx%>/LoginCtl?operation=Logout">Logout</a>
				<%
				} else {
				%>
				<a class="nav-link" href="<%=ctx%>/CartCtl">Cart</a>
				<a class="nav-link" href="<%=ctx%>/LoginCtl">Login</a>
				<a class="nav-link" href="<%=ctx%>/UserRegistrationCtl">Register</a>
				<%
				}
				%>
			</div>
		</div>
	</div>
</nav>
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
