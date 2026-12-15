<!doctype html>
<html lang="en">

<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <title>NexusShop — Next-Gen Tech & Lifestyle</title>

    <!-- Fonts & Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700&family=Space+Grotesk:wght@600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" crossorigin="anonymous">

    <style>
        :root {
            --bg: #090b10;
            --surface: #121620;
            --surface-hover: #191f2e;
            --border: rgba(255, 255, 255, 0.08);
            --border-glow: rgba(124, 58, 237, 0.45);
            --text: #f8fafc;
            --muted: #94a3b8;
            --accent-1: #7c3aed;
            --accent-2: #06b6d4;
            --gradient: linear-gradient(135deg, #7c3aed 0%, #06b6d4 100%);
            --success: #10b981;
            --danger: #f43f5e;
            --radius: 16px;
            --container: 1240px;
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
            font-family: 'Plus Jakarta Sans', system-ui, -apple-system, sans-serif;
            color: var(--text);
            background-color: var(--bg);
            background-image:
                radial-gradient(circle at 15% 10%, rgba(124, 58, 237, 0.14), transparent 35%),
                radial-gradient(circle at 85% 30%, rgba(6, 182, 212, 0.1), transparent 35%);
            -webkit-font-smoothing: antialiased;
            line-height: 1.5;
            overflow-x: hidden;
        }

        h1, h2, h3, h4, .brand {
            font-family: 'Space Grotesk', sans-serif;
        }

        a {
            color: inherit;
            text-decoration: none;
        }

        .container {
            width: 100%;
            max-width: var(--container);
            margin: 0 auto;
            padding: 0 24px;
        }

        /* Top Announcement Bar */
        .top-bar {
            background: var(--gradient);
            color: #ffffff;
            text-align: center;
            font-size: 12px;
            font-weight: 600;
            letter-spacing: 0.04em;
            padding: 7px 12px;
            text-transform: uppercase;
        }

        /* Glass Header */
        header {
            position: sticky;
            top: 0;
            z-index: 40;
            background: rgba(9, 11, 16, 0.78);
            border-bottom: 1px solid var(--border);
            backdrop-filter: blur(16px);
        }

        .header-inner {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            padding: 16px 0;
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 10px;
            font-weight: 700;
            font-size: 24px;
            letter-spacing: -0.03em;
        }

        .brand-logo {
            width: 34px;
            height: 34px;
            border-radius: 10px;
            background: var(--gradient);
            display: grid;
            place-items: center;
            font-size: 16px;
            color: white;
            box-shadow: 0 0 20px rgba(124, 58, 237, 0.5);
        }

        .brand .accent {
            background: var(--gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        nav.main-nav ul {
            display: flex;
            gap: 4px;
            list-style: none;
            margin: 0;
            padding: 4px;
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 999px;
        }

        nav.main-nav li a {
            display: flex;
            gap: 7px;
            align-items: center;
            padding: 7px 16px;
            border-radius: 999px;
            font-weight: 500;
            font-size: 13px;
            color: var(--muted);
            transition: var(--transition);
        }

        nav.main-nav li a:hover {
            background: rgba(255, 255, 255, 0.08);
            color: var(--text);
        }

        .search {
            display: flex;
            align-items: center;
            gap: 8px;
            background: var(--surface);
            padding: 9px 16px;
            border-radius: 999px;
            min-width: 240px;
            border: 1px solid var(--border);
            transition: var(--transition);
        }

        .search:focus-within {
            border-color: var(--accent-2);
            box-shadow: 0 0 0 3px rgba(6, 182, 212, 0.15);
        }

        .search input {
            border: 0;
            background: transparent;
            outline: none;
            width: 100%;
            font-size: 13px;
            color: var(--text);
        }

        .search input::placeholder {
            color: var(--muted);
        }

        .icon-btn {
            position: relative;
            background: var(--surface);
            border: 1px solid var(--border);
            cursor: pointer;
            color: var(--text);
            font-size: 15px;
            width: 40px;
            height: 40px;
            border-radius: 12px;
            display: inline-grid;
            place-items: center;
            transition: var(--transition);
        }

        .icon-btn:hover {
            background: var(--surface-hover);
            border-color: rgba(255, 255, 255, 0.2);
            transform: translateY(-2px);
        }

        .header-actions {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .badge-count {
            position: absolute;
            top: -5px;
            right: -5px;
            background: var(--gradient);
            color: white;
            font-size: 11px;
            font-weight: 700;
            min-width: 19px;
            height: 19px;
            padding: 0 5px;
            border-radius: 999px;
            display: inline-grid;
            place-items: center;
            box-shadow: 0 4px 10px rgba(124, 58, 237, 0.4);
            transition: transform 0.2s cubic-bezier(0.34, 1.56, 0.64, 1);
        }

        .badge-count.bump {
            transform: scale(1.35);
        }

        .mobile-toggle {
            display: none;
            border: 1px solid var(--border);
            background: var(--surface);
            width: 40px;
            height: 40px;
            border-radius: 10px;
            font-size: 18px;
            cursor: pointer;
            color: var(--text);
        }

        /* Asymmetric Split Hero */
        .hero {
            padding: 56px 0 36px;
        }

        .hero-grid {
            display: grid;
            grid-template-columns: 1.15fr 0.85fr;
            gap: 40px;
            align-items: center;
            background: linear-gradient(145deg, rgba(18, 22, 32, 0.9), rgba(18, 22, 32, 0.4));
            border: 1px solid var(--border);
            border-radius: 28px;
            padding: 48px;
            position: relative;
            overflow: hidden;
        }

        .hero-grid::before {
            content: '';
            position: absolute;
            top: -40%;
            right: -10%;
            width: 420px;
            height: 420px;
            background: radial-gradient(circle, rgba(124, 58, 237, 0.28), transparent 70%);
            pointer-events: none;
        }

        .hero-pill {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: rgba(124, 58, 237, 0.16);
            border: 1px solid rgba(124, 58, 237, 0.35);
            color: #c4b5fd;
            padding: 6px 14px;
            border-radius: 999px;
            font-size: 12px;
            font-weight: 600;
            margin-bottom: 20px;
        }

        .hero h1 {
            font-size: 48px;
            line-height: 1.12;
            margin: 0 0 18px;
            letter-spacing: -0.03em;
        }

        .hero h1 span {
            background: var(--gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .hero p {
            color: var(--muted);
            font-size: 16px;
            margin: 0 0 30px;
            max-width: 520px;
        }

        .hero-visual {
            position: relative;
            border-radius: 20px;
            overflow: hidden;
            border: 1px solid rgba(255, 255, 255, 0.12);
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.5);
        }

        .hero-visual img {
            width: 100%;
            height: 360px;
            object-fit: cover;
            display: block;
        }

        .hero-floating-card {
            position: absolute;
            bottom: 16px;
            left: 16px;
            right: 16px;
            background: rgba(9, 11, 16, 0.82);
            backdrop-filter: blur(12px);
            border: 1px solid var(--border);
            padding: 14px 18px;
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            padding: 13px 24px;
            border-radius: 12px;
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
            background: var(--gradient);
            color: #ffffff;
            box-shadow: 0 8px 24px rgba(124, 58, 237, 0.35);
        }

        .btn-primary:hover {
            filter: brightness(1.1);
            transform: translateY(-2px);
            box-shadow: 0 12px 28px rgba(6, 182, 212, 0.4);
        }

        .btn-ghost {
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid var(--border);
            color: var(--text);
        }

        .btn-ghost:hover {
            background: rgba(255, 255, 255, 0.1);
            border-color: rgba(255, 255, 255, 0.25);
        }

        /* Sections */
        .section {
            padding: 44px 0;
        }

        .section-header {
            display: flex;
            align-items: flex-end;
            justify-content: space-between;
            margin-bottom: 24px;
            gap: 16px;
            flex-wrap: wrap;
        }

        .section-header h2 {
            font-size: 28px;
            margin: 0 0 4px;
            letter-spacing: -0.02em;
        }

        /* Horizontal Interactive Category Pills */
        .categories {
            display: grid;
            grid-template-columns: repeat(6, 1fr);
            gap: 14px;
        }

        .cat-card {
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 14px;
            padding: 16px 14px;
            display: flex;
            align-items: center;
            gap: 12px;
            cursor: pointer;
            transition: var(--transition);
        }

        .cat-card:hover {
            background: var(--surface-hover);
            border-color: rgba(255, 255, 255, 0.2);
            transform: translateY(-3px);
        }

        .cat-card.active {
            background: linear-gradient(135deg, rgba(124, 58, 237, 0.25), rgba(6, 182, 212, 0.2));
            border-color: var(--accent-2);
            box-shadow: 0 8px 24px rgba(6, 182, 212, 0.18);
        }

        .cat-card .icon {
            width: 38px;
            height: 38px;
            border-radius: 10px;
            background: rgba(255, 255, 255, 0.05);
            display: grid;
            place-items: center;
            font-size: 16px;
            color: var(--accent-2);
            flex-shrink: 0;
        }

        .cat-card.active .icon {
            background: var(--gradient);
            color: white;
        }

        .cat-card h4 {
            margin: 0;
            font-size: 14px;
            font-weight: 600;
        }

        /* Filter Bar */
        .filter-bar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 12px;
            margin-bottom: 24px;
            padding: 12px 18px;
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 14px;
        }

        select.sort-select {
            padding: 8px 14px;
            border-radius: 10px;
            border: 1px solid var(--border);
            background: var(--bg);
            font-family: inherit;
            font-size: 13px;
            color: var(--text);
            cursor: pointer;
            outline: none;
        }

        /* Product Cards */
        .products {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 22px;
        }

        .product {
            position: relative;
            background: var(--surface);
            border: 1px solid var(--border);
            border-radius: 18px;
            overflow: hidden;
            display: flex;
            flex-direction: column;
            transition: var(--transition);
        }

        .product:hover {
            transform: translateY(-6px);
            border-color: var(--border-glow);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.45);
        }

        .product-img-wrap {
            position: relative;
            overflow: hidden;
            cursor: pointer;
            background: #0d1017;
        }

        .product img {
            width: 100%;
            height: 215px;
            object-fit: cover;
            display: block;
            transition: transform 0.45s ease;
        }

        .product:hover img {
            transform: scale(1.07);
        }

        .quick-view-hint {
            position: absolute;
            bottom: 12px;
            left: 50%;
            transform: translateX(-50%) translateY(8px);
            background: rgba(9, 11, 16, 0.85);
            backdrop-filter: blur(8px);
            border: 1px solid rgba(255, 255, 255, 0.15);
            color: white;
            font-size: 12px;
            font-weight: 600;
            padding: 6px 14px;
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
            padding: 16px 18px 8px;
            display: flex;
            flex-direction: column;
            gap: 6px;
            flex: 1;
        }

        .product h5 {
            margin: 0;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: color 0.2s;
        }

        .product h5:hover {
            color: var(--accent-2);
        }

        .price-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-top: auto;
            padding-top: 10px;
        }

        .price {
            font-family: 'Space Grotesk', sans-serif;
            font-weight: 700;
            font-size: 19px;
            color: #ffffff;
        }

        .old-price {
            color: var(--muted);
            text-decoration: line-through;
            font-size: 13px;
            margin-left: 6px;
        }

        .rating {
            color: #fbbf24;
            font-size: 12px;
        }

        .product-footer {
            padding: 12px 18px 18px;
            display: flex;
            gap: 8px;
        }

        .add-btn {
            flex: 1;
            background: rgba(255, 255, 255, 0.08);
            border: 1px solid rgba(255, 255, 255, 0.1);
            color: white;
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
            background: var(--gradient);
            border-color: transparent;
        }

        .add-btn.added {
            background: var(--success);
            border-color: transparent;
        }

        .wish-btn {
            background: rgba(255, 255, 255, 0.04);
            border: 1px solid var(--border);
            width: 42px;
            border-radius: 10px;
            cursor: pointer;
            color: var(--muted);
            transition: var(--transition);
            display: inline-grid;
            place-items: center;
        }

        .wish-btn:hover, .wish-btn.active {
            background: rgba(244, 63, 94, 0.15);
            color: var(--danger);
            border-color: rgba(244, 63, 94, 0.4);
        }

        /* Neon Bento Flash Deal */
        .deal {
            display: grid;
            grid-template-columns: 1fr 1fr;
            background: linear-gradient(135deg, #131726 0%, #0d111a 100%);
            border-radius: 24px;
            overflow: hidden;
            border: 1px solid rgba(124, 58, 237, 0.4);
            box-shadow: 0 20px 50px rgba(124, 58, 237, 0.12);
        }

        .deal img {
            width: 100%;
            height: 100%;
            min-height: 360px;
            object-fit: cover;
            display: block;
        }

        .deal .content {
            padding: 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .timer {
            display: flex;
            gap: 12px;
            margin: 22px 0;
        }

        .time-box {
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid var(--border);
            color: white;
            padding: 12px 16px;
            border-radius: 12px;
            min-width: 72px;
            text-align: center;
            font-family: 'Space Grotesk', sans-serif;
            font-weight: 700;
            font-size: 20px;
        }

        /* Testimonials */
        .testimonials {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 22px;
        }

        .testimonial {
            background: var(--surface);
            padding: 26px;
            border-radius: 18px;
            border: 1px solid var(--border);
        }

        /* Newsletter */
        .newsletter {
            background: linear-gradient(135deg, rgba(124, 58, 237, 0.22), rgba(6, 182, 212, 0.22));
            border: 1px solid rgba(255, 255, 255, 0.14);
            border-radius: 24px;
            padding: 48px 24px;
            text-align: center;
        }

        .newsletter input {
            padding: 13px 18px;
            border-radius: 12px;
            border: 1px solid var(--border);
            background: var(--bg);
            color: var(--text);
            width: 320px;
            max-width: 100%;
            outline: none;
            font-size: 14px;
        }

        /* Slide-Over Drawer & Modal */
        .overlay {
            position: fixed;
            inset: 0;
            background: rgba(0, 0, 0, 0.7);
            backdrop-filter: blur(6px);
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
            width: 410px;
            max-width: 92vw;
            height: 100vh;
            background: #0e121b;
            border-left: 1px solid var(--border);
            z-index: 100;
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
            border-bottom: 1px solid var(--border);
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
            border-bottom: 1px solid var(--border);
        }

        .cart-item img {
            width: 64px;
            height: 64px;
            border-radius: 12px;
            object-fit: cover;
        }

        .qty-controls {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            background: var(--surface);
            border: 1px solid var(--border);
            padding: 4px 8px;
            border-radius: 8px;
            margin-top: 6px;
        }

        .qty-btn {
            border: 0;
            background: rgba(255, 255, 255, 0.08);
            width: 24px;
            height: 24px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 700;
            color: var(--text);
        }

        .drawer-footer {
            padding: 20px 24px;
            border-top: 1px solid var(--border);
            background: var(--surface);
        }

        /* Quick View Modal */
        .modal {
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -45%) scale(0.95);
            width: 700px;
            max-width: 92vw;
            background: #121620;
            border: 1px solid rgba(255, 255, 255, 0.14);
            border-radius: 22px;
            z-index: 100;
            overflow: hidden;
            box-shadow: 0 30px 70px rgba(0, 0, 0, 0.75);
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
            min-height: 320px;
            object-fit: cover;
        }

        .modal-content {
            padding: 30px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        /* Toast */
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
            background: #181e2c;
            border: 1px solid var(--accent-2);
            color: white;
            padding: 12px 18px;
            border-radius: 12px;
            font-size: 13px;
            font-weight: 500;
            box-shadow: 0 12px 30px rgba(0, 0, 0, 0.5);
            display: flex;
            align-items: center;
            gap: 10px;
            animation: slideUp 0.25s ease forwards;
        }

        @keyframes slideUp {
            from { opacity: 0; transform: translateY(16px); }
            to { opacity: 1; transform: translateY(0); }
        }

        footer {
            margin-top: 32px;
            padding: 44px 0;
            border-top: 1px solid var(--border);
            color: var(--muted);
            font-size: 14px;
        }

        .muted {
            color: var(--muted);
        }

        @media (max-width: 1100px) {
            .categories { grid-template-columns: repeat(3, 1fr); }
            .products { grid-template-columns: repeat(3, 1fr); }
            .hero-grid { grid-template-columns: 1fr; padding: 32px; }
        }

        @media (max-width: 850px) {
            nav.main-nav { display: none; }
            .mobile-toggle { display: inline-grid; place-items: center; }
            .products { grid-template-columns: repeat(2, 1fr); }
            .deal { grid-template-columns: 1fr; }
            .modal-grid { grid-template-columns: 1fr; }
            .modal-grid img { height: 220px; }
        }

        @media (max-width: 560px) {
            .hero h1 { font-size: 34px; }
            .products { grid-template-columns: 1fr; }
            .categories { grid-template-columns: repeat(2, 1fr); }
            .testimonials { grid-template-columns: 1fr; }
            .search { min-width: 150px; }
        }
    </style>
</head>

<body>
    <div class="top-bar">⚡ Free Express Shipping on Orders Over $150 • Roshni's Exclusive Drop</div>

    <header>
        <div class="container header-inner" role="banner">
            <div style="display:flex;align-items:center;gap:12px;">
                <button class="mobile-toggle" id="mobileToggle" aria-label="Open menu"><i class="fas fa-bars"></i></button>
                <a class="brand" href="#">
                    <span class="brand-logo"><i class="fas fa-bolt"></i></span>
                    <span>Nexus<span class="accent">Shop</span></span>
                </a>
            </div>

            <nav class="main-nav" aria-label="Primary navigation">
                <ul>
                    <li><a href="#">Home</a></li>
                    <li><a href="#cat-title">Categories</a></li>
                    <li><a href="#prod-title">Trending</a></li>
                    <li><a href="#deals">Flash Deals</a></li>
                </ul>
            </nav>

            <div style="display:flex;align-items:center;gap:10px;">
                <div class="search" role="search">
                    <i class="fas fa-search muted" style="font-size:13px;"></i>
                    <input type="search" id="searchInput" placeholder="Search gear..." aria-label="Search products" />
                    <button id="clearSearchBtn" style="display:none;background:none;border:0;color:var(--muted);cursor:pointer;" aria-label="Clear search"><i class="fas fa-times"></i></button>
                </div>

                <div class="header-actions">
                    <button class="icon-btn" id="wishlistHeaderBtn" title="Wishlist" aria-label="Wishlist">
                        <i class="far fa-heart"></i>
                        <span class="badge-count" id="wishCount" style="display:none;background:var(--danger);">0</span>
                    </button>
                    <button class="icon-btn" id="cartBtn" title="View cart" aria-label="Cart">
                        <i class="fas fa-shopping-bag"></i>
                        <span class="badge-count" id="cartCount">0</span>
                    </button>
                </div>
            </div>
        </div>

        <div id="mobileMenu" style="display:none; background:var(--surface); border-top:1px solid var(--border);">
            <div class="container" style="padding:14px 24px;">
                <ul style="list-style:none;padding:0;margin:0;display:flex;flex-direction:column;gap:12px;">
                    <li><a href="#">Home</a></li>
                    <li><a href="#cat-title">Categories</a></li>
                    <li><a href="#prod-title">Trending</a></li>
                    <li><a href="#deals">Flash Deals</a></li>
                </ul>
            </div>
        </div>
    </header>

    <main>
        <!-- Split Hero -->
        <section class="hero">
            <div class="container">
                <div class="hero-grid">
                    <div>
                        <div class="hero-pill"><i class="fas fa-sparkles"></i> Roshni's 2026 Curated Drop</div>
                        <h1>Next-Gen Gear for <span>Modern Creators.</span></h1>
                        <p>Explore flagship tech, studio audio, and minimalist everyday carry engineered for performance and style.</p>
                        <div style="display:flex;gap:14px;flex-wrap:wrap;">
                            <button class="btn btn-primary" id="shopNow">Explore Collection <i class="fas fa-arrow-right"></i></button>
                            <button class="btn btn-ghost" id="exploreDeals">View Flash Sale</button>
                        </div>
                    </div>

                    <div class="hero-visual">
                        <img src="https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?auto=format&fit=crop&w=1000&q=80" alt="Curated Tech & Fashion">
                        <div class="hero-floating-card">
                            <div>
                                <div style="font-size:11px;color:var(--accent-2);font-weight:700;text-transform:uppercase;">Featured Bundle</div>
                                <div style="font-weight:600;font-size:14px;">Creator Studio Kit</div>
                            </div>
                            <span style="background:rgba(16,185,129,0.18);color:var(--success);padding:4px 10px;border-radius:8px;font-size:12px;font-weight:700;">In Stock</span>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Categories -->
        <section class="section container" id="cat-title">
            <div class="section-header">
                <div>
                    <h2>Browse Categories</h2>
                    <p class="muted" style="margin:0;font-size:14px;">Select a department to filter the catalog instantly.</p>
                </div>
            </div>
            <div class="categories" id="categoriesGrid"></div>
        </section>

        <!-- Products -->
        <section class="section container" id="prod-title">
            <div class="section-header">
                <div>
                    <h2>Trending Drops</h2>
                    <p class="muted" style="margin:0;font-size:14px;">Hover any item for Quick View or save to your wishlist.</p>
                </div>
            </div>

            <div class="filter-bar">
                <div style="display:flex;align-items:center;gap:12px;">
                    <span id="resultsLabel" style="font-weight:600;font-size:13px;">Showing all 8 products</span>
                    <button id="resetFilterBtn" class="btn btn-primary" style="display:none;padding:5px 12px;font-size:12px;border-radius:8px;">Clear Filter ×</button>
                </div>
                <div style="display:flex;align-items:center;gap:10px;">
                    <label for="sortSelect" class="muted" style="font-size:13px;">Sort:</label>
                    <select id="sortSelect" class="sort-select">
                        <option value="featured">Featured</option>
                        <option value="price-asc">Price: Low to High</option>
                        <option value="price-desc">Price: High to Low</option>
                        <option value="rating">Highest Rated</option>
                    </select>
                </div>
            </div>

            <div class="products" id="productsGrid" aria-live="polite"></div>
        </section>

        <!-- Flash Deal -->
        <section id="deals" class="section container">
            <div class="deal">
                <img src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=1200&q=80" alt="MacBook Air M2">
                <div class="content">
                    <span style="display:inline-block;width:fit-content;background:rgba(244,63,94,0.16);border:1px solid rgba(244,63,94,0.4);color:var(--danger);font-weight:700;font-size:11px;padding:4px 12px;border-radius:999px;margin-bottom:12px;letter-spacing:0.05em;">LIMITED FLASH DROP</span>
                    <h3 style="margin:0 0 8px;font-size:30px;">MacBook Air M2</h3>
                    <p class="muted" style="margin:0;font-size:15px;">Ultra-thin aluminum unibody, Liquid Retina display, and silent M2 performance.</p>

                    <div class="timer">
                        <div class="time-box">
                            <div id="dealDays">0</div>
                            <div style="font-size:11px;font-weight:400;color:var(--muted);">Days</div>
                        </div>
                        <div class="time-box">
                            <div id="dealHours">00</div>
                            <div style="font-size:11px;font-weight:400;color:var(--muted);">Hours</div>
                        </div>
                        <div class="time-box">
                            <div id="dealMinutes">00</div>
                            <div style="font-size:11px;font-weight:400;color:var(--muted);">Mins</div>
                        </div>
                        <div class="time-box">
                            <div id="dealSeconds">00</div>
                            <div style="font-size:11px;font-weight:400;color:var(--muted);">Secs</div>
                        </div>
                    </div>

                    <div style="display:flex;align-items:center;gap:14px;">
                        <div class="price" style="font-size:32px;">$999 <span class="old-price" style="font-size:18px;">$1,199</span></div>
                        <span style="background:var(--danger);color:white;padding:4px 10px;border-radius:8px;font-weight:700;font-size:12px;">SAVE $200</span>
                    </div>

                    <p style="margin:12px 0 22px;font-size:14px;color:var(--muted);">Hurry — only <strong id="stockLeft" style="color:white;">12</strong> units remaining in stock.</p>
                    <div>
                        <button class="btn btn-primary" id="buyDeal"><i class="fas fa-bolt"></i> Claim Flash Deal</button>
                    </div>
                </div>
            </div>
        </section>

        <!-- Testimonials -->
        <section class="section container">
            <div class="section-header">
                <div>
                    <h2>Verified Reviews</h2>
                    <p class="muted" style="margin:0;font-size:14px;">Feedback from our community of buyers.</p>
                </div>
            </div>

            <div class="testimonials">
                <div class="testimonial">
                    <div class="rating" style="margin-bottom:10px;">★★★★★</div>
                    <p style="margin:0 0 18px;font-size:15px;">"Fast shipping and the dark-mode shopping experience feels effortless. My Sony headphones arrived next day!"</p>
                    <div style="display:flex;align-items:center;gap:12px;">
                        <img src="https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=80&q=80" alt="Ava Martin" style="width:42px;height:42px;border-radius:50%;object-fit:cover;">
                        <div>
                            <div style="font-weight:600;font-size:14px;">Ava Martin</div>
                            <div class="muted" style="font-size:12px;">Verified Buyer</div>
                        </div>
                    </div>
                </div>

                <div class="testimonial">
                    <div class="rating" style="margin-bottom:10px;">★★★★★</div>
                    <p style="margin:0 0 18px;font-size:15px;">"Cleanest storefront I've used. Quick View and instant cart updates made picking out gear super easy."</p>
                    <div style="display:flex;align-items:center;gap:12px;">
                        <img src="https://images.unsplash.com/photo-1546456073-6712f79251bb?auto=format&fit=crop&w=80&q=80" alt="Michael Lee" style="width:42px;height:42px;border-radius:50%;object-fit:cover;">
                        <div>
                            <div style="font-weight:600;font-size:14px;">Michael Lee</div>
                            <div class="muted" style="font-size:12px;">Frequent Buyer</div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Newsletter -->
        <section class="section container">
            <div class="newsletter">
                <h3 style="font-size:28px;margin:0 0 8px;">Join the Inner Circle</h3>
                <p class="muted" style="margin:0 0 24px;">Get early access to limited drops & 10% off your first order.</p>
                <form id="newsletterForm" style="display:flex;justify-content:center;gap:10px;flex-wrap:wrap;">
                    <input id="newsletterEmail" type="email" placeholder="you@domain.com" aria-label="Email address" required>
                    <button type="submit" class="btn btn-primary">Subscribe</button>
                </form>
            </div>
        </section>
    </main>

    <footer>
        <div class="container" style="display:flex;flex-wrap:wrap;gap:28px;justify-content:space-between">
            <div style="max-width:340px">
                <div class="brand" style="font-size:20px;">Nexus<span class="accent">Shop</span></div>
                <p class="muted" style="margin-top:8px">Curated tech, everyday carry, and modern essentials.</p>
            </div>
            <div style="display:flex;gap:48px;flex-wrap:wrap">
                <div>
                    <div style="font-weight:600;margin-bottom:8px;color:var(--text);">Company</div>
                    <div class="muted" style="line-height:1.9">About<br>Careers<br>Press</div>
                </div>
                <div>
                    <div style="font-weight:600;margin-bottom:8px;color:var(--text);">Support</div>
                    <div class="muted" style="line-height:1.9">Help Center<br>Shipping & Returns<br>Contact</div>
                </div>
            </div>
        </div>
        <div style="text-align:center;margin-top:28px;font-size:13px">© <span id="year"></span> NexusShop. All rights reserved.</div>
    </footer>

    <!-- Backdrop Overlay -->
    <div class="overlay" id="overlay"></div>

    <!-- Slide-Over Cart Drawer -->
    <aside class="drawer" id="cartDrawer" aria-label="Shopping Cart">
        <div class="drawer-header">
            <h3 style="margin:0;font-size:18px;">Your Bag (<span id="drawerCartCount">0</span>)</h3>
            <button class="icon-btn" id="closeCartBtn" aria-label="Close cart"><i class="fas fa-times"></i></button>
        </div>
        <div class="drawer-body" id="cartItemsContainer"></div>
        <div class="drawer-footer" id="cartFooter" style="display:none;">
            <div style="display:flex;justify-content:space-between;margin-bottom:14px;font-weight:700;font-size:18px;">
                <span>Subtotal</span>
                <span id="cartSubtotal">$0</span>
            </div>
            <button class="btn btn-primary" id="checkoutBtn" style="width:100%;">Checkout Now <i class="fas fa-arrow-right"></i></button>
        </div>
    </aside>

    <!-- Quick View Modal -->
    <div class="modal" id="quickViewModal" role="dialog" aria-modal="true">
        <button class="icon-btn" id="closeModalBtn" style="position:absolute;top:14px;right:14px;z-index:2;" aria-label="Close modal"><i class="fas fa-times"></i></button>
        <div class="modal-grid" id="modalBody"></div>
    </div>

    <!-- Toast Container -->
    <div class="toast-container" id="toastContainer"></div>

    <script>
        const CATEGORIES = [
            { id: 'phones', name: 'Smartphones', icon: 'fa-mobile-alt' },
            { id: 'laptops', name: 'Laptops', icon: 'fa-laptop' },
            { id: 'clothing', name: 'Apparel', icon: 'fa-tshirt' },
            { id: 'gadgets', name: 'Audio & Gear', icon: 'fa-headphones' },
            { id: 'footwear', name: 'Footwear', icon: 'fa-shoe-prints' },
            { id: 'accessories', name: 'Accessories', icon: 'fa-watch' }
        ];

        const PRODUCTS = [
            { id: 1, title: 'iPhone 14 Pro Max', price: 1099, oldPrice: 1199, rating: 5, reviews: 128, badge: 'NEW', img: 'https://images.unsplash.com/photo-1601784551446-20c9e07cdbdb?auto=format&fit=crop&w=600&q=80', category: 'phones', desc: '6.7-inch Super Retina XDR display with ProMotion, A16 Bionic chip, and 48MP Main camera.' },
            { id: 2, title: 'MacBook Pro 14"', price: 1999, rating: 4, reviews: 86, img: 'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?auto=format&fit=crop&w=600&q=80', category: 'laptops', desc: 'Liquid Retina XDR display, blazing-fast Apple silicon, and all-day battery life for pros.' },
            { id: 3, title: 'Apple Watch Series 8', price: 349, oldPrice: 399, rating: 5, reviews: 214, badge: '-13%', img: 'https://images.unsplash.com/photo-1529374255404-311a2a4f1fd9?auto=format&fit=crop&w=600&q=80', category: 'accessories', desc: 'Advanced health sensors, temperature sensing, Crash Detection, and swimproof durability.' },
            { id: 4, title: 'Nike Air Max 270', price: 150, rating: 4, reviews: 53, img: 'https://images.unsplash.com/photo-1542272604-787c3835535d?auto=format&fit=crop&w=600&q=80', category: 'footwear', desc: 'Breathable mesh upper paired with Nike’s largest lifestyle Air heel unit for all-day comfort.' },
            { id: 5, title: 'Sony A7 IV Camera', price: 2499, rating: 5, reviews: 42, img: 'https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?auto=format&fit=crop&w=600&q=80', category: 'gadgets', desc: '33MP full-frame Exmor R CMOS sensor with 4K 60p video recording and real-time Eye AF.' },
            { id: 6, title: 'Chanel No. 5', price: 120, rating: 5, reviews: 189, img: 'https://images.unsplash.com/photo-1585386959984-a4155224a1ad?auto=format&fit=crop&w=600&q=80', category: 'accessories', desc: 'Timeless floral-aldehyde fragrance bottled in an iconic minimalist glass flacon.' },
            { id: 7, title: 'Urban Commuter Pack', price: 79, oldPrice: 99, rating: 4, reviews: 67, img: 'https://images.unsplash.com/photo-1551232864-3f0890e580d9?auto=format&fit=crop&w=600&q=80', category: 'clothing', desc: 'Water-resistant commuter backpack with padded 16-inch laptop sleeve and hidden pockets.' },
            { id: 8, title: 'Sony WH-1000XM5', price: 399, rating: 5, reviews: 156, img: 'https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?auto=format&fit=crop&w=600&q=80', category: 'gadgets', desc: 'Industry-leading noise cancellation with 8 microphones, crystal-clear calls, and 30-hour battery.' },
            { id: 99, title: 'MacBook Air M2 (Flash Deal)', price: 999, oldPrice: 1199, rating: 5, reviews: 310, img: 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=600&q=80', category: 'laptops', desc: 'Strikingly thin design powered by the M2 chip with MagSafe charging.' }
        ];

        let cart = [];
        let wishlist = new Set();
        let activeCategory = null;
        let searchQuery = '';
        let sortBy = 'featured';
        let dealStock = 12;

        const categoriesGrid = document.getElementById('categoriesGrid');
        const productsGrid = document.getElementById('productsGrid');
        const searchInput = document.getElementById('searchInput');
        const clearSearchBtn = document.getElementById('clearSearchBtn');
        const resetFilterBtn = document.getElementById('resetFilterBtn');
        const resultsLabel = document.getElementById('resultsLabel');
        const sortSelect = document.getElementById('sortSelect');

        function showToast(message, icon = 'fa-check-circle') {
            const container = document.getElementById('toastContainer');
            const toast = document.createElement('div');
            toast.className = 'toast';
            toast.innerHTML = `<i class="fas ${icon}" style="color:var(--accent-2)"></i> <span>${message}</span>`;
            container.appendChild(toast);
            setTimeout(() => {
                toast.style.opacity = '0';
                toast.style.transform = 'translateY(10px)';
                toast.style.transition = 'all 0.25s ease';
                setTimeout(() => toast.remove(), 250);
            }, 2600);
        }

        function renderCategories() {
            categoriesGrid.innerHTML = '';
            CATEGORIES.forEach(cat => {
                const el = document.createElement('div');
                el.className = `cat-card ${activeCategory === cat.id ? 'active' : ''}`;
                el.innerHTML = `
                    <div class="icon"><i class="fas ${cat.icon}"></i></div>
                    <h4>${cat.name}</h4>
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

        function updateProductView() {
            let list = PRODUCTS.filter(p => p.id !== 99);
            if (activeCategory) list = list.filter(p => p.category === activeCategory);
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
                : `Showing ${list.length} item${list.length > 1 ? 's' : ''}${activeCategory ? ` in ${activeCategory}` : ''}`;

            renderProducts(list);
        }

        function renderProducts(list) {
            productsGrid.innerHTML = '';
            if (list.length === 0) {
                productsGrid.innerHTML = `
                    <div style="grid-column:1/-1;text-align:center;padding:48px;background:var(--surface);border:1px solid var(--border);border-radius:18px;">
                        <p class="muted" style="margin:0 0 14px;">No items matched your current filter.</p>
                        <button class="btn btn-primary" onclick="resetAllFilters()">Show All Products</button>
                    </div>`;
                return;
            }

            list.forEach(p => {
                const isWished = wishlist.has(p.id);
                const el = document.createElement('article');
                el.className = 'product';
                el.innerHTML = `
                    ${p.badge ? `<div style="position:absolute;top:12px;left:12px;z-index:2;"><span style="background:${p.badge.startsWith('-') ? 'var(--danger)' : 'var(--gradient)'};color:white;padding:4px 10px;border-radius:8px;font-weight:700;font-size:11px;letter-spacing:0.04em;">${p.badge}</span></div>` : ''}
                    <div class="product-img-wrap" data-quick="${p.id}">
                        <img src="${p.img}" alt="${p.title}">
                        <div class="quick-view-hint"><i class="fas fa-eye"></i> Quick View</div>
                    </div>
                    <div class="product-body">
                        <div style="font-size:11px;color:var(--accent-2);text-transform:uppercase;font-weight:700;letter-spacing:0.06em;">${p.category}</div>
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
                        <button class="add-btn" data-id="${p.id}"><i class="fas fa-plus"></i> Add to Bag</button>
                        <button class="wish-btn ${isWished ? 'active' : ''}" data-wish="${p.id}" aria-label="Toggle wishlist">
                            <i class="${isWished ? 'fas' : 'far'} fa-heart"></i>
                        </button>
                    </div>
                `;
                productsGrid.appendChild(el);
            });

            productsGrid.querySelectorAll('.add-btn').forEach(btn => {
                btn.addEventListener('click', () => {
                    addToCart(Number(btn.dataset.id));
                    btn.classList.add('added');
                    btn.innerHTML = '<i class="fas fa-check"></i> Added';
                    setTimeout(() => {
                        btn.classList.remove('added');
                        btn.innerHTML = '<i class="fas fa-plus"></i> Add to Bag';
                    }, 1000);
                });
            });

            productsGrid.querySelectorAll('.wish-btn').forEach(btn => {
                btn.addEventListener('click', () => toggleWishlist(Number(btn.dataset.wish)));
            });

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

        function addToCart(id) {
            const p = PRODUCTS.find(x => x.id === id);
            if (!p) return;
            const existing = cart.find(item => item.id === id);
            if (existing) existing.qty += 1;
            else cart.push({ id, qty: 1 });
            updateCartUI();
            showToast(`${p.title} added to bag`);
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
                        <p class="muted">Your bag is currently empty.</p>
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
                            <div class="muted" style="font-size:13px;">$${p.price.toLocaleString()}</div>
                            <div class="qty-controls">
                                <button class="qty-btn" onclick="changeQty(${p.id}, -1)">−</button>
                                <span style="font-size:13px;font-weight:600;min-width:18px;text-align:center;">${item.qty}</span>
                                <button class="qty-btn" onclick="changeQty(${p.id}, 1)">+</button>
                            </div>
                        </div>
                        <div style="font-weight:700;font-family:'Space Grotesk',sans-serif;">$${(p.price * item.qty).toLocaleString()}</div>
                    </div>
                `;
            }).join('');

            document.getElementById('cartSubtotal').textContent = `$${subtotal.toLocaleString()}`;
        }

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
                        <span style="color:var(--accent-2);font-size:11px;text-transform:uppercase;font-weight:700;letter-spacing:0.06em;">${p.category}</span>
                        <h3 style="margin:6px 0 10px;font-size:24px;">${p.title}</h3>
                        <div class="rating" style="margin-bottom:14px;">${'★'.repeat(p.rating)} <span class="muted">(${p.reviews} reviews)</span></div>
                        <p class="muted" style="font-size:14px;line-height:1.6;">${p.desc}</p>
                    </div>
                    <div style="margin-top:20px;">
                        <div style="margin-bottom:16px;">
                            <span class="price" style="font-size:26px;">$${p.price.toLocaleString()}</span>
                            ${p.oldPrice ? `<span class="old-price">$${p.oldPrice.toLocaleString()}</span>` : ''}
                        </div>
                        <button class="btn btn-primary" style="width:100%;" onclick="addToCart(${p.id}); closeAllOverlays();">
                            <i class="fas fa-shopping-bag"></i> Add to Bag
                        </button>
                    </div>
                </div>
            `;
            overlay.classList.add('open');
            quickViewModal.classList.add('open');
        }

        searchInput.addEventListener('input', (e) => {
            searchQuery = e.target.value.trim();
            clearSearchBtn.style.display = searchQuery ? 'inline-block' : 'none';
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
            showToast('Order confirmed! Thanks for shopping with NexusShop.');
        });

        document.getElementById('newsletterForm').addEventListener('submit', (e) => {
            e.preventDefault();
            document.getElementById('newsletterEmail').value = '';
            showToast('Welcome aboard! Check your inbox for 10% off.', 'fa-envelope-open-text');
        });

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

        renderCategories();
        updateProductView();
        updateCartUI();
        document.getElementById('year').textContent = new Date().getFullYear();
    </script>
</body>

</html>
