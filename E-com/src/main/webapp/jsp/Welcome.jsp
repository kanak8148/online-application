<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Welcome to Kanak Designs</title>
<link href="https://fonts.googleapis.com/css2?family=Dancing+Script:wght@600&family=Playfair+Display:wght@500;700&display=swap" rel="stylesheet">
<style>
    body {
        margin: 0;
        background: #fdf0dc;
        color: #7a0b1e;
        font-family: "Playfair Display", Georgia, serif;
    }

    /* All classes start with "kd-" so they do not clash with Header/Footer */
    .kd-page * { box-sizing: border-box; }

    /* Bandhani dot pattern */
    .kd-bandhani {
        background-color: #a50d28;
        background-image:
            radial-gradient(rgba(255,235,200,0.55) 1.5px, transparent 2.5px),
            radial-gradient(rgba(255,235,200,0.3) 1px, transparent 2px);
        background-size: 18px 18px, 18px 18px;
        background-position: 0 0, 9px 9px;
    }

    /* ---------- Hero ---------- */
    .kd-frame {
        padding: 12px;
        border-bottom: 3px solid #d9a033;
    }

    .kd-hero {
        position: relative;
        display: grid;
        grid-template-columns: 1fr 1fr;
        min-height: 540px;
        overflow: hidden;
        border: 3px solid #d9a033;
        border-radius: 38px;
        background:
            url("<%=request.getContextPath()%>/images/palace.png") left bottom / 55% auto no-repeat,
            radial-gradient(circle at 30% 30%, #fff8ea 0%, #fde8c4 60%, #f6d298 100%);
    }

    .kd-hero-text {
        align-self: center;
        padding: 40px 20px;
        text-align: center;
    }

    .kd-divider {
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 14px;
        color: #a50d28;
        font-size: 1.6rem;
    }

    .kd-divider::before,
    .kd-divider::after {
        content: "";
        width: 110px;
        height: 2px;
        background: linear-gradient(90deg, transparent, #b4552d, transparent);
    }

    .kd-tagline {
        margin: 8px 0 14px;
        font-size: 1.25rem;
    }

    .kd-title {
        margin: 0;
        color: #7a0b1e;
        font-size: clamp(2.2rem, 4.3vw, 3.8rem);
        font-weight: 700;
        line-height: 1.15;
    }

    .kd-title span {
        display: block;
        font-family: "Dancing Script", cursive;
        font-weight: 600;
        color: #94102a;
    }

    .kd-desc {
        max-width: 430px;
        margin: 18px auto 24px;
        font-size: 1.08rem;
        line-height: 1.6;
    }

    .kd-button {
        display: inline-block;
        padding: 13px 44px;
        border: 2px solid #d9a033;
        border-radius: 12px;
        background: #94102a;
        box-shadow: 0 8px 18px rgba(122,11,30,0.3);
        color: #ffe9b8;
        font-size: 1.1rem;
        text-decoration: none;
        transition: 0.2s ease;
    }

    .kd-button:hover,
    .kd-button:focus {
        background: #6f0719;
        color: #fff;
        text-decoration: none;
        transform: translateY(-2px);
    }

    .kd-hero-model {
        background:
            url("<%=request.getContextPath()%>/images/model.png") center bottom / contain no-repeat;
    }

    /* ---------- Feature strip ---------- */
    .kd-features {
        display: grid;
        grid-template-columns: repeat(4, 1fr);
        padding: 22px 4%;
        border-bottom: 4px solid #d9a033;
        background: #94102a;
        color: #ffe9b8;
    }

    .kd-feature {
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 14px;
        padding: 4px 10px;
    }

    .kd-feature + .kd-feature { border-left: 1px solid #d9a033; }

    .kd-feature svg {
        width: 40px;
        height: 40px;
        flex-shrink: 0;
        fill: none;
        stroke: #f3c15a;
        stroke-width: 1.7;
        stroke-linecap: round;
        stroke-linejoin: round;
    }

    /* ---------- Collection ---------- */
    .kd-collection {
        padding: 34px 6% 56px;
        text-align: center;
    }

    .kd-heading {
        margin: 0;
        color: #7a0b1e;
        font-size: 2.4rem;
        font-weight: 700;
    }

    .kd-subheading {
        margin: 4px 0 30px;
        font-style: italic;
    }

    .kd-grid {
        display: grid;
        grid-template-columns: repeat(3, 1fr);
        gap: 24px;
        max-width: 1400px;
        margin: 0 auto;
    }

    .kd-card {
        display: flex;
        align-items: flex-end;
        justify-content: center;
        height: 320px;
        padding-bottom: 22px;
        border: 3px solid #d9a033;
        border-radius: 24px;
        background-size: cover;
        background-position: center;
        text-decoration: none;
        transition: 0.2s ease;
    }

    .kd-card:hover,
    .kd-card:focus {
        text-decoration: none;
        transform: translateY(-5px);
        box-shadow: 0 14px 28px rgba(122,11,30,0.28);
    }

    .kd-card span {
        padding: 10px 24px;
        border: 2px solid #d9a033;
        border-radius: 999px;
        background: #94102a;
        color: #ffe9b8;
    }

    /* ---------- Mobile / tablet ---------- */
    @media (max-width: 900px) {
        .kd-hero { grid-template-columns: 1fr; }
        .kd-hero-model { min-height: 400px; }
        .kd-features { grid-template-columns: 1fr 1fr; row-gap: 18px; }
        .kd-feature:nth-child(3) { border-left: 0; }
        .kd-grid { grid-template-columns: 1fr; }
    }
</style>
</head>
<body>
    <%@ include file="Header.jsp" %>

    <main class="kd-page">

        <div class="kd-frame kd-bandhani">
            <section class="kd-hero" aria-labelledby="welcomeTitle">
                <div class="kd-hero-text">
                    <div class="kd-divider" aria-hidden="true">&#10048;</div>
                    <p class="kd-tagline">Tradition &bull; Elegance &bull; You</p>
                    <h1 class="kd-title" id="welcomeTitle">Hand Made Designs<span>in Every Thread</span></h1>
                    <p class="kd-desc">Explore our handcrafted collection inspired by the vibrant culture of Indian Traditionls</p>
                    <a class="kd-button" href="<%=request.getContextPath()%>/ProductListCtl">Shop Now &rarr;</a>
                </div>
                <div class="kd-hero-model" role="img" aria-label="Woman in a red bandhani outfit"></div>
            </section>
        </div>

        <div class="kd-features">
            <div class="kd-feature">
                <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M6 4h12l4 6-10 11L2 10zM2 10h20M9 4l-1 6 4 11 4-11-1-6"/></svg>
                <span>Premium Quality</span>
            </div>
            <div class="kd-feature">
                <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M2 5h12v12H2zM14 9h4l4 4v4h-8"/><circle cx="6" cy="18" r="2"/><circle cx="17" cy="18" r="2"/></svg>
                <span>Free Shipping<br>Across India</span>
            </div>
            <div class="kd-feature">
                <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 2l8 3v6c0 5-3.500 9-8 11-4.500-2-8-6-8-11V5zM8 12l3 3 5-6"/></svg>
                <span>Secure Payments</span>
            </div>
            <div class="kd-feature">
                <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M3 9h18v4H3zM5 13v8h14v-8M12 9v12M12 9C8 9 6 3 9 3s3 6 3 6 0-6 3-6 1 6-3 6"/></svg>
                <span>Perfect for Gifting</span>
            </div>
        </div>

        <section class="kd-collection" aria-labelledby="collectionTitle">
            <h2 class="kd-heading" id="collectionTitle">Our Collection</h2>
            <p class="kd-subheading">Discover the beauty of Bandhani &amp; Rajasthani Heritage</p>
            <div class="kd-grid">
                <a class="kd-card kd-bandhani" href="<%=request.getContextPath()%>/ShopCtl"
                   style="background-image: url('<%=request.getContextPath()%>/images/dupatta.png'), radial-gradient(rgba(255,235,200,0.55) 1.5px, transparent 2.5px); background-size: cover, 18px 18px;">
                    <span>Bandhani Dupattas &rarr;</span>
                </a>
                <a class="kd-card kd-bandhani" href="<%=request.getContextPath()%>/ShopCtl"
                   style="background-image: url('<%=request.getContextPath()%>/images/lehenga.png'), radial-gradient(rgba(255,235,200,0.55) 1.5px, transparent 2.5px); background-size: cover, 18px 18px;">
                    <span>Lehengas &rarr;</span>
                </a>
                <a class="kd-card kd-bandhani" href="<%=request.getContextPath()%>/ShopCtl"
                   style="background-image: url('<%=request.getContextPath()%>/images/dress.png'), radial-gradient(rgba(255,235,200,0.55) 1.5px, transparent 2.5px); background-size: cover, 18px 18px;">
                    <span>Traditional Dresses &rarr;</span>
                </a>
            </div>
        </section>
    </main>

    <%@ include file="Footer.jsp" %>
</body>
</html>
