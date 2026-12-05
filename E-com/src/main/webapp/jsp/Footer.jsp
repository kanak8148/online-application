<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    String footerCtx = request.getContextPath();
    int footerYear = java.time.Year.now().getValue();
%>

<style>
    .store-footer {
        margin-top: 0;
        padding: 0 0 14px;
        border-top: 3px solid #d9a033;
        background: #94102a;
        box-shadow: 0 -3px 14px rgba(80, 14, 25, 0.18);
        color: #ffe9b8;
        font-family: "Playfair Display", Georgia, serif;
    }

    /* Bandhani dot border */
    .store-footer .footer-border {
        height: 22px;
        margin-bottom: 28px;
        border-bottom: 2px solid #d9a033;
        background-color: #a50d28;
        background-image: radial-gradient(rgba(255,235,200,0.6) 1.5px, transparent 2.5px);
        background-size: 14px 11px;
    }

    .store-footer h6 {
        margin-bottom: 14px;
        color: #f3c15a;
        font-size: 1.2rem;
        font-weight: 700;
        letter-spacing: 0.03em;
    }

    .store-footer h6::after {
        content: "";
        display: block;
        width: 60px;
        height: 2px;
        margin-top: 8px;
        background: linear-gradient(90deg, #d9a033, transparent);
    }

    .store-footer a {
        color: #ffe9b8;
        font-weight: 600;
        text-decoration: none;
    }

    .store-footer a:hover,
    .store-footer a:focus {
        color: #f3c15a;
        text-decoration: underline;
    }

    .store-footer ul {
        list-style: none;
        padding-left: 0;
        margin-bottom: 0;
    }

    .store-footer ul li {
        margin-bottom: 6px;
    }

    .store-footer .footer-bottom {
        margin-top: 16px;
        padding-top: 12px;
        border-top: 1px solid rgba(217, 160, 51, 0.55);
        color: #fff1c8;
        font-size: 0.9rem;
        text-align: center;
    }
</style>

<footer class="store-footer">
    <div class="footer-border" aria-hidden="true"></div>
    <div class="container">
        <div class="row">

            <div class="col-md-4 mb-3">
                <h6>ECommerce</h6>
                <p class="mb-0"></p>
            </div>

            <div class="col-md-4 mb-3">
                <h6>Quick Links</h6>
                <ul>
                    <li><a href="<%=footerCtx%>/ShopCtl">Shop</a></li>
                    <li><a href="<%=footerCtx%>/CartCtl">My Cart</a></li>
                    <li><a href="<%=footerCtx%>/LoginCtl">Login</a></li>
                    <li><a href="<%=footerCtx%>/UserRegistrationCtl">Register</a></li>
                </ul>
            </div>

            <div class="col-md-4 mb-3">
                <h6>Contact</h6>
                <ul>
                    <li>Email: support@ecommerce.com</li>
                    <li>Phone: +91 98765 43210</li>
                </ul>
            </div>

        </div>

        <div class="footer-bottom">
            &copy; <%=footerYear%> Powered by Kanak. All rights reserved.
        </div>
    </div>
</footer>
