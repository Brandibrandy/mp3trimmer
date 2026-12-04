<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="header.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Audio Trimmer Pro - Multi-Format Audio Editor</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #0f172a 0%, #1e1b4b 100%);
            min-height: 100vh;
            color: #fff;
        }

        .main-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 2rem;
        }

        /* Hero Section */
        .hero {
            text-align: center;
            margin-bottom: 3rem;
            padding: 2rem;
            background: rgba(255, 255, 255, 0.02);
            border-radius: 2rem;
            backdrop-filter: blur(10px);
        }

        .hero h1 {
            font-size: 3.5rem;
            font-weight: 800;
            background: linear-gradient(135deg, #fff, #a855f7);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
            margin-bottom: 1rem;
        }

        .hero p {
            color: rgba(255, 255, 255, 0.7);
            font-size: 1.1rem;
            max-width: 700px;
            margin: 0 auto;
        }

        .hero-stats {
            display: flex;
            justify-content: center;
            gap: 2rem;
            margin-top: 2rem;
            flex-wrap: wrap;
        }

        .stat-item {
            text-align: center;
            padding: 1rem 1.5rem;
            background: rgba(255, 255, 255, 0.03);
            border-radius: 1rem;
            min-width: 120px;
        }

        .stat-number {
            font-size: 1.8rem;
            font-weight: 800;
            color: #a855f7;
        }

        .stat-label {
            font-size: 0.8rem;
            color: rgba(255, 255, 255, 0.6);
            margin-top: 0.25rem;
        }

        .tool-launch-card {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 2rem;
            margin-bottom: 3rem;
            padding: 2rem 2.25rem;
            background: linear-gradient(120deg, rgba(16, 185, 129, 0.13), rgba(168, 85, 247, 0.09));
            border: 1px solid rgba(255, 255, 255, 0.12);
            border-radius: 1.5rem;
        }

        .tool-launch-copy { max-width: 650px; }
        .tool-launch-copy h2 { margin: 0 0 0.65rem; font-size: 1.55rem; }
        .tool-launch-copy p { margin: 0; color: rgba(255, 255, 255, 0.7); line-height: 1.6; }
        .tool-launch-formats { margin-top: 1rem; color: #b7f4d8; font-size: 0.85rem; }
        .tool-launch-link {
            flex: 0 0 auto;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 0.65rem;
            padding: 0.9rem 1.2rem;
            color: #082319;
            background: #75e0b0;
            border-radius: 0.8rem;
            font-weight: 700;
            text-decoration: none;
            transition: transform 0.2s, background 0.2s;
        }

        .tool-launch-link:hover { transform: translateY(-2px); background: #93ebc3; }
        @media (max-width: 700px) {
            .tool-launch-card { align-items: stretch; flex-direction: column; padding: 1.5rem; }
            .tool-launch-link { width: 100%; }
        }

        /* Features Section */
        .features-section {
            margin-bottom: 3rem;
        }

        .section-title {
            text-align: center;
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 2rem;
            background: linear-gradient(135deg, #fff, #a855f7);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }

        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 1.5rem;
        }

        .feature-card {
            background: rgba(255, 255, 255, 0.03);
            border-radius: 1.5rem;
            padding: 1.5rem;
            text-align: center;
            transition: all 0.3s;
            border: 1px solid rgba(255, 255, 255, 0.05);
        }

        .feature-card:hover {
            transform: translateY(-3px);
            background: rgba(255, 255, 255, 0.05);
            border-color: rgba(168, 85, 247, 0.3);
        }

        .feature-icon {
            font-size: 2.5rem;
            margin-bottom: 1rem;
            display: inline-block;
        }

        .feature-card h3 {
            font-size: 1.2rem;
            margin-bottom: 0.5rem;
            color: #fff;
        }

        .feature-card p {
            color: rgba(255, 255, 255, 0.6);
            font-size: 0.85rem;
            line-height: 1.5;
        }

        /* How It Works Section */
        .how-it-works {
            margin-bottom: 3rem;
        }

        .steps-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1.5rem;
            text-align: center;
        }

        .step {
            position: relative;
            padding: 1.5rem;
        }

        .step-number {
            width: 50px;
            height: 50px;
            background: linear-gradient(135deg, #a855f7, #ec4899);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            font-weight: 700;
            margin: 0 auto 1rem;
            color: white;
        }

        .step h4 {
            font-size: 1.1rem;
            margin-bottom: 0.5rem;
        }

        .step p {
            color: rgba(255, 255, 255, 0.6);
            font-size: 0.85rem;
        }

        /* Testimonials Section */
        .testimonials-section {
            margin-bottom: 3rem;
        }

        .testimonials-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 1.5rem;
        }

        .testimonial-card {
            background: rgba(255, 255, 255, 0.03);
            border-radius: 1.5rem;
            padding: 1.5rem;
            border: 1px solid rgba(255, 255, 255, 0.05);
        }

        .testimonial-text {
            font-style: italic;
            color: rgba(255, 255, 255, 0.7);
            line-height: 1.6;
            margin-bottom: 1rem;
        }

        .testimonial-author {
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .author-avatar {
            width: 40px;
            height: 40px;
            background: linear-gradient(135deg, #a855f7, #ec4899);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
        }

        .author-info h5 {
            font-size: 0.9rem;
            margin-bottom: 0.25rem;
        }

        .author-info p {
            font-size: 0.7rem;
            color: rgba(255, 255, 255, 0.5);
        }

        /* CTA Section */
        .cta-section {
            background: linear-gradient(135deg, rgba(168, 85, 247, 0.1), rgba(236, 72, 153, 0.1));
            border-radius: 2rem;
            padding: 3rem;
            text-align: center;
            margin-bottom: 2rem;
            border: 1px solid rgba(168, 85, 247, 0.3);
        }

        .cta-section h2 {
            font-size: 2rem;
            margin-bottom: 1rem;
        }

        .cta-section p {
            color: rgba(255, 255, 255, 0.7);
            margin-bottom: 1.5rem;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
        }

        .cta-button {
            display: inline-flex;
            align-items: center;
            gap: 0.75rem;
            background: linear-gradient(135deg, #a855f7, #ec4899);
            padding: 0.875rem 2rem;
            border-radius: 3rem;
            color: white;
            text-decoration: none;
            font-weight: 600;
            transition: transform 0.3s;
        }

        .cta-button:hover {
            transform: translateY(-2px);
        }

        /* Info Section */
        .info-section {
            background: rgba(255, 255, 255, 0.03);
            border-radius: 1.5rem;
            padding: 2rem;
            text-align: center;
        }

        .info-section h3 {
            margin-bottom: 1rem;
            color: #a855f7;
        }

        .info-section p {
            color: rgba(255, 255, 255, 0.6);
            line-height: 1.6;
        }

        @media (max-width: 768px) {
            .main-container { padding: 1rem; }
            .hero h1 { font-size: 2rem; }
            .hero-stats { gap: 1rem; }
            .stat-item { padding: 0.75rem 1rem; min-width: 90px; }
            .stat-number { font-size: 1.4rem; }
            .section-title { font-size: 1.5rem; }
            .cta-section { padding: 2rem; }
            .cta-section h2 { font-size: 1.5rem; }
            .steps-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
    <div class="main-container">
        <!-- Hero Section -->
        <div class="hero">
            <h1>Audio trimming, made simple</h1>
            <p>One polished workspace for precise cuts across all your favorite audio formats.</p>
            
            <div class="hero-stats">
                <div class="stat-item">
                    <div class="stat-number">6</div>
                    <div class="stat-label">Audio Formats</div>
                </div>
                <div class="stat-item">
                    <div class="stat-number">50MB</div>
                    <div class="stat-label">Max File Size</div>
                </div>
                <div class="stat-item">
                    <div class="stat-number">1 Hour</div>
                    <div class="stat-label">Auto Deletion</div>
                </div>
                <div class="stat-item">
                    <div class="stat-number">0</div>
                    <div class="stat-label">Sign-ups Required</div>
                </div>
            </div>
        </div>

        <div class="tool-launch-card">
            <div class="tool-launch-copy">
                <h2>One tool. Every supported format.</h2>
                <p>Upload once, shape your selection on the waveform, and download without changing your original format.</p>
                <div class="tool-launch-formats">MP3 · AAC · M4A · WAV · FLAC · OGG</div>
            </div>
            <a href="trimmer" class="tool-launch-link"><i class="fas fa-wave-square"></i> Open Audio Trimmer</a>
        </div>

        <!-- Features Section -->
        <div class="features-section">
            <h2 class="section-title">Why Choose Audio Trimmer Pro?</h2>
            <div class="features-grid">
                <div class="feature-card">
                    <div class="feature-icon">⚡</div>
                    <h3>Lightning Fast</h3>
                    <p>Process your files in seconds with optimized FFmpeg backend. No waiting around.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">🔒</div>
                    <h3>Temporary Processing</h3>
                    <p>Uploaded files are automatically removed after one hour and are not kept as permanent storage.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">🎧</div>
                    <h3>Original Format</h3>
                    <p>Your trimmed download stays in the same audio format as the file you uploaded.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">🌍</div>
                    <h3>No Registration</h3>
                    <p>Use instantly without signing up. Free and always will be.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">📱</div>
                    <h3>Mobile Friendly</h3>
                    <p>Fully responsive design that works perfectly on all devices.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">🎨</div>
                    <h3>Visual Waveform</h3>
                    <p>Interactive waveform with draggable handles for precise trimming.</p>
                </div>
            </div>
        </div>

        <!-- How It Works Section -->
        <div class="how-it-works">
            <h2 class="section-title">How It Works</h2>
            <div class="steps-grid">
                <div class="step">
                    <div class="step-number">1</div>
                    <h4>Upload Your Audio</h4>
                    <p>Click or drag & drop your audio file. Supports MP3, AAC, WAV, FLAC, OGG, M4A.</p>
                </div>
                <div class="step">
                    <div class="step-number">2</div>
                    <h4>Select Region</h4>
                    <p>Click on waveform or drag pink handles to choose the part you want to keep.</p>
                </div>
                <div class="step">
                    <div class="step-number">3</div>
                    <h4>Trim & Download</h4>
                    <p>Click "Trim Selected Region" and download your perfectly cut audio.</p>
                </div>
            </div>
        </div>

        <!-- Testimonials Section -->
        <div class="testimonials-section">
            <h2 class="section-title">What Users Say</h2>
            <div class="testimonials-grid">
                <div class="testimonial-card">
                    <div class="testimonial-text">"Best audio trimmer I've used! The waveform visualization makes it so easy to get exactly the part I want."</div>
                    <div class="testimonial-author">
                        <div class="author-avatar">JD</div>
                        <div class="author-info">
                            <h5>John Doe</h5>
                            <p>Podcast Producer</p>
                        </div>
                    </div>
                </div>
                <div class="testimonial-card">
                    <div class="testimonial-text">"Finally a tool that supports FLAC! Lossless trimming without quality loss. Perfect for my music collection."</div>
                    <div class="testimonial-author">
                        <div class="author-avatar">SA</div>
                        <div class="author-info">
                            <h5>Sarah Adams</h5>
                            <p>Audiophile</p>
                        </div>
                    </div>
                </div>
                <div class="testimonial-card">
                    <div class="testimonial-text">"Super fast and easy to use. The drag handles are precise and the interface is beautiful. Highly recommend!"</div>
                    <div class="testimonial-author">
                        <div class="author-avatar">MC</div>
                        <div class="author-info">
                            <h5>Michael Chen</h5>
                            <p>Content Creator</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- CTA Section -->
        <div class="cta-section">
            <h2>Ready to Trim Your Audio?</h2>
            <p>Upload your audio and make a precise cut in one simple workspace.</p>
            <a href="trimmer" class="cta-button">
                <i class="fas fa-scissors"></i> Get Started Now
            </a>
        </div>

        <!-- Info Section -->
        <div class="info-section">
            <h3><i class="fas fa-info-circle"></i> About Multi-Format Support</h3>
            <p>All trimming operations are powered by FFmpeg, the industry-standard multimedia framework.
               Your files are temporarily processed and automatically deleted after 1 hour.
               Supports audio files up to 50MB while preserving their original format.</p>
        </div>
    </div>

    <%@ include file="footer.jsp" %>
</body>
</html>