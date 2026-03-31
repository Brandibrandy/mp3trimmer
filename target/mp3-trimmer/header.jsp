<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String currentPage = request.getRequestURI();
    String currentPath = request.getServletPath();
%>
<style>
    @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap');

    :root {
        --hdr-bg:        rgba(8, 10, 20, 0.95);
        --hdr-border:    rgba(255,255,255,0.08);
        --hdr-height:    70px;
        --accent:        #a855f7;
        --accent-2:      #ec4899;
        --accent-dim:    rgba(168,85,247,0.12);
        --text:          rgba(255,255,255,0.9);
        --muted:         rgba(255,255,255,0.55);
        --drop-bg:       rgba(12, 15, 28, 0.98);
        --drop-shadow:   0 20px 40px rgba(0,0,0,0.5), 0 0 0 1px rgba(255,255,255,0.05);
        --radius:        14px;
        --ease:          cubic-bezier(0.2, 0.9, 0.4, 1.1);
    }

    * { box-sizing: border-box; margin: 0; padding: 0; }

    body { padding-top: var(--hdr-height); font-family: 'Inter', sans-serif; }

    /* ══ HEADER SHELL ══ */
    .hdr {
        position: fixed;
        top: 0; left: 0; right: 0;
        height: var(--hdr-height);
        background: var(--hdr-bg);
        backdrop-filter: blur(20px) saturate(180%);
        -webkit-backdrop-filter: blur(20px) saturate(180%);
        border-bottom: 1px solid var(--hdr-border);
        z-index: 2000;
        transition: box-shadow 0.3s;
    }
    .hdr.scrolled {
        box-shadow: 0 4px 30px rgba(0,0,0,0.3);
    }

    .hdr-inner {
        max-width: 1400px;
        margin: 0 auto;
        height: 100%;
        padding: 0 2rem;
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 2rem;
    }

    /* ══ LOGO ══ */
    .hdr-logo {
        display: flex;
        align-items: center;
        gap: 12px;
        text-decoration: none;
        flex-shrink: 0;
    }
    .hdr-logo-icon {
        width: 40px; height: 40px;
        background: linear-gradient(135deg, var(--accent), var(--accent-2));
        border-radius: 12px;
        display: flex; align-items: center; justify-content: center;
        font-size: 1.1rem;
        color: white;
        box-shadow: 0 4px 12px rgba(168,85,247,0.3);
        transition: transform 0.3s var(--ease);
    }
    .hdr-logo:hover .hdr-logo-icon {
        transform: scale(1.05) rotate(-3deg);
    }
    .hdr-logo-img {
        height: 38px; width: auto;
        display: block;
        object-fit: contain;
    }
    .hdr-logo-name {
        font-weight: 700;
        font-size: 1.2rem;
        letter-spacing: -0.3px;
        color: var(--text);
        white-space: nowrap;
    }
    .hdr-logo-name span {
        background: linear-gradient(135deg, var(--accent), var(--accent-2));
        -webkit-background-clip: text;
        background-clip: text;
        color: transparent;
    }

    /* ══ DESKTOP NAV - EXPANDED & VISIBLE ══ */
    .hdr-nav {
        display: flex;
        align-items: center;
        gap: 0.5rem;
        flex: 1;
        justify-content: center;
    }

    /* Main nav items - always visible */
    .hdr-nav-item {
        position: relative;
        display: flex;
        align-items: center;
        gap: 6px;
        padding: 0.6rem 1rem;
        border-radius: 10px;
        color: var(--muted);
        text-decoration: none;
        font-size: 0.95rem;
        font-weight: 500;
        transition: all 0.2s ease;
        cursor: pointer;
        background: none;
        border: none;
        font-family: inherit;
    }
    .hdr-nav-item i { 
        font-size: 0.9rem; 
        transition: transform 0.25s var(--ease);
    }
    .hdr-nav-item:hover { 
        color: var(--text); 
        background: rgba(255,255,255,0.06);
    }
    .hdr-nav-item.active { 
        color: var(--accent); 
        background: var(--accent-dim);
    }

    /* Dropdown container */
    .hdr-drop {
        position: relative;
    }
    
    /* Chevron styling */
    .chevron {
        font-size: 0.7rem;
        margin-left: 4px;
        transition: transform 0.25s var(--ease);
    }
    
    /* Hover effect - opens dropdown on hover */
    .hdr-drop:hover .chevron {
        transform: rotate(180deg);
    }
    .hdr-drop:hover .hdr-nav-item {
        color: var(--text);
        background: rgba(255,255,255,0.06);
    }
    
    /* Dropdown menu - appears on hover */
    .hdr-drop-menu {
        position: absolute;
        top: calc(100% + 12px);
        left: 0;
        background: var(--drop-bg);
        backdrop-filter: blur(16px);
        border: 1px solid rgba(255,255,255,0.08);
        border-radius: var(--radius);
        box-shadow: var(--drop-shadow);
        padding: 0.6rem;
        min-width: 240px;
        opacity: 0;
        visibility: hidden;
        transform: translateY(-8px);
        transition: opacity 0.25s var(--ease), transform 0.25s var(--ease), visibility 0.25s;
        z-index: 100;
    }
    
    /* Arrow pointer */
    .hdr-drop-menu::before {
        content: '';
        position: absolute;
        top: -6px;
        left: 24px;
        width: 12px;
        height: 12px;
        background: var(--drop-bg);
        border-top: 1px solid rgba(255,255,255,0.08);
        border-left: 1px solid rgba(255,255,255,0.08);
        transform: rotate(45deg);
    }
    
    /* Center-aligned dropdowns for some items */
    .hdr-drop.center .hdr-drop-menu {
        left: 50%;
        transform: translateX(-50%) translateY(-8px);
    }
    .hdr-drop.center:hover .hdr-drop-menu {
        transform: translateX(-50%) translateY(0);
    }
    .hdr-drop.center .hdr-drop-menu::before {
        left: 50%;
        transform: translateX(-50%) rotate(45deg);
    }
    
    .hdr-drop:hover .hdr-drop-menu {
        opacity: 1;
        visibility: visible;
        transform: translateY(0);
    }
    .hdr-drop.center:hover .hdr-drop-menu {
        transform: translateX(-50%) translateY(0);
    }
    
    /* Dropdown items */
    .hdr-drop-item {
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 0.65rem 0.9rem;
        border-radius: 10px;
        color: var(--muted);
        text-decoration: none;
        font-size: 0.88rem;
        font-weight: 500;
        transition: all 0.2s;
        white-space: nowrap;
    }
    .hdr-drop-item .di-icon {
        width: 30px; height: 30px;
        border-radius: 8px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 0.8rem;
        flex-shrink: 0;
        transition: transform 0.2s;
    }
    .hdr-drop-item:hover {
        color: var(--text);
        background: rgba(255,255,255,0.06);
    }
    .hdr-drop-item:hover .di-icon {
        transform: scale(1.1);
    }
    
    .hdr-drop-divider {
        height: 1px;
        background: rgba(255,255,255,0.06);
        margin: 0.5rem 0.6rem;
    }
    
    /* ══ RIGHT CTA ══ */
    .hdr-right {
        display: flex;
        align-items: center;
        gap: 1rem;
        flex-shrink: 0;
    }
    .hdr-cta {
        display: flex;
        align-items: center;
        gap: 8px;
        padding: 0.55rem 1.3rem;
        border-radius: 40px;
        background: linear-gradient(135deg, var(--accent), var(--accent-2));
        color: white;
        text-decoration: none;
        font-size: 0.9rem;
        font-weight: 600;
        white-space: nowrap;
        transition: all 0.25s var(--ease);
        box-shadow: 0 2px 10px rgba(168,85,247,0.3);
    }
    .hdr-cta:hover {
        transform: translateY(-2px);
        box-shadow: 0 8px 25px rgba(168,85,247,0.4);
        color: white;
    }
    
    /* ══ HAMBURGER (Mobile only) ══ */
    .hdr-burger {
        display: none;
        flex-direction: column;
        justify-content: center;
        gap: 5px;
        width: 40px; height: 40px;
        padding: 8px;
        background: none;
        border: none;
        cursor: pointer;
        border-radius: 10px;
        transition: background 0.2s;
        flex-shrink: 0;
    }
    .hdr-burger:hover { background: rgba(255,255,255,0.07); }
    .hdr-burger span {
        display: block;
        height: 2px;
        background: var(--text);
        border-radius: 2px;
        transition: all 0.3s var(--ease);
        transform-origin: center;
    }
    .hdr-burger span:nth-child(2) { width: 70%; margin-left: auto; }
    .hdr-burger.open span:nth-child(1) { transform: translateY(7px) rotate(45deg); }
    .hdr-burger.open span:nth-child(2) { opacity: 0; width: 100%; }
    .hdr-burger.open span:nth-child(3) { transform: translateY(-7px) rotate(-45deg); }
    
    /* ══ MOBILE DRAWER (same as before, click-to-expand) ══ */
    .hdr-mobile {
        position: fixed;
        top: var(--hdr-height);
        left: 0; right: 0;
        bottom: 0;
        background: rgba(8,10,20,0.98);
        backdrop-filter: blur(20px);
        overflow-y: auto;
        z-index: 1999;
        transform: translateX(100%);
        transition: transform 0.35s var(--ease);
        padding: 1.25rem 1rem 2rem;
        display: none;
    }
    .hdr-mobile.open {
        transform: translateX(0);
    }
    
    .mob-link {
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 0.85rem 1rem;
        border-radius: 12px;
        color: var(--muted);
        text-decoration: none;
        font-size: 1rem;
        font-weight: 500;
        transition: all 0.2s;
    }
    .mob-link:hover, .mob-link.active {
        color: var(--text);
        background: rgba(255,255,255,0.06);
    }
    .mob-link.active { color: var(--accent); }
    
    .mob-section { margin-top: 0.5rem; }
    
    .mob-section-hdr {
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding: 0.85rem 1rem;
        border-radius: 12px;
        color: var(--muted);
        font-size: 1rem;
        font-weight: 500;
        cursor: pointer;
        transition: all 0.2s;
    }
    .mob-section-hdr:hover { 
        color: var(--text); 
        background: rgba(255,255,255,0.06);
    }
    .mob-section-hdr .mob-chev {
        font-size: 0.75rem;
        transition: transform 0.25s var(--ease);
    }
    .mob-section-hdr.open .mob-chev { transform: rotate(180deg); }
    .mob-section-hdr span { display: flex; align-items: center; gap: 10px; }
    
    .mob-section-body {
        display: none;
        padding: 0.25rem 0 0.5rem 1rem;
    }
    .mob-section-body.open { display: block; }
    
    .mob-sub-item {
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 0.7rem 0.9rem;
        border-radius: 10px;
        color: rgba(255,255,255,0.55);
        text-decoration: none;
        font-size: 0.88rem;
        font-weight: 500;
        transition: all 0.2s;
    }
    .mob-sub-item .di-icon {
        width: 28px; height: 28px;
        border-radius: 8px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 0.75rem;
        flex-shrink: 0;
    }
    .mob-sub-item:hover { 
        color: var(--text); 
        background: rgba(255,255,255,0.05);
    }
    
    .mob-divider {
        height: 1px;
        background: rgba(255,255,255,0.06);
        margin: 0.75rem 0.5rem;
    }
    
    .mob-cta {
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
        padding: 1rem;
        margin-top: 1.5rem;
        border-radius: 14px;
        background: linear-gradient(135deg, var(--accent), var(--accent-2));
        color: white;
        text-decoration: none;
        font-size: 1rem;
        font-weight: 600;
        box-shadow: 0 4px 15px rgba(168,85,247,0.35);
    }
    
    /* ══ RESPONSIVE ══ */
    @media (max-width: 1024px) {
        .hdr-nav { display: none; }
        .hdr-cta { display: none; }
        .hdr-burger { display: flex; }
        .hdr-mobile { display: block; }
        .hdr-inner { padding: 0 1.25rem; }
    }
    @media (max-width: 550px) {
        .hdr-logo-name { display: none; }
        .hdr-logo-icon { width: 36px; height: 36px; font-size: 1rem; }
    }
