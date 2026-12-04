<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>About Us - Audio Trimmer Pro | Professional Audio Trimming Tool</title>
    <meta name="description" content="Learn about Audio Trimmer Pro - a professional, free online audio trimming tool supporting MP3, AAC, WAV, FLAC, OGG, and M4A formats. 50,000+ files processed.">
    <meta name="keywords" content="about audio trimmer, free MP3 cutter, audio editing tool, online audio trimmer">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Inter', sans-serif; background: linear-gradient(135deg, #0f172a 0%, #1e1b4b 100%); min-height: 100vh; color: #fff; }
        .main-container { max-width: 1200px; margin: 0 auto; padding: 2rem; }
        .page-header { text-align: center; margin-bottom: 3rem; }
        .page-header h1 { font-size: 3rem; font-weight: 800; background: linear-gradient(135deg, #fff, #a855f7); -webkit-background-clip: text; background-clip: text; color: transparent; margin-bottom: 1rem; }
        .page-header p { color: rgba(255, 255, 255, 0.7); max-width: 700px; margin: 0 auto; }
        .content-card { background: rgba(255, 255, 255, 0.05); backdrop-filter: blur(20px); border-radius: 1.5rem; border: 1px solid rgba(255, 255, 255, 0.1); overflow: hidden; margin-bottom: 2rem; }
        .card-header { padding: 1.5rem; background: rgba(0, 0, 0, 0.3); border-bottom: 1px solid rgba(255, 255, 255, 0.1); }
        .card-header h2 { font-size: 1.5rem; display: flex; align-items: center; gap: 0.75rem; }
        .card-header h2 i { color: #a855f7; }
        .card-body { padding: 2rem; }
        .about-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 2rem; }
        .feature-item { text-align: center; padding: 1.5rem; background: rgba(255, 255, 255, 0.03); border-radius: 1rem; transition: transform 0.3s; }
        .feature-item:hover { transform: translateY(-5px); background: rgba(255, 255, 255, 0.05); }
        .feature-icon { font-size: 2.5rem; color: #a855f7; margin-bottom: 1rem; }
        .feature-item h3 { margin-bottom: 0.75rem; font-size: 1.2rem; }
        .feature-item p { color: rgba(255, 255, 255, 0.6); font-size: 0.9rem; line-height: 1.6; }
        .stats-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 2rem; text-align: center; margin: 1rem 0; }
        .stat-number { font-size: 2.5rem; font-weight: 800; color: #a855f7; }
        .stat-label { color: rgba(255, 255, 255, 0.6); font-size: 0.9rem; margin-top: 0.5rem; }
        .tech-stack { display: flex; flex-wrap: wrap; gap: 1rem; justify-content: center; margin-top: 1rem; }
        .tech-badge { background: rgba(168, 85, 247, 0.2); padding: 0.5rem 1rem; border-radius: 2rem; font-size: 0.85rem; border: 1px solid rgba(168, 85, 247, 0.3); transition: all 0.3s; }
        .tech-badge:hover { transform: translateY(-2px); background: rgba(168, 85, 247, 0.3); }
        .mission-text { font-size: 1.1rem; line-height: 1.8; color: rgba(255, 255, 255, 0.8); text-align: center; max-width: 800px; margin: 0 auto; }
        @media (max-width: 768px) {
            .main-container { padding: 1rem; }
            .page-header h1 { font-size: 2rem; }
            .card-body { padding: 1.5rem; }
            .stats-grid { gap: 1rem; }
            .stat-number { font-size: 1.8rem; }
        }
    </style>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/site-theme.css">
</head>
<body>
    <%@ include file="header.jsp" %>
    <div class="main-container">
        <div class="page-header">
            <h1>About Audio Trimmer Pro</h1>
            <p>Professional, free, and secure audio trimming for everyone</p>
        </div>

        <div class="content-card">
            <div class="card-header">
                <h2><i class="fas fa-info-circle"></i> Our Mission</h2>
            </div>
            <div class="card-body">
                <p class="mission-text">Audio Trimmer Pro was created with a simple mission: to provide a professional-grade audio trimming tool that is completely free, easy to use, and respects your privacy. Whether you're a podcaster, musician, content creator, or just someone who needs to cut a song, we're here to help.</p>
                <p class="mission-text" style="margin-top: 1rem;">Our tool is powered by FFmpeg, the industry-standard multimedia framework, ensuring high-quality results with every trim. All processing happens on our secure servers, and your files are automatically deleted after 1 hour.</p>
            </div>
        </div>

        <div class="content-card">
            <div class="card-header">
                <h2><i class="fas fa-star"></i> Why Choose Us?</h2>
            </div>
            <div class="card-body">
                <div class="about-grid">
                    <div class="feature-item">
                        <div class="feature-icon"><i class="fas fa-cut"></i></div>
                        <h3>Precision Trimming</h3>
                        <p>Visual waveform editor with draggable handles for pixel-perfect audio cuts</p>
                    </div>
                    <div class="feature-item">
                        <div class="feature-icon"><i class="fas fa-file-audio"></i></div>
                        <h3>6+ Audio Formats</h3>
                        <p>Support for MP3, AAC, WAV, FLAC, OGG, and M4A formats</p>
                    </div>
                    <div class="feature-item">
                        <div class="feature-icon"><i class="fas fa-lock"></i></div>
                        <h3>100% Secure</h3>
                        <p>Files auto-delete after 1 hour. No permanent storage.</p>
                    </div>
                    <div class="feature-item">
                        <div class="feature-icon"><i class="fas fa-bolt"></i></div>
                        <h3>Lightning Fast</h3>
                        <p>Powered by FFmpeg for rapid processing without quality loss</p>
                    </div>
                    <div class="feature-item">
                        <div class="feature-icon"><i class="fas fa-mobile-alt"></i></div>
                        <h3>Mobile Friendly</h3>
                        <p>Fully responsive design that works on all devices</p>
                    </div>
                    <div class="feature-item">
                        <div class="feature-icon"><i class="fas fa-gem"></i></div>
                        <h3>Completely Free</h3>
                        <p>No registration, no subscription, no hidden costs</p>
                    </div>
                </div>
            </div>
        </div>

        <div class="content-card">
            <div class="card-header">
                <h2><i class="fas fa-chart-line"></i> Our Impact</h2>
            </div>
            <div class="card-body">
                <div class="stats-grid">
                    <div>
                        <div class="stat-number">50,000+</div>
                        <div class="stat-label">Files Processed</div>
                    </div>
                    <div>
                        <div class="stat-number">6</div>
                        <div class="stat-label">Formats Supported</div>
                    </div>
                    <div>
                        <div class="stat-number">50MB</div>
                        <div class="stat-label">Max File Size</div>
                    </div>
                    <div>
                        <div class="stat-number">24/7</div>
                        <div class="stat-label">Availability</div>
                    </div>
                </div>
            </div>
        </div>

        <div class="content-card">
            <div class="card-header">
                <h2><i class="fas fa-cogs"></i> Powered By</h2>
            </div>
            <div class="card-body">
                <div class="tech-stack">
                    <span class="tech-badge"><i class="fab fa-java"></i> Java Servlets</span>
                    <span class="tech-badge"><i class="fas fa-waveform"></i> FFmpeg</span>
                    <span class="tech-badge"><i class="fab fa-js"></i> WaveSurfer.js</span>
                    <span class="tech-badge"><i class="fas fa-docker"></i> Docker</span>
                    <span class="tech-badge"><i class="fas fa-cloud"></i> Render Cloud</span>
                    <span class="tech-badge"><i class="fab fa-html5"></i> HTML5/CSS3</span>
                </div>
                <p style="margin-top: 1.5rem; color: rgba(255, 255, 255, 0.6); font-size: 0.9rem; text-align: center;">Built with modern technologies to ensure reliability and performance</p>
            </div>
        </div>
    </div>

    <%@ include file="footer.jsp" %>
</body>
</html>