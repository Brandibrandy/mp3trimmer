<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Get current page for active state highlighting
    String currentPage = request.getRequestURI();
    String currentPath = request.getServletPath();
%>
<style>
    /* Header Styles */
    .modern-header {
        position: fixed;
        top: 0;
        left: 0;
        right: 0;
        background: rgba(15, 23, 42, 0.95);
        backdrop-filter: blur(12px);
        border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        z-index: 1000;
        transition: all 0.3s ease;
    }

    .header-container {
        max-width: 1400px;
        margin: 0 auto;
        padding: 0.75rem 2rem;
        display: flex;
        justify-content: space-between;
        align-items: center;
        flex-wrap: wrap;
        gap: 1rem;
    }

    /* Logo Section */
    .logo-section {
        display: flex;
        align-items: center;
        gap: 12px;
        text-decoration: none;
        transition: transform 0.3s ease;
    }

    .logo-section:hover {
        transform: scale(1.02);
    }

    .logo-image {
        height: 45px;
        width: auto;
        filter: drop-shadow(0 2px 4px rgba(0,0,0,0.2));
    }

    .logo-text {
        font-size: 1.3rem;
        font-weight: 800;
        background: linear-gradient(135deg, #a855f7, #ec4899);
        -webkit-background-clip: text;
        background-clip: text;
        color: transparent;
    }

    /* Desktop Navigation */
    .nav-menu {
        display: flex;
        align-items: center;
        gap: 1.5rem;
        flex-wrap: wrap;
    }

    .nav-item {
        position: relative;
    }

    .nav-link {
        color: rgba(255, 255, 255, 0.8);
        text-decoration: none;
        font-size: 0.9rem;
        font-weight: 500;
        padding: 0.5rem 0;
        transition: all 0.3s ease;
        display: flex;
        align-items: center;
        gap: 6px;
    }

    .nav-link i {
        font-size: 0.9rem;
        transition: transform 0.3s ease;
    }

    .nav-link:hover {
        color: #a855f7;
    }

    .nav-link:hover i {
        transform: translateY(-2px);
    }

    .nav-link.active {
        color: #a855f7;
        position: relative;
    }

    .nav-link.active::after {
        content: '';
        position: absolute;
        bottom: -2px;
        left: 0;
        right: 0;
        height: 2px;
        background: linear-gradient(90deg, #a855f7, #ec4899);
        border-radius: 2px;
    }

    /* Dropdown Menu */
    .dropdown {
        position: relative;
    }

    .dropdown-trigger {
        cursor: pointer;
    }

    .dropdown-menu {
        position: absolute;
        top: 100%;
        left: 0;
        background: rgba(15, 23, 42, 0.98);
        backdrop-filter: blur(12px);
        border: 1px solid rgba(255, 255, 255, 0.1);
        border-radius: 1rem;
        padding: 0.75rem 0;
        min-width: 220px;
        opacity: 0;
        visibility: hidden;
        transform: translateY(-10px);
        transition: all 0.3s ease;
        z-index: 1000;
    }

    .dropdown:hover .dropdown-menu {
        opacity: 1;
        visibility: visible;
        transform: translateY(0);
    }

    .dropdown-item {
        display: flex;
        align-items: center;
        gap: 10px;
        padding: 0.6rem 1.2rem;
        color: rgba(255, 255, 255, 0.8);
        text-decoration: none;
        font-size: 0.85rem;
        transition: all 0.3s ease;
    }

    .dropdown-item:hover {
        background: rgba(168, 85, 247, 0.1);
        color: #a855f7;
    }

    .dropdown-item i {
        width: 20px;
        font-size: 0.9rem;
    }

    /* Mobile Menu Button */
    .mobile-menu-btn {
        display: none;
        background: none;
        border: none;
        color: white;
        font-size: 1.5rem;
        cursor: pointer;
        padding: 0.5rem;
        transition: all 0.3s ease;
    }

    .mobile-menu-btn:hover {
        color: #a855f7;
    }

    /* Mobile Navigation */
    .mobile-nav {
        display: none;
        position: fixed;
        top: 70px;
        left: 0;
        right: 0;
        background: rgba(15, 23, 42, 0.98);
        backdrop-filter: blur(12px);
        border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        padding: 1rem;
        max-height: calc(100vh - 70px);
        overflow-y: auto;
        z-index: 999;
        transform: translateX(-100%);
        transition: transform 0.3s ease;
    }

    .mobile-nav.open {
        transform: translateX(0);
    }

    .mobile-nav-item {
        display: block;
        padding: 0.75rem 1rem;
        color: rgba(255, 255, 255, 0.8);
        text-decoration: none;
        border-radius: 0.5rem;
        transition: all 0.3s ease;
    }

    .mobile-nav-item:hover,
    .mobile-nav-item.active {
        background: rgba(168, 85, 247, 0.1);
        color: #a855f7;
    }

    .mobile-dropdown {
        margin-top: 0.5rem;
    }

    .mobile-dropdown-header {
        padding: 0.75rem 1rem;
        display: flex;
        justify-content: space-between;
        align-items: center;
        cursor: pointer;
        border-radius: 0.5rem;
    }

    .mobile-dropdown-header:hover {
        background: rgba(168, 85, 247, 0.1);
    }

    .mobile-dropdown-menu {
        display: none;
        padding-left: 1.5rem;
        margin-top: 0.5rem;
    }

    .mobile-dropdown-menu.open {
        display: block;
    }

    .mobile-dropdown-item {
        display: flex;
        align-items: center;
        gap: 10px;
        padding: 0.6rem 1rem;
        color: rgba(255, 255, 255, 0.7);
        text-decoration: none;
        font-size: 0.85rem;
        border-radius: 0.5rem;
    }

    .mobile-dropdown-item:hover {
        background: rgba(168, 85, 247, 0.1);
        color: #a855f7;
    }

    /* Responsive */
    @media (max-width: 1024px) {
        .nav-menu {
            display: none;
        }
        .mobile-menu-btn {
            display: block;
        }
        .mobile-nav {
            display: block;
        }
        .header-container {
            padding: 0.75rem 1rem;
        }
        .logo-image {
            height: 38px;
        }
        .logo-text {
            font-size: 1.1rem;
        }
    }

    /* Body padding to account for fixed header */
    body {
        padding-top: 70px;
    }
</style>

<header class="modern-header">
    <div class="header-container">
        <!-- Logo -->
        <a href="index.jsp" class="logo-section">
            <img src="logo.png" alt="Audio Trimmer Pro" class="logo-image" onerror="this.src='data:image/svg+xml,%3Csvg xmlns=\'http://www.w3.org/2000/svg\' viewBox=\'0 0 100 100\'%3E%3Crect width=\'100\' height=\'100\' fill=\'%23a855f7\'/%3E%3Ctext x=\'50\' y=\'65\' text-anchor=\'middle\' fill=\'white\' font-size=\'40\' font-weight=\'bold\'%3E🎵%3C/text%3E%3C/svg%3E'">
            <span class="logo-text">Audio Trimmer Pro</span>
        </a>

        <!-- Desktop Navigation -->
        <nav class="nav-menu">
            <div class="nav-item">
                <a href="index.jsp" class="nav-link <%= currentPath.equals("/index.jsp") || currentPath.equals("/") ? "active" : "" %>">
                    <i class="fas fa-home"></i> Home
                </a>
            </div>

            <!-- Formats Dropdown -->
            <div class="dropdown nav-item">
                <span class="nav-link dropdown-trigger">
                    <i class="fas fa-waveform"></i> Formats <i class="fas fa-chevron-down"></i>
                </span>
                <div class="dropdown-menu">
                    <a href="mp3" class="dropdown-item"><i class="fas fa-music" style="color: #10b981;"></i> MP3 Trimmer</a>
                    <a href="aac" class="dropdown-item"><i class="fas fa-headphones" style="color: #3b82f6;"></i> AAC Trimmer</a>
                    <a href="wav" class="dropdown-item"><i class="fas fa-compact-disc" style="color: #f59e0b;"></i> WAV Trimmer</a>
                    <a href="flac" class="dropdown-item"><i class="fas fa-star" style="color: #ef4444;"></i> FLAC Trimmer</a>
                    <a href="ogg" class="dropdown-item"><i class="fas fa-microphone-alt" style="color: #8b5cf6;"></i> OGG Trimmer</a>
                    <a href="m4a" class="dropdown-item"><i class="fab fa-apple" style="color: #ec4899;"></i> M4A Trimmer</a>
                    <div style="height: 1px; background: rgba(255,255,255,0.1); margin: 0.5rem 0;"></div>
                    <a href="mp3-guide" class="dropdown-item"><i class="fas fa-book-open"></i> Learn About Formats</a>
                </div>
            </div>

            <!-- Learn Dropdown -->
            <div class="dropdown nav-item">
                <span class="nav-link dropdown-trigger">
                    <i class="fas fa-graduation-cap"></i> Learn <i class="fas fa-chevron-down"></i>
                </span>
                <div class="dropdown-menu">
                    <a href="mp3-guide" class="dropdown-item"><i class="fas fa-music" style="color: #10b981;"></i> MP3 Guide</a>
                    <a href="aac-guide" class="dropdown-item"><i class="fas fa-headphones" style="color: #3b82f6;"></i> AAC Guide</a>
                    <a href="wav-guide" class="dropdown-item"><i class="fas fa-compact-disc" style="color: #f59e0b;"></i> WAV Guide</a>
                    <a href="flac-guide" class="dropdown-item"><i class="fas fa-star" style="color: #ef4444;"></i> FLAC Guide</a>
                    <a href="ogg-guide" class="dropdown-item"><i class="fas fa-microphone-alt" style="color: #8b5cf6;"></i> OGG Guide</a>
                    <a href="m4a-guide" class="dropdown-item"><i class="fab fa-apple" style="color: #ec4899;"></i> M4A Guide</a>
                </div>
            </div>

            <!-- Info Dropdown -->
            <div class="dropdown nav-item">
                <span class="nav-link dropdown-trigger">
                    <i class="fas fa-info-circle"></i> Info <i class="fas fa-chevron-down"></i>
                </span>
                <div class="dropdown-menu">
                    <a href="about" class="dropdown-item"><i class="fas fa-building"></i> About Us</a>
                    <a href="contact" class="dropdown-item"><i class="fas fa-envelope"></i> Contact</a>
                    <a href="faq" class="dropdown-item"><i class="fas fa-question-circle"></i> FAQ</a>
                    <a href="privacy" class="dropdown-item"><i class="fas fa-shield-alt"></i> Privacy Policy</a>
                    <a href="terms" class="dropdown-item"><i class="fas fa-gavel"></i> Terms of Service</a>
                </div>
            </div>
        </nav>

        <!-- Mobile Menu Button -->
        <button class="mobile-menu-btn" id="mobileMenuBtn">
            <i class="fas fa-bars"></i>
        </button>
    </div>

    <!-- Mobile Navigation -->
    <div class="mobile-nav" id="mobileNav">
        <a href="index.jsp" class="mobile-nav-item <%= currentPath.equals("/index.jsp") || currentPath.equals("/") ? "active" : "" %>">
            <i class="fas fa-home"></i> Home
        </a>
        
        <div class="mobile-dropdown">
            <div class="mobile-dropdown-header" onclick="toggleMobileDropdown(this)">
                <span><i class="fas fa-waveform"></i> Formats</span>
                <i class="fas fa-chevron-down"></i>
            </div>
            <div class="mobile-dropdown-menu">
                <a href="mp3" class="mobile-dropdown-item"><i class="fas fa-music"></i> MP3 Trimmer</a>
                <a href="aac" class="mobile-dropdown-item"><i class="fas fa-headphones"></i> AAC Trimmer</a>
                <a href="wav" class="mobile-dropdown-item"><i class="fas fa-compact-disc"></i> WAV Trimmer</a>
                <a href="flac" class="mobile-dropdown-item"><i class="fas fa-star"></i> FLAC Trimmer</a>
                <a href="ogg" class="mobile-dropdown-item"><i class="fas fa-microphone-alt"></i> OGG Trimmer</a>
                <a href="m4a" class="mobile-dropdown-item"><i class="fab fa-apple"></i> M4A Trimmer</a>
                <div style="height: 1px; background: rgba(255,255,255,0.1); margin: 0.5rem 0;"></div>
                <a href="mp3-guide" class="mobile-dropdown-item"><i class="fas fa-book-open"></i> Learn About Formats</a>
            </div>
        </div>

        <div class="mobile-dropdown">
            <div class="mobile-dropdown-header" onclick="toggleMobileDropdown(this)">
                <span><i class="fas fa-graduation-cap"></i> Learn</span>
                <i class="fas fa-chevron-down"></i>
            </div>
            <div class="mobile-dropdown-menu">
                <a href="mp3-guide" class="mobile-dropdown-item"><i class="fas fa-music"></i> MP3 Guide</a>
                <a href="aac-guide" class="mobile-dropdown-item"><i class="fas fa-headphones"></i> AAC Guide</a>
                <a href="wav-guide" class="mobile-dropdown-item"><i class="fas fa-compact-disc"></i> WAV Guide</a>
                <a href="flac-guide" class="mobile-dropdown-item"><i class="fas fa-star"></i> FLAC Guide</a>
                <a href="ogg-guide" class="mobile-dropdown-item"><i class="fas fa-microphone-alt"></i> OGG Guide</a>
                <a href="m4a-guide" class="mobile-dropdown-item"><i class="fab fa-apple"></i> M4A Guide</a>
            </div>
        </div>

        <div class="mobile-dropdown">
            <div class="mobile-dropdown-header" onclick="toggleMobileDropdown(this)">
                <span><i class="fas fa-info-circle"></i> Info</span>
                <i class="fas fa-chevron-down"></i>
            </div>
            <div class="mobile-dropdown-menu">
                <a href="about" class="mobile-dropdown-item"><i class="fas fa-building"></i> About Us</a>
                <a href="contact" class="mobile-dropdown-item"><i class="fas fa-envelope"></i> Contact</a>
                <a href="faq" class="mobile-dropdown-item"><i class="fas fa-question-circle"></i> FAQ</a>
                <a href="privacy" class="mobile-dropdown-item"><i class="fas fa-shield-alt"></i> Privacy Policy</a>
                <a href="terms" class="mobile-dropdown-item"><i class="fas fa-gavel"></i> Terms of Service</a>
            </div>
        </div>
    </div>
</header>

<script>
    // Mobile menu toggle
    const mobileMenuBtn = document.getElementById('mobileMenuBtn');
    const mobileNav = document.getElementById('mobileNav');
    let isMobileMenuOpen = false;

    mobileMenuBtn.addEventListener('click', () => {
        isMobileMenuOpen = !isMobileMenuOpen;
        mobileNav.classList.toggle('open', isMobileMenuOpen);
        mobileMenuBtn.innerHTML = isMobileMenuOpen ? '<i class="fas fa-times"></i>' : '<i class="fas fa-bars"></i>';
    });

    // Close mobile menu when clicking outside
    document.addEventListener('click', (e) => {
        if (isMobileMenuOpen && !mobileNav.contains(e.target) && !mobileMenuBtn.contains(e.target)) {
            isMobileMenuOpen = false;
            mobileNav.classList.remove('open');
            mobileMenuBtn.innerHTML = '<i class="fas fa-bars"></i>';
        }
    });

    // Mobile dropdown toggle
    function toggleMobileDropdown(element) {
        const menu = element.nextElementSibling;
        const icon = element.querySelector('.fa-chevron-down');
        menu.classList.toggle('open');
        icon.style.transform = menu.classList.contains('open') ? 'rotate(180deg)' : 'rotate(0deg)';
    }

    // Close dropdowns when clicking outside on desktop
    document.addEventListener('click', function(e) {
        if (!e.target.closest('.dropdown')) {
            // Keep dropdowns open on hover only
        }
    });
</script>