</style>

<header class="hdr" id="mainHeader">
    <div class="hdr-inner">

        <!-- Logo -->
        <a href="index.jsp" class="hdr-logo">
            <img src="logo.png" alt="Audio Trimmer Pro" class="hdr-logo-img"
                 onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
            <div class="hdr-logo-icon" style="display:none;">
                <i class="fas fa-scissors"></i>
            </div>
            <span class="hdr-logo-name">Audio<span>Trimmer</span> Pro</span>
        </a>

        <!-- Desktop Navigation - HOVER DROPDOWNS -->
        <nav class="hdr-nav" aria-label="Main navigation">

            <!-- Home Link - Always visible -->
            <a href="index.jsp" class="hdr-nav-item <%= currentPath.equals("/index.jsp") || currentPath.equals("/") ? "active" : "" %>">
                <i class="fas fa-home"></i> Home
            </a>

            <!-- Formats Dropdown (Hover) -->
            <div class="hdr-drop">
                <div class="hdr-nav-item">
                    <i class="fas fa-sliders-h"></i> Formats
                    <i class="fas fa-chevron-down chevron"></i>
                </div>
                <div class="hdr-drop-menu">
                    <a href="mp3" class="hdr-drop-item">
                        <div class="di-icon" style="background:rgba(16,185,129,0.15);color:#10b981;"><i class="fas fa-music"></i></div>
                        MP3 Trimmer
                    </a>
                    <a href="aac" class="hdr-drop-item">
                        <div class="di-icon" style="background:rgba(59,130,246,0.15);color:#3b82f6;"><i class="fas fa-headphones"></i></div>
                        AAC Trimmer
                    </a>
                    <a href="wav" class="hdr-drop-item">
                        <div class="di-icon" style="background:rgba(245,158,11,0.15);color:#f59e0b;"><i class="fas fa-compact-disc"></i></div>
                        WAV Trimmer
                    </a>
                    <a href="flac" class="hdr-drop-item">
                        <div class="di-icon" style="background:rgba(239,68,68,0.15);color:#ef4444;"><i class="fas fa-star"></i></div>
                        FLAC Trimmer
                    </a>
                    <a href="ogg" class="hdr-drop-item">
                        <div class="di-icon" style="background:rgba(139,92,246,0.15);color:#8b5cf6;"><i class="fas fa-microphone-alt"></i></div>
                        OGG Trimmer
                    </a>
                    <a href="m4a" class="hdr-drop-item">
                        <div class="di-icon" style="background:rgba(236,72,153,0.15);color:#ec4899;"><i class="fab fa-apple"></i></div>
                        M4A Trimmer
                    </a>
                    <div class="hdr-drop-divider"></div>
                    <a href="mp3-guide" class="hdr-drop-item">
                        <div class="di-icon" style="background:rgba(168,85,247,0.15);color:#a855f7;"><i class="fas fa-book-open"></i></div>
                        Learn About Formats
                    </a>
                </div>
            </div>

            <!-- Learn Dropdown (Hover) -->
            <div class="hdr-drop">
                <div class="hdr-nav-item">
                    <i class="fas fa-graduation-cap"></i> Learn
                    <i class="fas fa-chevron-down chevron"></i>
                </div>
                <div class="hdr-drop-menu">
                    <a href="mp3-guide" class="hdr-drop-item">
                        <div class="di-icon" style="background:rgba(16,185,129,0.15);color:#10b981;"><i class="fas fa-music"></i></div>
                        MP3 Guide
                    </a>
                    <a href="aac-guide" class="hdr-drop-item">
                        <div class="di-icon" style="background:rgba(59,130,246,0.15);color:#3b82f6;"><i class="fas fa-headphones"></i></div>
                        AAC Guide
                    </a>
                    <a href="wav-guide" class="hdr-drop-item">
                        <div class="di-icon" style="background:rgba(245,158,11,0.15);color:#f59e0b;"><i class="fas fa-compact-disc"></i></div>
                        WAV Guide
                    </a>
                    <a href="flac-guide" class="hdr-drop-item">
                        <div class="di-icon" style="background:rgba(239,68,68,0.15);color:#ef4444;"><i class="fas fa-star"></i></div>
                        FLAC Guide
                    </a>
                    <a href="ogg-guide" class="hdr-drop-item">
                        <div class="di-icon" style="background:rgba(139,92,246,0.15);color:#8b5cf6;"><i class="fas fa-microphone-alt"></i></div>
                        OGG Guide
                    </a>
                    <a href="m4a-guide" class="hdr-drop-item">
                        <div class="di-icon" style="background:rgba(236,72,153,0.15);color:#ec4899;"><i class="fab fa-apple"></i></div>
                        M4A Guide
                    </a>
                </div>
            </div>

            <!-- Info Dropdown (Hover) -->
            <div class="hdr-drop">
                <div class="hdr-nav-item">
                    <i class="fas fa-info-circle"></i> Info
                    <i class="fas fa-chevron-down chevron"></i>
                </div>
                <div class="hdr-drop-menu">
                    <a href="about" class="hdr-drop-item">
                        <div class="di-icon" style="background:rgba(168,85,247,0.15);color:#a855f7;"><i class="fas fa-building"></i></div>
                        About Us
                    </a>
                    <a href="contact" class="hdr-drop-item">
                        <div class="di-icon" style="background:rgba(16,185,129,0.15);color:#10b981;"><i class="fas fa-envelope"></i></div>
                        Contact
                    </a>
                    <a href="faq" class="hdr-drop-item">
                        <div class="di-icon" style="background:rgba(245,158,11,0.15);color:#f59e0b;"><i class="fas fa-question-circle"></i></div>
                        FAQ
                    </a>
                    <a href="privacy" class="hdr-drop-item">
                        <div class="di-icon" style="background:rgba(59,130,246,0.15);color:#3b82f6;"><i class="fas fa-shield-alt"></i></div>
                        Privacy Policy
                    </a>
                    <a href="terms" class="hdr-drop-item">
                        <div class="di-icon" style="background:rgba(239,68,68,0.15);color:#ef4444;"><i class="fas fa-gavel"></i></div>
                        Terms of Service
                    </a>
                </div>
            </div>

        </nav>

        <!-- Right side: CTA Button -->
        <div class="hdr-right">
            <a href="mp3" class="hdr-cta">
                <i class="fas fa-cut"></i> Trim Audio Free
            </a>
            <button class="hdr-burger" id="hdrBurger" aria-label="Toggle menu" aria-expanded="false">
                <span></span>
                <span></span>
                <span></span>
            </button>
        </div>

    </div>
