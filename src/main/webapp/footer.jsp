<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<style>
    /* Footer Styles */
    .modern-footer {
        background: linear-gradient(135deg, rgba(15, 23, 42, 0.98), rgba(30, 27, 75, 0.98));
        backdrop-filter: blur(12px);
        border-top: 1px solid rgba(255, 255, 255, 0.1);
        margin-top: 3rem;
        padding: 3rem 2rem 1.5rem;
    }

    .footer-container {
        max-width: 1400px;
        margin: 0 auto;
    }

    .footer-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
        gap: 2rem;
        margin-bottom: 2rem;
    }

    .footer-section h3 {
        font-size: 1.1rem;
        margin-bottom: 1rem;
        color: #fff;
        position: relative;
        display: inline-block;
    }

    .footer-section h3::after {
        content: '';
        position: absolute;
        bottom: -5px;
        left: 0;
        width: 40px;
        height: 2px;
        background: linear-gradient(90deg, #a855f7, #ec4899);
        border-radius: 2px;
    }

    .footer-section p {
        color: rgba(255, 255, 255, 0.6);
        line-height: 1.6;
        font-size: 0.9rem;
        margin-top: 0.75rem;
    }

    .footer-links {
        list-style: none;
        margin-top: 0.75rem;
    }

    .footer-links li {
        margin-bottom: 0.5rem;
    }

    .footer-links a {
        color: rgba(255, 255, 255, 0.6);
        text-decoration: none;
        font-size: 0.85rem;
        transition: all 0.3s ease;
        display: inline-flex;
        align-items: center;
        gap: 8px;
    }

    .footer-links a:hover {
        color: #a855f7;
        transform: translateX(5px);
    }

    .footer-links a i {
        font-size: 0.8rem;
        width: 20px;
    }

    .social-links {
        display: flex;
        gap: 1rem;
        margin-top: 1rem;
        flex-wrap: wrap;
    }

    .social-link {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        width: 36px;
        height: 36px;
        background: rgba(255, 255, 255, 0.05);
        border-radius: 50%;
        color: rgba(255, 255, 255, 0.7);
        transition: all 0.3s ease;
        text-decoration: none;
    }

    .social-link:hover {
        background: linear-gradient(135deg, #a855f7, #ec4899);
        color: white;
        transform: translateY(-3px);
    }

    .footer-logo {
        display: flex;
        align-items: center;
        gap: 10px;
        margin-bottom: 1rem;
    }

    .footer-logo-img {
        height: 40px;
        width: auto;
        filter: drop-shadow(0 2px 4px rgba(0,0,0,0.2));
    }

    .footer-logo-text {
        font-size: 1.2rem;
        font-weight: 800;
        background: linear-gradient(135deg, #a855f7, #ec4899);
        -webkit-background-clip: text;
        background-clip: text;
        color: transparent;
    }

    .footer-bottom {
        text-align: center;
        padding-top: 2rem;
        border-top: 1px solid rgba(255, 255, 255, 0.1);
        color: rgba(255, 255, 255, 0.5);
        font-size: 0.8rem;
    }

    .footer-bottom a {
        color: rgba(255, 255, 255, 0.6);
        text-decoration: none;
        transition: color 0.3s;
    }

    .footer-bottom a:hover {
        color: #a855f7;
    }

    .footer-badge {
        display: inline-flex;
        align-items: center;
        gap: 8px;
        background: rgba(168, 85, 247, 0.1);
        padding: 0.25rem 0.75rem;
        border-radius: 2rem;
        font-size: 0.7rem;
        color: #a855f7;
        margin-top: 1rem;
    }

    @media (max-width: 768px) {
        .modern-footer {
            padding: 2rem 1rem 1rem;
        }
        .footer-grid {
            grid-template-columns: 1fr;
            gap: 1.5rem;
        }
        .footer-section h3::after {
            width: 30px;
        }
    }
</style>

<footer class="modern-footer">
    <div class="footer-container">
        <div class="footer-grid">
            <!-- About Section -->
            <div class="footer-section">
                <div class="footer-logo">
                    <img src="logo.png" alt="Audio Trimmer Pro" class="footer-logo-img" onerror="this.src='data:image/svg+xml,%3Csvg xmlns=\'http://www.w3.org/2000/svg\' viewBox=\'0 0 100 100\'%3E%3Crect width=\'100\' height=\'100\' fill=\'%23a855f7\'/%3E%3Ctext x=\'50\' y=\'65\' text-anchor=\'middle\' fill=\'white\' font-size=\'40\' font-weight=\'bold\'%3E🎵%3C/text%3E%3C/svg%3E'">
                    <span class="footer-logo-text">Audio Trimmer Pro</span>
                </div>
                <p>Professional audio trimming tool supporting MP3, AAC, WAV, FLAC, OGG, and M4A formats. Free, fast, and secure.</p>
                <div class="footer-badge">
                    <i class="fas fa-shield-alt"></i> 100% Secure & Private
                </div>
            </div>

            <!-- Quick Links -->
            <div class="footer-section">
                <h3>Quick Links</h3>
                <ul class="footer-links">
                    <li><a href="audiotrimmer"><i class="fas fa-home"></i> Home</a></li>
                    <li><a href="about"><i class="fas fa-building"></i> About Us</a></li>
                    <li><a href="contact"><i class="fas fa-envelope"></i> Contact</a></li>
                    <li><a href="faq"><i class="fas fa-question-circle"></i> FAQ</a></li>
                </ul>
            </div>

            <!-- Formats -->
            <div class="footer-section">
                <h3>Audio Formats</h3>
                <ul class="footer-links">
                    <li><a href="mp3"><i class="fas fa-music" style="color: #10b981;"></i> MP3 Trimmer</a></li>
                    <li><a href="aac"><i class="fas fa-headphones" style="color: #3b82f6;"></i> AAC Trimmer</a></li>
                    <li><a href="wav"><i class="fas fa-compact-disc" style="color: #f59e0b;"></i> WAV Trimmer</a></li>
                    <li><a href="flac"><i class="fas fa-star" style="color: #ef4444;"></i> FLAC Trimmer</a></li>
                    <li><a href="ogg"><i class="fas fa-microphone-alt" style="color: #8b5cf6;"></i> OGG Trimmer</a></li>
                    <li><a href="m4a"><i class="fab fa-apple" style="color: #ec4899;"></i> M4A Trimmer</a></li>
                </ul>
            </div>

            <!-- Learn & Legal -->
            <div class="footer-section">
                <h3>Learn & Legal</h3>
                <ul class="footer-links">
                    <li><a href="mp3-guide"><i class="fas fa-book-open"></i> MP3 Guide</a></li>
                    <li><a href="aac-guide"><i class="fas fa-headphones"></i> AAC Guide</a></li>
                    <li><a href="wav-guide"><i class="fas fa-compact-disc"></i> WAV Guide</a></li>
                    <li><a href="flac-guide"><i class="fas fa-star"></i> FLAC Guide</a></li>
                    <li><a href="ogg-guide"><i class="fas fa-microphone-alt"></i> OGG Guide</a></li>
                    <li><a href="m4a-guide"><i class="fab fa-apple"></i> M4A Guide</a></li>
                    <li><a href="privacy"><i class="fas fa-shield-alt"></i> Privacy Policy</a></li>
                    <li><a href="terms"><i class="fas fa-gavel"></i> Terms of Service</a></li>
                </ul>
            </div>
        </div>

        <!-- Social Links -->
        <div class="social-links" style="justify-content: center; margin-bottom: 2rem;">
            <a href="#" class="social-link"><i class="fab fa-twitter"></i></a>
            <a href="#" class="social-link"><i class="fab fa-github"></i></a>
            <a href="#" class="social-link"><i class="fab fa-linkedin-in"></i></a>
            <a href="#" class="social-link"><i class="fab fa-facebook-f"></i></a>
        </div>

        <!-- Copyright -->
        <div class="footer-bottom">
            <p>&copy; 2024 Audio Trimmer Pro. All rights reserved. | 
               <a href="privacy">Privacy</a> | 
               <a href="terms">Terms</a> | 
               <a href="contact">Contact</a>
            </p>
            <p style="margin-top: 0.5rem;">Powered by FFmpeg | <i class="fas fa-shield-alt"></i> Files auto-delete after 1 hour</p>
        </div>
    </div>
</footer>