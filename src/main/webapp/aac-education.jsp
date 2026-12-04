<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>AAC Format Guide - Advanced Audio Coding | Audio Trimmer Pro</title>
    <meta name="description" content="Complete guide to AAC (Advanced Audio Coding): the modern audio format used by Apple, YouTube, and streaming services. Learn about AAC quality, bitrates, and benefits.">
    <meta name="keywords" content="AAC format, AAC audio, Advanced Audio Coding, AAC vs MP3, AAC bitrate, Apple Music format, YouTube audio">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Inter', sans-serif; background: linear-gradient(135deg, #0f172a 0%, #1e1b4b 100%); min-height: 100vh; color: #fff; }
        .main-container { max-width: 1200px; margin: 0 auto; padding: 2rem; }
        .hero { background: linear-gradient(135deg, rgba(59, 130, 246, 0.2), rgba(59, 130, 246, 0.05)); border-radius: 2rem; padding: 3rem; text-align: center; margin-bottom: 2rem; border: 1px solid rgba(59, 130, 246, 0.3); }
        .hero h1 { font-size: 3rem; font-weight: 800; background: linear-gradient(135deg, #fff, #3b82f6); -webkit-background-clip: text; background-clip: text; color: transparent; margin-bottom: 1rem; }
        .hero-badge { display: inline-block; background: rgba(59, 130, 246, 0.2); padding: 0.5rem 1rem; border-radius: 2rem; font-size: 0.9rem; color: #3b82f6; margin-top: 1rem; }
        .content-grid { display: grid; grid-template-columns: 2fr 1fr; gap: 2rem; margin-bottom: 2rem; }
        .info-card { background: rgba(255, 255, 255, 0.05); backdrop-filter: blur(20px); border-radius: 1.5rem; border: 1px solid rgba(255, 255, 255, 0.1); padding: 2rem; margin-bottom: 1.5rem; }
        .info-card h2 { font-size: 1.5rem; margin-bottom: 1.5rem; display: flex; align-items: center; gap: 0.75rem; }
        .info-card h2 i { color: #3b82f6; }
        .info-card p { line-height: 1.7; color: rgba(255, 255, 255, 0.8); margin-bottom: 1rem; }
        .specs-list { list-style: none; }
        .specs-list li { padding: 0.75rem 0; border-bottom: 1px solid rgba(255, 255, 255, 0.1); display: flex; justify-content: space-between; }
        .specs-list li strong { color: #3b82f6; }
        .pros-cons { display: grid; grid-template-columns: 1fr 1fr; gap: 1rem; margin-top: 1rem; }
        .pros { background: rgba(59, 130, 246, 0.1); border-left: 3px solid #3b82f6; padding: 1rem; border-radius: 1rem; }
        .cons { background: rgba(239, 68, 68, 0.1); border-left: 3px solid #ef4444; padding: 1rem; border-radius: 1rem; }
        .cta-button { display: inline-flex; align-items: center; gap: 0.75rem; background: linear-gradient(135deg, #3b82f6, #2563eb); color: white; padding: 1rem 2rem; border-radius: 3rem; text-decoration: none; font-weight: 600; transition: transform 0.3s; margin-top: 1rem; }
        .cta-button:hover { transform: translateY(-2px); }
        .related-formats { display: grid; grid-template-columns: repeat(auto-fit, minmax(150px, 1fr)); gap: 1rem; margin-top: 1rem; }
        .format-link { background: rgba(255, 255, 255, 0.03); padding: 1rem; border-radius: 1rem; text-align: center; text-decoration: none; transition: all 0.3s; color: white; display: block; }
        .format-link:hover { transform: translateY(-3px); background: rgba(255, 255, 255, 0.08); }
        .comparison-table { width: 100%; border-collapse: collapse; margin: 1rem 0; }
        .comparison-table th, .comparison-table td { padding: 0.75rem; text-align: left; border-bottom: 1px solid rgba(255, 255, 255, 0.1); }
        .comparison-table th { color: #3b82f6; }
        @media (max-width: 768px) {
            .main-container { padding: 1rem; }
            .hero { padding: 2rem; }
            .hero h1 { font-size: 1.8rem; }
            .content-grid { grid-template-columns: 1fr; }
        }
    </style>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/site-theme.css">
</head>
<body>
    <%@ include file="header.jsp" %>
    <div class="main-container">
        <div class="hero">
            <i class="fas fa-headphones" style="font-size: 4rem; color: #3b82f6; margin-bottom: 1rem; display: inline-block;"></i>
            <h1>AAC Audio Format Guide</h1>
            <p>Advanced Audio Coding - The modern standard for high-quality digital audio used by Apple, YouTube, and streaming services</p>
            <div class="hero-badge">🎧 AAC | .aac .m4a | Superior to MP3 | Up to 96kHz</div>
        </div>

        <div class="content-grid">
            <div>
                <div class="info-card">
                    <h2><i class="fas fa-history"></i> History & Evolution of AAC</h2>
                    <p>AAC (Advanced Audio Coding) was developed in 1997 as the successor to MP3. It was designed by a consortium including Fraunhofer Institute, AT&T, Dolby, and Sony to be the next-generation audio codec for MPEG-2 and MPEG-4 standards.</p>
                    <p>AAC became widely adopted as the standard for Apple's iTunes and iPod, YouTube, and modern streaming services like Spotify, Apple Music, and Netflix. It offers better sound quality than MP3 at the same bitrate, making it the preferred choice for high-quality audio streaming.</p>
                </div>

                <div class="info-card">
                    <h2><i class="fas fa-chart-line"></i> AAC vs MP3: Quality Comparison</h2>
                    <div class="table-responsive">
                        <table class="comparison-table">
                            <thead><tr><th>AAC Bitrate</th><th>Equivalent MP3 Quality</th><th>File Size Savings</th></tr></thead>
                            <tbody>
                                <tr><td><strong>256 kbps</strong></td><td>≈ 320 kbps MP3</td><td>20% smaller</td></tr>
                                <tr><td><strong>192 kbps</strong></td><td>≈ 256 kbps MP3</td><td>25% smaller</td></tr>
                                <tr><td><strong>128 kbps</strong></td><td>≈ 192 kbps MP3</td><td>33% smaller</td></tr>
                                <tr><td><strong>96 kbps</strong></td><td>≈ 128 kbps MP3</td><td>25% smaller</td></tr>
                            </tbody>
                        </table>
                    </div>
                    <p style="margin-top: 1rem;">AAC achieves superior quality at lower bitrates, making it more efficient for streaming and storage.</p>
                </div>

                <div class="info-card">
                    <h2><i class="fas fa-balance-scale"></i> Pros & Cons of AAC</h2>
                    <div class="pros-cons">
                        <div class="pros">
                            <h3><i class="fas fa-check-circle"></i> Advantages</h3>
                            <ul>
                                <li>Better quality than MP3 at same bitrate</li>
                                <li>Native format for Apple devices and iTunes</li>
                                <li>Supports up to 96kHz sample rate</li>
                                <li>Multichannel audio support (5.1 surround)</li>
                                <li>Used by YouTube, Netflix, Spotify, Apple Music</li>
                                <li>More efficient compression algorithm</li>
                            </ul>
                        </div>
                        <div class="cons">
                            <h3><i class="fas fa-times-circle"></i> Disadvantages</h3>
                            <ul>
                                <li>Less universal than MP3 (but widely supported)</li>
                                <li>Lossy compression like MP3</li>
                                <li>Older devices may not support it</li>
                                <li>Patent licensing (though now mostly expired)</li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>

            <div>
                <div class="info-card">
                    <h2><i class="fas fa-cog"></i> Technical Specifications</h2>
                    <ul class="specs-list">
                        <li><strong>File Extensions</strong> .aac, .m4a, .mp4</li>
                        <li><strong>Bitrate Range</strong> 8 - 529 kbps</li>
                        <li><strong>Sample Rate</strong> 8 kHz - 96 kHz</li>
                        <li><strong>Channels</strong> Up to 48 channels (7.1 surround)</li>
                        <li><strong>MIME Type</strong> audio/aac, audio/mp4</li>
                        <li><strong>Developed By</strong> MPEG Consortium</li>
                        <li><strong>Year Introduced</strong> 1997</li>
                        <li><strong>Standard</strong> MPEG-2/MPEG-4</li>
                    </ul>
                </div>

                <div class="info-card">
                    <h2><i class="fas fa-lightbulb"></i> Best Use Cases</h2>
                    <ul style="margin-left: 1.25rem; color: rgba(255,255,255,0.8); line-height: 1.8;">
                        <li>🍎 Apple Music and iTunes purchases</li>
                        <li>📺 YouTube and Netflix audio streams</li>
                        <li>🎧 High-quality music streaming services</li>
                        <li>📱 iPhone and iPad ringtones and audio</li>
                        <li>🎬 Video content audio tracks (MP4 container)</li>
                        <li>📻 Internet radio broadcasting</li>
                    </ul>
                </div>

                <div class="info-card" style="text-align: center; background: linear-gradient(135deg, rgba(59,130,246,0.15), rgba(59,130,246,0.05));">
                    <i class="fas fa-cut" style="font-size: 3rem; color: #3b82f6; margin-bottom: 1rem; display: inline-block;"></i>
                    <h2>Ready to Trim Your AAC Files?</h2>
                    <p>Edit your AAC and M4A files with our professional audio trimmer. Lossless quality, fast processing.</p>
                    <a href="aac" class="cta-button">
                        <i class="fas fa-scissors"></i> Try AAC Trimmer Now
                    </a>
                </div>
            </div>
        </div>

        <div class="info-card">
            <h2><i class="fas fa-link"></i> Explore Other Audio Formats</h2>
            <div class="related-formats">
                <a href="mp3-guide" class="format-link" style="border-top: 3px solid #10b981;"><i class="fas fa-music" style="color: #10b981;"></i><div>MP3 Guide</div></a>
                <a href="wav-guide" class="format-link" style="border-top: 3px solid #f59e0b;"><i class="fas fa-compact-disc" style="color: #f59e0b;"></i><div>WAV Guide</div></a>
                <a href="flac-guide" class="format-link" style="border-top: 3px solid #ef4444;"><i class="fas fa-star" style="color: #ef4444;"></i><div>FLAC Guide</div></a>
                <a href="ogg-guide" class="format-link" style="border-top: 3px solid #8b5cf6;"><i class="fas fa-microphone-alt" style="color: #8b5cf6;"></i><div>OGG Guide</div></a>
                <a href="m4a-guide" class="format-link" style="border-top: 3px solid #ec4899;"><i class="fab fa-apple" style="color: #ec4899;"></i><div>M4A Guide</div></a>
            </div>
        </div>
    </div>

    <%@ include file="footer.jsp" %>
</body>
</html>