</header>

<!-- Mobile Drawer (Click-to-expand - same as before) -->
<div class="hdr-mobile" id="hdrMobile" aria-hidden="true">

    <a href="index.jsp" class="mob-link <%= currentPath.equals("/index.jsp") || currentPath.equals("/") ? "active" : "" %>">
        <i class="fas fa-home"></i> Home
    </a>

    <!-- Formats -->
    <div class="mob-section">
        <div class="mob-section-hdr" onclick="toggleMobSection('mobFormatsBody', this)">
            <span><i class="fas fa-sliders-h"></i> Formats</span>
            <i class="fas fa-chevron-down mob-chev"></i>
        </div>
        <div class="mob-section-body" id="mobFormatsBody">
            <a href="mp3" class="mob-sub-item"><div class="di-icon" style="background:rgba(16,185,129,0.15);color:#10b981;"><i class="fas fa-music"></i></div> MP3 Trimmer</a>
            <a href="aac" class="mob-sub-item"><div class="di-icon" style="background:rgba(59,130,246,0.15);color:#3b82f6;"><i class="fas fa-headphones"></i></div> AAC Trimmer</a>
            <a href="wav" class="mob-sub-item"><div class="di-icon" style="background:rgba(245,158,11,0.15);color:#f59e0b;"><i class="fas fa-compact-disc"></i></div> WAV Trimmer</a>
            <a href="flac" class="mob-sub-item"><div class="di-icon" style="background:rgba(239,68,68,0.15);color:#ef4444;"><i class="fas fa-star"></i></div> FLAC Trimmer</a>
            <a href="ogg" class="mob-sub-item"><div class="di-icon" style="background:rgba(139,92,246,0.15);color:#8b5cf6;"><i class="fas fa-microphone-alt"></i></div> OGG Trimmer</a>
            <a href="m4a" class="mob-sub-item"><div class="di-icon" style="background:rgba(236,72,153,0.15);color:#ec4899;"><i class="fab fa-apple"></i></div> M4A Trimmer</a>
            <div class="mob-divider"></div>
            <a href="mp3-guide" class="mob-sub-item"><div class="di-icon" style="background:rgba(168,85,247,0.15);color:#a855f7;"><i class="fas fa-book-open"></i></div> Learn About Formats</a>
        </div>
    </div>

    <!-- Learn -->
    <div class="mob-section">
        <div class="mob-section-hdr" onclick="toggleMobSection('mobLearnBody', this)">
            <span><i class="fas fa-graduation-cap"></i> Learn</span>
            <i class="fas fa-chevron-down mob-chev"></i>
        </div>
        <div class="mob-section-body" id="mobLearnBody">
            <a href="mp3-guide" class="mob-sub-item"><div class="di-icon" style="background:rgba(16,185,129,0.15);color:#10b981;"><i class="fas fa-music"></i></div> MP3 Guide</a>
            <a href="aac-guide" class="mob-sub-item"><div class="di-icon" style="background:rgba(59,130,246,0.15);color:#3b82f6;"><i class="fas fa-headphones"></i></div> AAC Guide</a>
            <a href="wav-guide" class="mob-sub-item"><div class="di-icon" style="background:rgba(245,158,11,0.15);color:#f59e0b;"><i class="fas fa-compact-disc"></i></div> WAV Guide</a>
            <a href="flac-guide" class="mob-sub-item"><div class="di-icon" style="background:rgba(239,68,68,0.15);color:#ef4444;"><i class="fas fa-star"></i></div> FLAC Guide</a>
            <a href="ogg-guide" class="mob-sub-item"><div class="di-icon" style="background:rgba(139,92,246,0.15);color:#8b5cf6;"><i class="fas fa-microphone-alt"></i></div> OGG Guide</a>
            <a href="m4a-guide" class="mob-sub-item"><div class="di-icon" style="background:rgba(236,72,153,0.15);color:#ec4899;"><i class="fab fa-apple"></i></div> M4A Guide</a>
        </div>
    </div>

    <!-- Info -->
    <div class="mob-section">
        <div class="mob-section-hdr" onclick="toggleMobSection('mobInfoBody', this)">
            <span><i class="fas fa-info-circle"></i> Info</span>
            <i class="fas fa-chevron-down mob-chev"></i>
        </div>
        <div class="mob-section-body" id="mobInfoBody">
            <a href="about" class="mob-sub-item"><div class="di-icon" style="background:rgba(168,85,247,0.15);color:#a855f7;"><i class="fas fa-building"></i></div> About Us</a>
            <a href="contact" class="mob-sub-item"><div class="di-icon" style="background:rgba(16,185,129,0.15);color:#10b981;"><i class="fas fa-envelope"></i></div> Contact</a>
            <a href="faq" class="mob-sub-item"><div class="di-icon" style="background:rgba(245,158,11,0.15);color:#f59e0b;"><i class="fas fa-question-circle"></i></div> FAQ</a>
            <a href="privacy" class="mob-sub-item"><div class="di-icon" style="background:rgba(59,130,246,0.15);color:#3b82f6;"><i class="fas fa-shield-alt"></i></div> Privacy Policy</a>
            <a href="terms" class="mob-sub-item"><div class="di-icon" style="background:rgba(239,68,68,0.15);color:#ef4444;"><i class="fas fa-gavel"></i></div> Terms of Service</a>
        </div>
    </div>

    <div class="mob-divider"></div>
    <a href="mp3" class="mob-cta">
        <i class="fas fa-cut"></i> Trim Audio Free
    </a>
