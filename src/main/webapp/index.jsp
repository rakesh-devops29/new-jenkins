<!doctype html>
<html lang="en">

<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <title>NexusShop — Modern E‑Commerce</title>

    <!-- Fonts & Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=Poppins:wght@600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" crossorigin="anonymous">

    <style>
        :root {
            --bg: #ffffff;
            --primary: #0a2540;
            --accent: #00d4ff;
            --accent-dark: #00b4d8;
            --muted: #64748b;
            --card: #ffffff;
            --surface: #f6f9fc;
            --success: #10b981;
            --danger: #ef4444;
            --radius: 14px;
            --container: 1200px;
            --transition: all 0.25s cubic-bezier(0.4, 0, 0.2, 1);
        }

        * {
            box-sizing: border-box;
        }

        html {
            scroll-behavior: smooth;
        }

        body {
            margin: 0;
            font-family: Inter, system-ui, -apple-system, 'Segoe UI', Roboto, Arial;
            color: var(--primary);
            background: var(--bg);
            -webkit-font-smoothing: antialiased;
            line-height: 1.5;
            overflow-x: hidden;
        }

        a {
            color: inherit;
            text-decoration: none;
        }

        .container {
            width: 100%;
            max-width: var(--container);
            margin: 0 auto;
            padding: 0 20px;
        }

        /* Header */
        header {
            position: sticky;
            top: 0;
            z-index: 40;
            background: rgba(255, 255, 255, 0.9);
            border-bottom: 1px solid rgba(10, 37, 64, 0.06);
            backdrop-filter: blur(10px);
        }

        .header-inner {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            padding: 14px 0;
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 8px;
            font-family: Poppins, sans-serif;
            font-weight: 700;
            font-size: 22px;
            color: var(--primary);
        }

        .brand .accent {
            color: var(--accent);
        }

        nav.main-nav ul {
            display: flex;
            gap: 6px;
            list-style: none;
            margin: 0;
            padding: 0;
        }

        nav.main-nav li a {
            display: flex;
            gap: 8px;
            align-items: center;
            padding: 8px 12px;
            border-radius: 8px;
            font-weight: 500;
            font-size: 14px;
            transition: var(--transition);
        }

        nav.main-nav li a:hover {
            background: var(--surface);
            color: var(--accent-dark);
        }

        .search {
            display: flex;
            align-items: center;
            gap: 8px;
            background: var(--surface);
            padding: 8px 14px;
            border-radius: 999px;
            min-width: 250px;
            border: 1.5px solid transparent;
            transition: var(--transition);
        }

        .search:focus-within {
            background: #fff;
            border-color: var(--accent);
            box-shadow: 0 0 0 4px rgba(0, 212, 255, 0.12);
        }

        .search input {
            border: 0;
            background: transparent;
            outline: none;
            width: 100%;
            font-size: 14px;
            color: var(--primary);
        }

        .icon-btn {
            position: relative;
            background: transparent;
            border: 0;
            cursor: pointer;
            color: var(--primary);
            font-size: 17px;
            width: 38px;
            height: 38px;
            border-radius: 50%;
            display: inline-grid;
            place-items: center;
            transition: var(--transition);
        }

        .icon-btn:hover {
            background: var(--surface);
            transform: translateY(-1px);
        }

        .header-actions {
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .badge-count {
            position: absolute;
            top: 2px;
            right: 2px;
            background: var(--accent);
            color: var(--primary);
            font-size: 11px;
            font-weight: 700;
            min-width: 18px;
            height: 18px;
            padding: 0 4px;
            border-radius: 999px;
            display: inline-grid;
            place-items: center;
            transition: transform 0.2s cubic-bezier(0.34, 1.56, 0.64, 1);
        }

        .badge-count.bump {
            transform: scale(1.35);
        }

        .mobile-toggle {
            display: none;
            border: 0;
            background: transparent;
            font-size: 20px;
            cursor: pointer;
            color: var(--primary);
        }

        /* Hero */
        .hero {
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            background:
                linear-gradient(135deg, rgba(10, 37, 64, 0.85), rgba(10, 37, 64, 0.55)),
                url('https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?auto=format&fit=crop&w=1400&q=80') center/cover no-repeat;
            color: white;
            min-height: 440px;
            padding: 64px 20px;
            border-bottom-left-radius: 24px;
            border-bottom-right-radius: 24px;
        }

        .hero h1 {
            font-family: Poppins, sans-serif;
            font-size: 42px;
            margin: 0 0 14px;
            letter-spacing: -0.02em;
        }

        .hero p {
            margin: 0 auto 26px;
            opacity: 0.92;
            max-width: 680px;
            font-size: 16px;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            padding: 12px 22px;
            border-radius: 999px;
            font-weight: 600;
            font-size: 14px;
            cursor: pointer;
            border: 0;
            transition: var(--transition);
        }

        .btn:active {
            transform: scale(0.97);
        }

        .btn-primary {
            background: var(--accent);
            color: #042233;
            box-shadow: 0 8px 20px rgba(0, 212, 255, 0.25);
        }

        .btn-primary:hover {
            background: #2ce0ff;
            transform: translateY(-2px);
            box-shadow: 0 12px 24px rgba(0, 212, 255, 0.35);
        }

        .btn-ghost {
            background: rgba(255, 255, 255, 0.1);
            border: 1.5px solid rgba(255, 255, 255, 0.3);
            color: white;
            backdrop-filter: blur(4px);
        }

        .btn-ghost:hover {
            background: rgba(255, 255, 255, 0.2);
            transform: translateY(-2px);
        }

        /* Sections */
        .section {
            padding: 52px 0;
        }

        .section .title {
            text-align: center;
            margin-bottom: 28px;
        }

        .section .title h2 {
            font-family: Poppins, sans-serif;
            font-size: 28px;
            margin: 0 0 6px;
        }

        .grid {
            display: grid;
            gap: 22px;
        }

        /* Categories */
        .categories {
            grid-template-columns: repeat(6, 1fr);
        }

        .cat-card {
            background: var(--card);
            border: 2px solid rgba(10, 37, 64, 0.05);
            border-radius: var(--radius);
            padding: 20px 14px;
            text-align: center;
            cursor: pointer;
            transition: var(--transition);
        }

        .cat-card:hover {
            transform: translateY(-5px);
            border-color: rgba(0, 212, 255, 0.4);
            box-shadow: 0 16px 32px rgba(10, 37, 64, 0.06);
        }

        .cat-card.active {
            background: var(--primary);
            color: white;
            border-color: var(--primary);
            transform: translateY(-4px);
            box-shadow: 0 14px 28px rgba(10, 37, 64, 0.18);
        }

        .cat-card.active .muted {
            color: rgba(255, 255, 255, 0.75);
        }

        .cat-card .icon {
            font-size: 26px;
            color: var(--accent);
            margin-bottom: 10px;
            transition: transform 0.2s ease;
        }

        .cat-card:hover .icon {
            transform: scale(1.12);
        }

        .cat-card h4 {
            margin: 0;
            font-size: 15px;
        }

        /* Filter Bar */
        .filter-bar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 12px;
            margin-bottom: 20px;
            padding: 12px 16px;
            background: var(--surface);
            border-radius: 12px;
        }

        .filter-controls {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        select.sort-select {
            padding: 8px 12px;
            border-radius: 8px;
            border: 1px solid rgba(10, 37, 64, 0.12);
            background: white;
            font-family: inherit;
            font-size: 13px;
            color: var(--primary);
            cursor: pointer;
            outline: none;
        }

        /* Products */
        .products {
            grid-template-columns: repeat(4, 1fr);
        }

        .product {
            position: relative;
            background: var(--card);
            border: 1px solid rgba(10, 37, 64, 0.06);
            border-radius: var(--radius);
            overflow: hidden;
            display: flex;
            flex-direction: column;
            transition: var(--transition);
        }

        .product:hover {
            transform: translateY(-6px);
            box-shadow: 0 20px 36px rgba(10, 37, 64, 0.08);
        }

        .product-img-wrap {
            position: relative;
            overflow: hidden;
            cursor: pointer;
            background: var(--surface);
        }

        .product img {
            width: 100%;
            height: 210px;
            object-fit: cover;
            display: block;
            transition: transform 0.4s ease;
        }

        .product:hover img {
            transform: scale(1.06);
        }

        .quick-view-hint {
            position: absolute;
            bottom: 10px;
            left: 50%;
            transform: translateX(-50%) translateY(10px);
            background: rgba(10, 37, 64, 0.88);
            color: white;
            font-size: 12px;
            font-weight: 600;
            padding: 6px 12px;
            border-radius: 999px;
            opacity: 0;
            transition: var(--transition);
            pointer-events: none;
            white-space: nowrap;
        }

        .product:hover .quick-view-hint {
            opacity: 1;
            transform: translateX(-50%) translateY(0);
        }

        .product-body {
            padding: 14px 16px 8px;
            display: flex;
            flex-direction: column;
            gap: 6px;
            flex: 1;
        }

        .product h5 {
            margin: 0;
            font-size: 16px;
            cursor: pointer;
            transition: color 0.2s;
        }

        .product h5:hover {
            color: var(--accent-dark);
        }

        .price-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-top: auto;
            padding-top: 8px;
        }

        .price {
            font-weight: 700;
            font-size: 17px;
            color: var(--primary);
        }

        .old-price {
            color: var(--muted);
            text-decoration: line-through;
            font-size: 13px;
            margin-left: 6px;
        }

        .rating {
            color: #f59e0b;
            font-size: 13px;
        }

        .product-footer {
            padding: 12px 16px 16px;
            display: flex;
            gap: 8px;
        }

        .add-btn {
            flex: 1;
            background: var(--primary);
            color: white;
            border: 0;
            padding: 10px 14px;
            border-radius: 10px;
            cursor: pointer;
            font-weight: 600;
            font-size: 13px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            transition: var(--transition);
        }

        .add-btn:hover {
            background: #163b61;
        }

        .add-btn.added {
            background: var(--success);
        }

        .wish-btn {
            background: var(--surface);
            border: 1px solid rgba(10, 37, 64, 0.08);
            width: 40px;
            border-radius: 10px;
            cursor: pointer;
            color: var(--primary);
            transition: var(--transition);
            display: inline-grid;
            place-items: center;
        }

        .wish-btn:hover {
            background: #fee2e2;
            color: var(--danger);
        }

        .wish-btn.active {
            background: #fee2e2;
            color: var(--danger);
            border-color: #fecaca;
        }

        /* Deal */
        .deal {
            display: flex;
            background: var(--surface);
            border-radius: 18px;
            overflow: hidden;
            border: 1px solid rgba(10, 37, 64, 0.06);
        }

        .deal img {
            width: 48%;
            height: 360px;
            object-fit: cover;
            display: block;
        }

        .deal .content {
            padding: 36px;
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .timer {
            display: flex;
            gap: 12px;
            margin: 18px 0;
        }

        .time-box {
            background: var(--primary);
            color: white;
            padding: 12px 16px;
            border-radius: 10px;
            min-width: 72px;
            text-align: center;
            font-weight: 700;
            font-size: 18px;
        }

        .deal .price {
            font-size: 28px;
        }

        /* Testimonials */
        .testimonials {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
        }

        .testimonial {
            background: white;
            padding: 24px;
            border-radius: var(--radius);
            border: 1px solid rgba(10, 37, 64, 0.06);
            box-shadow: 0 8px 24px rgba(10, 37, 64, 0.03);
        }

        /* Newsletter */
        .newsletter {
            background: linear-gradient(135deg, var(--primary), #133b63);
            color: white;
            border-radius: 20px;
            padding: 44px 24px;
            text-align: center;
        }

        .newsletter input {
            padding: 13px 18px;
            border-radius: 999px;
            border: 0;
            width: 320px;
            max-width: 100%;
            outline: none;
            font-size: 14px;
        }

        /* Slide-over Cart Drawer & Modal */
        .overlay {
            position: fixed;
            inset: 0;
            background: rgba(10, 37, 64, 0.5);
            backdrop-filter: blur(3px);
            z-index: 90;
            opacity: 0;
            visibility: hidden;
            transition: var(--transition);
        }

        .overlay.open {
            opacity: 1;
            visibility: visible;
        }

        .drawer {
            position: fixed;
            top: 0;
            right: 0;
            width: 400px;
            max-width: 92vw;
            height: 100vh;
            background: white;
            z-index: 100;
            box-shadow: -10px 0 40px rgba(10, 37, 64, 0.15);
            transform: translateX(100%);
            transition: transform 0.32s cubic-bezier(0.16, 1, 0.3, 1);
            display: flex;
            flex-direction: column;
        }

        .drawer.open {
            transform: translateX(0);
        }

        .drawer-header {
            padding: 20px 24px;
            border-bottom: 1px solid rgba(10, 37, 64, 0.08);
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .drawer-body {
            flex: 1;
            overflow-y: auto;
            padding: 20px 24px;
            display: flex;
            flex-direction: column;
            gap: 16px;
        }

        .cart-item {
            display: flex;
            gap: 14px;
            align-items: center;
            padding-bottom: 16px;
            border-bottom: 1px solid rgba(10, 37, 64, 0.06);
        }

        .cart-item img {
            width: 64px;
            height: 64px;
            border-radius: 10px;
            object-fit: cover;
        }

        .qty-controls {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: var(--surface);
            padding: 4px 8px;
            border-radius: 8px;
            margin-top: 6px;
        }

        .qty-btn {
            border: 0;
            background: white;
            width: 24px;
            height: 24px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 700;
            color: var(--primary);
        }

        .drawer-footer {
            padding: 20px 24px;
            border-top: 1px solid rgba(10, 37, 64, 0.08);
            background: var(--surface);
        }

        /* Quick View Modal */
        .modal {
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -45%) scale(0.95);
            width: 680px;
            max-width: 92vw;
            background: white;
            border-radius: 18px;
            z-index: 100;
            overflow: hidden;
            box-shadow: 0 25px 60px rgba(10, 37, 64, 0.25);
            opacity: 0;
            visibility: hidden;
            transition: var(--transition);
        }

        .modal.open {
            opacity: 1;
            visibility: visible;
            transform: translate(-50%, -50%) scale(1);
        }

        .modal-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
        }

        .modal-grid img {
            width: 100%;
            height: 100%;
            min-height: 300px;
            object-fit: cover;
        }

        .modal-content {
            padding: 28px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        /* Toast Notification */
        .toast-container {
            position: fixed;
            bottom: 24px;
            right: 24px;
            z-index: 120;
            display: flex;
            flex-direction: column;
            gap: 10px;
        }

        .toast {
            background: var(--primary);
            color: white;
            padding: 12px 18px;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 500;
            box-shadow: 0 10px 25px rgba(10, 37, 64, 0.2);
            display: flex;
            align-items: center;
            gap: 10px;
            animation: slideUp 0.25s ease forwards;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(16px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Footer */
        footer {
            margin-top: 32px;
            padding: 40px 0;
            border-top: 1px solid rgba(10, 37, 64, 0.06);
            color: var(--muted);
            font-size: 14px;
        }

        .muted {
            color: var(--muted);
        }

        @media (max-width: 1100px) {
            .categories { grid-template-columns: repeat(3, 1fr); }
            .products { grid-template-columns: repeat(3, 1fr); }
        }

        @media (max-width: 850px) {
            nav.main-nav { display: none; }
            .mobile-toggle { display: inline-block; }
            .products { grid-template-columns: repeat(2, 1fr); }
            .deal { flex-direction: column; }
            .deal img { width: 100%; height: 240px; }
            .modal-grid { grid-template-columns: 1fr; }
            .modal-grid img { height: 220px; }
        }

        @media (max-width: 560px) {
            .hero h1 { font-size: 30px; }
            .products { grid-template-columns: 1fr; }
            .categories { grid-template-columns: repeat(2, 1fr); }
            .testimonials { grid-template-columns: 1fr; }
            .search { min-width: 160px; }
        }
    </style>
</head>

<body>
    <header>
        <div class="container header-inner" role="banner">
            <div style="display:flex;align-items:center;gap:14px;">
                <button class="mobile-toggle" id="mobileToggle" aria-label="Open menu"><i class="fas fa-bars"></i></button>
                <a class="brand" href="#">
                    <span>Nexus<span class="accent">Shop</span></span>
                </a>
            </div>

            <nav class="main-nav" id="mainNav" aria-label="Primary navigation">
                <ul>
                    <li><a href="#"><i class="fas fa-home"></i> Home</a></li>
                    <li><a href="#cat-title"><i class="fas fa-th-large"></i> Categories</a></li>
                    <li><a href="#prod-title"><i class="fas fa-fire"></i> Trending</a></li>
                    <li><a href="#deals"><i class="fas fa-tag"></i> Deals</a></li>
                </ul>
            </nav>

            <div style="display:flex;align-items:center;gap:12px;">
                <div class="search" role="search" aria-label="Product search">
                    <input type="search" id="searchInput" placeholder="Search products..." aria-label="Search products" />
                    <button class="icon-btn" id="clearSearchBtn" style="display:none;width:24px;height:24px;font-size:12px;" aria-label="Clear search"><i class="fas fa-times"></i></button>
                    <i class="fas fa-search muted" style="font-size:14px;"></i>
                </div>

                <div class="header-actions">
                    <button class="icon-btn" id="wishlistHeaderBtn" title="Wishlist" aria-label="Wishlist">
                        <i class="far fa-heart"></i>
                        <span class="badge-count" id="wishCount" style="display:none;background:#fee2e2;color:var(--danger);">0</span>
                    </button>
                    <button class="icon-btn" id="cartBtn" title="View cart" aria-label="Cart">
                        <i class="fas fa-shopping-cart"></i>
                        <span class="badge-count" id="cartCount">0</span>
                    </button>
                </div>
            </div>
        </div>

        <!-- Mobile menu -->
        <div id="mobileMenu" style="display:none; background:var(--bg); border-top:1px solid rgba(10,37,64,0.06);">
            <div class="container" style="padding:12px 20px;">
                <nav aria-label="Mobile navigation">
                    <ul style="list-style:none;padding:0;margin:0;display:flex;flex-direction:column;gap:10px;">
                        <li><a href="#">Home</a></li>
                        <li><a href="#cat-title">Categories</a></li>
                        <li><a href="#prod-title">Trending</a></li>
                        <li><a href="#deals">Deals</a></li>
                    </ul>
                </nav>
            </div>
        </div>
    </header>

    <main>
        <!-- Hero -->
        <section class="hero" aria-label="Hero banner">
            <div class="container">
                <h1>Roshni's Collections — Premium Picks</h1>
                <p>Discover the latest trends in fashion, technology, and accessories — curated just for you. Enjoy limited-time deals and free shipping on selected items.</p>
                <div style="display:flex;gap:12px;justify-content:center;flex-wrap:wrap;">
                    <button class="btn btn-primary" id="shopNow">Shop Now <i class="fas fa-arrow-right"></i></button>
                    <button class="btn btn-ghost" id="exploreDeals">Explore Deals</button>
                </div>
            </div>
        </section>

        <!-- Categories -->
        <section class="section container" aria-labelledby="cat-title">
            <div class="title" id="cat-title">
                <h2>Shop by Category</h2>
                <p class="muted">Click a category below to filter products in real time.</p>
            </div>

            <div class="grid categories" id="categoriesGrid"></div>
        </section>

        <!-- Products -->
        <section class="section container" aria-labelledby="prod-title">
            <div class="title" id="prod-title">
                <h2>Trending Products</h2>
                <p class="muted">Click any product for a quick view or add straight to your cart.</p>
            </div>

            <div class="filter-bar">
                <div style="display:flex;align-items:center;gap:10px;">
                    <span id="resultsLabel" style="font-weight:600;font-size:14px;">Showing all 8 products</span>
                    <button id="resetFilterBtn" class="btn" style="display:none;padding:5px 12px;font-size:12px;background:var(--primary);color:white;">Reset Filter ×</button>
                </div>
                <div class="filter-controls">
                    <label for="sortSelect" class="muted" style="font-size:13px;">Sort by:</label>
                    <select id="sortSelect" class="sort-select">
                        <option value="featured">Featured</option>
                        <option value="price-asc">Price: Low to High</option>
                        <option value="price-desc">Price: High to Low</option>
                        <option value="rating">Top Rated</option>
                    </select>
                </div>
            </div>

            <div class="grid products" id="productsGrid" aria-live="polite"></div>
        </section>

        <!-- Deals -->
        <section id="deals" class="section container" aria-labelledby="deals-title">
            <div class="title" id="deals-title">
                <h2>Flash Sale</h2>
                <p class="muted">Limited-time offers — grab yours before the timer runs out!</p>
            </div>

            <div class="deal">
                <img src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=1200&q=80" alt="MacBook Air M2">
                <div class="content">
                    <span style="display:inline-block;width:fit-content;background:#fee2e2;color:var(--danger);font-weight:700;font-size:12px;padding:4px 10px;border-radius:6px;margin-bottom:8px;">DEAL OF THE DAY</span>
                    <h3 style="margin:0 0 6px;font-size:24px;font-family:Poppins,sans-serif;">MacBook Air M2</h3>
                    <p class="muted" style="margin:0;">Thin, light, and powerful — now with next-gen M2 performance.</p>

                    <div class="timer">
                        <div class="time-box">
                            <div id="dealDays">0</div>
                            <div style="font-size:11px;font-weight:400;opacity:.8">Days</div>
                        </div>
                        <div class="time-box">
                            <div id="dealHours">00</div>
                            <div style="font-size:11px;font-weight:400;opacity:.8">Hours</div>
                        </div>
                        <div class="time-box">
                            <div id="dealMinutes">00</div>
                            <div style="font-size:11px;font-weight:400;opacity:.8">Mins</div>
                        </div>
                        <div class="time-box">
                            <div id="dealSeconds">00</div>
                            <div style="font-size:11px;font-weight:400;opacity:.8">Secs</div>
                        </div>
                    </div>

                    <div style="display:flex;align-items:center;gap:12px;">
                        <div class="price">$999 <span class="old-price" style="font-size:16px">$1,199</span></div>
                        <div style="background:var(--danger);color:white;padding:4px 10px;border-radius:8px;font-weight:700;font-size:13px;">-17%</div>
                    </div>

                    <p style="margin:10px 0 18px;font-size:14px;">Only <strong id="stockLeft">12</strong> items left at this price!</p>
                    <div>
                        <button class="btn btn-primary" id="buyDeal"><i class="fas fa-bolt"></i> Claim Flash Deal</button>
                    </div>
                </div>
            </div>
        </section>

        <!-- Testimonials -->
        <section class="section container" aria-labelledby="test-title">
            <div class="title" id="test-title">
                <h2>What Our Customers Say</h2>
                <p class="muted">Real reviews from verified buyers.</p>
            </div>

            <div class="testimonials">
                <div class="testimonial">
                    <div class="rating">★★★★★</div>
                    <p>"Fast shipping and excellent customer support. The product exceeded my expectations!"</p>
                    <div style="display:flex;align-items:center;gap:12px;margin-top:14px;">
                        <img src="https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=80&q=80" alt="Ava Martin" style="width:42px;height:42px;border-radius:50%;object-fit:cover;">
                        <div>
                            <div style="font-weight:700;font-size:14px;">Ava Martin</div>
                            <div class="muted" style="font-size:12px;">Verified buyer</div>
                        </div>
                    </div>
                </div>

                <div class="testimonial">
                    <div class="rating">★★★★☆</div>
                    <p>"Great selection and the checkout drawer is super smooth. Will definitely shop again."</p>
                    <div style="display:flex;align-items:center;gap:12px;margin-top:14px;">
                        <img src="https://images.unsplash.com/photo-1546456073-6712f79251bb?auto=format&fit=crop&w=80&q=80" alt="Michael Lee" style="width:42px;height:42px;border-radius:50%;object-fit:cover;">
                        <div>
                            <div style="font-weight:700;font-size:14px;">Michael Lee</div>
                            <div class="muted" style="font-size:12px;">Frequent buyer</div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Newsletter -->
        <section class="section container" aria-labelledby="news-title">
            <div class="newsletter">
                <h3 id="news-title" style="font-family:Poppins,sans-serif;font-size:24px;margin:0 0 8px;">Stay in the loop</h3>
                <p style="margin:0 0 20px;opacity:0.9;">Subscribe to get exclusive offers & new arrivals</p>
                <form id="newsletterForm" style="display:flex;justify-content:center;gap:10px;flex-wrap:wrap;">
                    <input id="newsletterEmail" type="email" placeholder="Enter your email" aria-label="Email address" required>
                    <button type="submit" class="btn btn-primary">Subscribe</button>
                </form>
            </div>
        </section>
    </main>

    <footer>
        <div class="container" style="display:flex;flex-wrap:wrap;gap:28px;justify-content:space-between">
            <div style="max-width:340px">
                <div style="font-weight:700;font-size:18px;color:var(--primary);">NexusShop</div>
                <p class="muted" style="margin-top:8px">A modern interactive e-commerce storefront built with HTML, CSS & JavaScript.</p>
            </div>
            <div style="display:flex;gap:48px;flex-wrap:wrap">
                <div>
                    <div style="font-weight:700;margin-bottom:8px;color:var(--primary);">Company</div>
                    <div class="muted" style="line-height:1.9">About<br>Careers<br>Press</div>
                </div>
                <div>
                    <div style="font-weight:700;margin-bottom:8px;color:var(--primary);">Support</div>
                    <div class="muted" style="line-height:1.9">Help Center<br>Shipping & Returns<br>Contact</div>
                </div>
            </div>
        </div>
        <div style="text-align:center;margin-top:24px;font-size:13px">© <span id="year"></span> NexusShop. All rights reserved.</div>
    </footer>

    <!-- Backdrop Overlay -->
    <div class="overlay" id="overlay"></div>

    <!-- Slide-Over Cart Drawer -->
    <aside class="drawer" id="cartDrawer" aria-label="Shopping Cart">
        <div class="drawer-header">
            <h3 style="margin:0;font-family:Poppins,sans-serif;font-size:18px;">Your Cart (<span id="drawerCartCount">0</span>)</h3>
            <button class="icon-btn" id="closeCartBtn" aria-label="Close cart"><i class="fas fa-times"></i></button>
        </div>
        <div class="drawer-body" id="cartItemsContainer"></div>
        <div class="drawer-footer" id="cartFooter" style="display:none;">
            <div style="display:flex;justify-content:space-between;margin-bottom:14px;font-weight:700;font-size:17px;">
                <span>Subtotal</span>
                <span id="cartSubtotal">$0</span>
            </div>
            <button class="btn btn-primary" id="checkoutBtn" style="width:100%;">Proceed to Checkout</button>
        </div>
    </aside>

    <!-- Quick View Modal -->
    <div class="modal" id="quickViewModal" role="dialog" aria-modal="true">
        <button class="icon-btn" id="closeModalBtn" style="position:absolute;top:12px;right:12px;background:white;box-shadow:0 4px 12px rgba(0,0,0,0.1);z-index:2;" aria-label="Close modal"><i class="fas fa-times"></i></button>
        <div class="modal-grid" id="modalBody"></div>
    </div>

    <!-- Toast Container -->
    <div class="toast-container" id="toastContainer"></div>

    <script>
        const CATEGORIES = [
            { id: 'phones', name: 'Smartphones', icon: 'fa-mobile-alt' },
            { id: 'laptops', name: 'Laptops', icon: 'fa-laptop' },
            { id: 'clothing', name: 'Clothing', icon: 'fa-tshirt' },
            { id: 'gadgets', name: 'Gadgets', icon: 'fa-headphones' },
            { id: 'footwear', name: 'Footwear', icon: 'fa-shoe-prints' },
            { id: 'accessories', name: 'Accessories', icon: 'fa-watch' }
        ];

        const PRODUCTS = [
            { id: 1, title: 'iPhone 14 Pro Max', price: 1099, oldPrice: 1199, rating: 5, reviews: 128, badge: 'New', img: 'https://images.unsplash.com/photo-1601784551446-20c9e07cdbdb?auto=format&fit=crop&w=600&q=80', category: 'phones', desc: '6.7-inch Super Retina XDR display with ProMotion, A16 Bionic chip, and 48MP Main camera.' },
            { id: 2, title: 'MacBook Pro 14"', price: 1999, rating: 4, reviews: 86, img: 'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?auto=format&fit=crop&w=600&q=80', category: 'laptops', desc: 'Liquid Retina XDR display, blazing-fast Apple silicon, and all-day battery life for pros.' },
            { id: 3, title: 'Apple Watch Series 8', price: 349, oldPrice: 399, rating: 5, reviews: 214, badge: '-13%', img: 'https://images.unsplash.com/photo-1529374255404-311a2a4f1fd9?auto=format&fit=crop&w=600&q=80', category: 'accessories', desc: 'Advanced health sensors, temperature sensing, Crash Detection, and swimproof durability.' },
            { id: 4, title: 'Nike Air Max 270', price: 150, rating: 4, reviews: 53, img: 'https://images.unsplash.com/photo-1542272604-787c3835535d?auto=format&fit=crop&w=600&q=80', category: 'footwear', desc: 'Breathable mesh upper paired with Nike’s largest lifestyle Air heel unit for all-day comfort.' },
            { id: 5, title: 'Sony A7 IV Camera', price: 2499, rating: 5, reviews: 42, img: 'https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?auto=format&fit=crop&w=600&q=80', category: 'gadgets', desc: '33MP full-frame Exmor R CMOS sensor with 4K 60p video recording and real-time Eye AF.' },
            { id: 6, title: 'Chanel No. 5', price: 120, rating: 5, reviews: 189, img: 'https://images.unsplash.com/photo-1585386959984-a4155224a1ad?auto=format&fit=crop&w=600&q=80', category: 'accessories', desc: 'Timeless floral-aldehyde fragrance bottled in an iconic minimalist glass flacon.' },
            { id: 7, title: 'Travel Backpack', price: 79, oldPrice: 99, rating: 4, reviews: 67, img: 'https://images.unsplash.com/photo-1551232864-3f0890e580d9?auto=format&fit=crop&w=600&q=80', category: 'clothing', desc: 'Water-resistant commuter backpack with padded 16-inch laptop sleeve and hidden pockets.' },
            { id: 8, title: 'Sony WH-1000XM5', price: 399, rating: 5, reviews: 156, img: 'https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?auto=format&fit=crop&w=600&q=80', category: 'gadgets', desc: 'Industry-leading noise cancellation with 8 microphones, crystal-clear calls, and 30-hour battery.' },
            { id: 99, title: 'MacBook Air M2 (Flash Deal)', price: 999, oldPrice: 1199, rating: 5, reviews: 310, img: 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=600&q=80', category: 'laptops', desc: 'Strikingly thin design powered by the M2 chip with MagSafe charging.' }
        ];

        // State
        let cart = []; // { id, qty }
        let wishlist = new Set();
        let activeCategory = null;
        let searchQuery = '';
        let sortBy = 'featured';
        let dealStock = 12;

        // DOM Elements
        const categoriesGrid = document.getElementById('categoriesGrid');
        const productsGrid = document.getElementById('productsGrid');
        const searchInput = document.getElementById('searchInput');
        const clearSearchBtn = document.getElementById('clearSearchBtn');
        const resetFilterBtn = document.getElementById('resetFilterBtn');
        const resultsLabel = document.getElementById('resultsLabel');
        const sortSelect = document.getElementById('sortSelect');

        // Toast Helper
        function showToast(message, icon = 'fa-check-circle') {
            const container = document.getElementById('toastContainer');
            const toast = document.createElement('div');
            toast.className = 'toast';
            toast.innerHTML = `<i class="fas ${icon}" style="color:var(--accent)"></i> <span>${message}</span>`;
            container.appendChild(toast);
            setTimeout(() => {
                toast.style.opacity = '0';
                toast.style.transform = 'translateY(10px)';
                toast.style.transition = 'all 0.25s ease';
                setTimeout(() => toast.remove(), 250);
            }, 2600);
        }

        // Render Categories
        function renderCategories() {
            categoriesGrid.innerHTML = '';
            CATEGORIES.forEach(cat => {
                const el = document.createElement('div');
                el.className = `cat-card ${activeCategory === cat.id ? 'active' : ''}`;
                el.innerHTML = `
                    <div class="icon"><i class="fas ${cat.icon}"></i></div>
                    <h4>${cat.name}</h4>
                    <div class="muted" style="font-size:12px;margin-top:4px">Browse items</div>
                `;
                el.addEventListener('click', () => {
                    activeCategory = activeCategory === cat.id ? null : cat.id;
                    renderCategories();
                    updateProductView();
                    document.getElementById('prod-title').scrollIntoView({ behavior: 'smooth', block: 'start' });
                });
                categoriesGrid.appendChild(el);
            });
        }

        // Filter & Sort Products
        function updateProductView() {
            let list = PRODUCTS.filter(p => p.id !== 99);

            if (activeCategory) {
                list = list.filter(p => p.category === activeCategory);
            }
            if (searchQuery) {
                const q = searchQuery.toLowerCase();
                list = list.filter(p => p.title.toLowerCase().includes(q) || p.category.toLowerCase().includes(q));
            }

            if (sortBy === 'price-asc') list.sort((a, b) => a.price - b.price);
            if (sortBy === 'price-desc') list.sort((a, b) => b.price - a.price);
            if (sortBy === 'rating') list.sort((a, b) => b.rating - a.rating || b.reviews - a.reviews);

            const hasFilter = Boolean(activeCategory || searchQuery);
            resetFilterBtn.style.display = hasFilter ? 'inline-flex' : 'none';
            resultsLabel.textContent = list.length === 0
                ? 'No matching products found'
                : `Showing ${list.length} product${list.length > 1 ? 's' : ''}${activeCategory ? ` in ${activeCategory}` : ''}`;

            renderProducts(list);
        }

        // Render Products
        function renderProducts(list) {
            productsGrid.innerHTML = '';
            if (list.length === 0) {
                productsGrid.innerHTML = `
                    <div style="grid-column:1/-1;text-align:center;padding:40px;background:var(--surface);border-radius:14px;">
                        <p class="muted" style="margin:0 0 12px;">No products matched your current filter.</p>
                        <button class="btn btn-primary" onclick="resetAllFilters()">Show All Products</button>
                    </div>`;
                return;
            }

            list.forEach(p => {
                const isWished = wishlist.has(p.id);
                const el = document.createElement('article');
                el.className = 'product';
                el.innerHTML = `
                    ${p.badge ? `<div style="position:absolute;top:12px;left:12px;z-index:2;"><span style="background:${p.badge.startsWith('-') ? 'var(--danger)' : 'var(--success)'};color:white;padding:4px 9px;border-radius:8px;font-weight:700;font-size:11px">${p.badge}</span></div>` : ''}
                    <div class="product-img-wrap" data-quick="${p.id}">
                        <img src="${p.img}" alt="${p.title}">
                        <div class="quick-view-hint"><i class="fas fa-eye"></i> Quick View</div>
                    </div>
                    <div class="product-body">
                        <div class="muted" style="font-size:12px;text-transform:uppercase;letter-spacing:0.04em;">${p.category}</div>
                        <h5 data-quick="${p.id}">${p.title}</h5>
                        <div class="price-row">
                            <div>
                                <span class="price">$${p.price.toLocaleString()}</span>
                                ${p.oldPrice ? `<span class="old-price">$${p.oldPrice.toLocaleString()}</span>` : ''}
                            </div>
                            <div class="rating">${'★'.repeat(p.rating)} <span class="muted">(${p.reviews})</span></div>
                        </div>
                    </div>
                    <div class="product-footer">
                        <button class="add-btn" data-id="${p.id}"><i class="fas fa-cart-plus"></i> Add to Cart</button>
                        <button class="wish-btn ${isWished ? 'active' : ''}" data-wish="${p.id}" aria-label="Toggle wishlist">
                            <i class="${isWished ? 'fas' : 'far'} fa-heart"></i>
                        </button>
                    </div>
                `;
                productsGrid.appendChild(el);
            });

            // Bind Add to Cart
            productsGrid.querySelectorAll('.add-btn').forEach(btn => {
                btn.addEventListener('click', () => {
                    addToCart(Number(btn.dataset.id));
                    btn.classList.add('added');
                    btn.innerHTML = '<i class="fas fa-check"></i> Added';
                    setTimeout(() => {
                        btn.classList.remove('added');
                        btn.innerHTML = '<i class="fas fa-cart-plus"></i> Add to Cart';
                    }, 1000);
                });
            });

            // Bind Wishlist
            productsGrid.querySelectorAll('.wish-btn').forEach(btn => {
                btn.addEventListener('click', () => toggleWishlist(Number(btn.dataset.wish)));
            });

            // Bind Quick View
            productsGrid.querySelectorAll('[data-quick]').forEach(el => {
                el.addEventListener('click', () => openQuickView(Number(el.dataset.quick)));
            });
        }

        function resetAllFilters() {
            activeCategory = null;
            searchQuery = '';
            searchInput.value = '';
            clearSearchBtn.style.display = 'none';
            sortSelect.value = 'featured';
            sortBy = 'featured';
            renderCategories();
            updateProductView();
        }

        // Wishlist Logic
        function toggleWishlist(id) {
            const p = PRODUCTS.find(x => x.id === id);
            if (!p) return;
            if (wishlist.has(id)) {
                wishlist.delete(id);
                showToast(`Removed ${p.title} from wishlist`, 'fa-heart-broken');
            } else {
                wishlist.add(id);
                showToast(`Saved ${p.title} to wishlist`, 'fa-heart');
            }
            const wishBadge = document.getElementById('wishCount');
            wishBadge.textContent = wishlist.size;
            wishBadge.style.display = wishlist.size > 0 ? 'inline-grid' : 'none';
            updateProductView();
        }

        // Cart Logic
        function addToCart(id) {
            const p = PRODUCTS.find(x => x.id === id);
            if (!p) return;
            const existing = cart.find(item => item.id === id);
            if (existing) {
                existing.qty += 1;
            } else {
                cart.push({ id, qty: 1 });
            }
            updateCartUI();
            showToast(`${p.title} added to cart`);
        }

        function changeQty(id, delta) {
            const idx = cart.findIndex(item => item.id === id);
            if (idx === -1) return;
            cart[idx].qty += delta;
            if (cart[idx].qty <= 0) cart.splice(idx, 1);
            updateCartUI();
        }

        function updateCartUI() {
            const totalItems = cart.reduce((sum, item) => sum + item.qty, 0);
            const countEl = document.getElementById('cartCount');
            countEl.textContent = totalItems;
            countEl.classList.remove('bump');
            void countEl.offsetWidth;
            countEl.classList.add('bump');

            document.getElementById('drawerCartCount').textContent = totalItems;
            const container = document.getElementById('cartItemsContainer');
            const footer = document.getElementById('cartFooter');

            if (cart.length === 0) {
                container.innerHTML = `
                    <div style="text-align:center;margin:auto;padding:24px;">
                        <i class="fas fa-shopping-bag muted" style="font-size:40px;margin-bottom:12px;opacity:0.4;"></i>
                        <p class="muted">Your shopping cart is empty.</p>
                    </div>`;
                footer.style.display = 'none';
                return;
            }

            footer.style.display = 'block';
            let subtotal = 0;
            container.innerHTML = cart.map(item => {
                const p = PRODUCTS.find(x => x.id === item.id);
                subtotal += p.price * item.qty;
                return `
                    <div class="cart-item">
                        <img src="${p.img}" alt="${p.title}">
                        <div style="flex:1;">
                            <div style="font-weight:600;font-size:14px;">${p.title}</div>
                            <div class="muted" style="font-size:13px;">$${p.price.toLocaleString()} each</div>
                            <div class="qty-controls">
                                <button class="qty-btn" onclick="changeQty(${p.id}, -1)">−</button>
                                <span style="font-size:13px;font-weight:600;min-width:18px;text-align:center;">${item.qty}</span>
                                <button class="qty-btn" onclick="changeQty(${p.id}, 1)">+</button>
                            </div>
                        </div>
                        <div style="font-weight:700;">$${(p.price * item.qty).toLocaleString()}</div>
                    </div>
                `;
            }).join('');

            document.getElementById('cartSubtotal').textContent = `$${subtotal.toLocaleString()}`;
        }

        // Drawer & Modal Controls
        const overlay = document.getElementById('overlay');
        const cartDrawer = document.getElementById('cartDrawer');
        const quickViewModal = document.getElementById('quickViewModal');

        function closeAllOverlays() {
            overlay.classList.remove('open');
            cartDrawer.classList.remove('open');
            quickViewModal.classList.remove('open');
        }

        document.getElementById('cartBtn').addEventListener('click', () => {
            overlay.classList.add('open');
            cartDrawer.classList.add('open');
        });

        document.getElementById('closeCartBtn').addEventListener('click', closeAllOverlays);
        document.getElementById('closeModalBtn').addEventListener('click', closeAllOverlays);
        overlay.addEventListener('click', closeAllOverlays);

        function openQuickView(id) {
            const p = PRODUCTS.find(x => x.id === id);
            if (!p) return;
            document.getElementById('modalBody').innerHTML = `
                <img src="${p.img}" alt="${p.title}">
                <div class="modal-content">
                    <div>
                        <span class="muted" style="font-size:12px;text-transform:uppercase;font-weight:600;">${p.category}</span>
                        <h3 style="margin:6px 0 10px;font-family:Poppins,sans-serif;font-size:22px;">${p.title}</h3>
                        <div class="rating" style="margin-bottom:12px;">${'★'.repeat(p.rating)} <span class="muted">(${p.reviews} reviews)</span></div>
                        <p class="muted" style="font-size:14px;line-height:1.6;">${p.desc}</p>
                    </div>
                    <div style="margin-top:20px;">
                        <div style="margin-bottom:14px;">
                            <span class="price" style="font-size:24px;">$${p.price.toLocaleString()}</span>
                            ${p.oldPrice ? `<span class="old-price">$${p.oldPrice.toLocaleString()}</span>` : ''}
                        </div>
                        <button class="btn btn-primary" style="width:100%;" onclick="addToCart(${p.id}); closeAllOverlays();">
                            <i class="fas fa-cart-plus"></i> Add to Cart
                        </button>
                    </div>
                </div>
            `;
            overlay.classList.add('open');
            quickViewModal.classList.add('open');
        }

        // Event Listeners
        searchInput.addEventListener('input', (e) => {
            searchQuery = e.target.value.trim();
            clearSearchBtn.style.display = searchQuery ? 'inline-grid' : 'none';
            updateProductView();
        });

        clearSearchBtn.addEventListener('click', () => {
            searchQuery = '';
            searchInput.value = '';
            clearSearchBtn.style.display = 'none';
            updateProductView();
        });

        resetFilterBtn.addEventListener('click', resetAllFilters);

        sortSelect.addEventListener('change', (e) => {
            sortBy = e.target.value;
            updateProductView();
        });

        document.getElementById('mobileToggle').addEventListener('click', () => {
            const menu = document.getElementById('mobileMenu');
            menu.style.display = menu.style.display === 'block' ? 'none' : 'block';
        });

        document.getElementById('shopNow').addEventListener('click', () => {
            document.getElementById('prod-title').scrollIntoView({ behavior: 'smooth' });
        });

        document.getElementById('exploreDeals').addEventListener('click', () => {
            document.getElementById('deals').scrollIntoView({ behavior: 'smooth' });
        });

        document.getElementById('buyDeal').addEventListener('click', () => {
            if (dealStock > 0) {
                dealStock--;
                document.getElementById('stockLeft').textContent = dealStock;
                addToCart(99);
            } else {
                showToast('Flash deal sold out!', 'fa-exclamation-circle');
            }
        });

        document.getElementById('checkoutBtn').addEventListener('click', () => {
            cart = [];
            updateCartUI();
            closeAllOverlays();
            showToast('Order placed! Thank you for shopping with NexusShop.', 'fa-check-circle');
        });

        document.getElementById('newsletterForm').addEventListener('submit', (e) => {
            e.preventDefault();
            document.getElementById('newsletterEmail').value = '';
            showToast('Subscribed! Check your inbox for 10% off.', 'fa-envelope-open-text');
        });

        // Countdown Timer
        (function setupDealTimer() {
            const target = new Date(Date.now() + (24 * 60 + 36) * 60 * 1000);
            function tick() {
                const diff = Math.max(0, target - new Date());
                document.getElementById('dealDays').textContent = Math.floor(diff / 86400000);
                document.getElementById('dealHours').textContent = String(Math.floor((diff % 86400000) / 3600000)).padStart(2, '0');
                document.getElementById('dealMinutes').textContent = String(Math.floor((diff % 3600000) / 60000)).padStart(2, '0');
                document.getElementById('dealSeconds').textContent = String(Math.floor((diff % 60000) / 1000)).padStart(2, '0');
            }
            tick();
            setInterval(tick, 1000);
        })();

        // Init
        renderCategories();
        updateProductView();
        updateCartUI();
        document.getElementById('year').textContent = new Date().getFullYear();
    </script>
</body>

</html>