</div>

<script>
(function () {
    // Scroll shadow
    const hdr = document.getElementById('mainHeader');
    window.addEventListener('scroll', () => {
        hdr.classList.toggle('scrolled', window.scrollY > 10);
    }, { passive: true });

    // Burger / mobile drawer
    const burger = document.getElementById('hdrBurger');
    const mobile = document.getElementById('hdrMobile');
    let mobileOpen = false;

    function setMobile(open) {
        mobileOpen = open;
        burger.classList.toggle('open', open);
        burger.setAttribute('aria-expanded', open);
        mobile.classList.toggle('open', open);
        mobile.setAttribute('aria-hidden', !open);
        document.body.style.overflow = open ? 'hidden' : '';
    }

    burger.addEventListener('click', (e) => {
        e.stopPropagation();
        setMobile(!mobileOpen);
    });

    document.addEventListener('click', (e) => {
        if (mobileOpen && !mobile.contains(e.target) && !burger.contains(e.target)) {
            setMobile(false);
        }
    });

    // Mobile accordion function
    window.toggleMobSection = function (bodyId, hdrEl) {
        const body = document.getElementById(bodyId);
        const isOpen = body.classList.contains('open');
        body.classList.toggle('open', !isOpen);
        hdrEl.classList.toggle('open', !isOpen);
    };

    // Close mobile on resize to desktop
    window.addEventListener('resize', () => {
        if (window.innerWidth > 1024 && mobileOpen) setMobile(false);
    });
})();
</script>