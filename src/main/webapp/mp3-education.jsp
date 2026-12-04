<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>MP3 Format Guide - Complete Guide to MP3 Audio | Audio Trimmer Pro</title>
    <meta name="description" content="Complete guide to MP3 audio format: history, bitrates, quality comparison, and best practices. Learn everything about MP3 files and how to trim them professionally.">
    <meta name="keywords" content="MP3 format, MP3 guide, MP3 bitrate, MP3 quality, audio compression, MP3 vs AAC, MP3 trimming">
    <meta property="og:title" content="MP3 Format Guide - Complete Guide to MP3 Audio">
    <meta property="og:description" content="Learn everything about MP3 audio format - history, bitrates, quality, and best practices for professional audio trimming.">
    <meta property="og:type" content="article">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Inter', sans-serif; background: linear-gradient(135deg, #0f172a 0%, #1e1b4b 100%); min-height: 100vh; color: #fff; }
        .main-container { max-width: 1200px; margin: 0 auto; padding: 2rem; }
        .hero { background: linear-gradient(135deg, rgba(16, 185, 129, 0.2), rgba(16, 185, 129, 0.05)); border-radius: 2rem; padding: 3rem; text-align: center; margin-bottom: 2rem; border: 1px solid rgba(16, 185, 129, 0.3); }
        .hero h1 { font-size: 3rem; font-weight: 800; background: linear-gradient(135deg, #fff, #10b981); -webkit-background-clip: text; background-clip: text; color: transparent; margin-bottom: 1rem; }
        .hero-badge { display: inline-block; background: rgba(16, 185, 129, 0.2); padding: 0.5rem 1rem; border-radius: 2rem; font-size: 0.9rem; color: #10b981; margin-top: 1rem; }
        .content-grid { display: grid; grid-template-columns: 2fr 1fr; gap: 2rem; margin-bottom: 2rem; }
        .info-card { background: rgba(255, 255, 255, 0.05); backdrop-filter: blur(20px); border-radius: 1.5rem; border: 1px solid rgba(255, 255, 255, 0.1); padding: 2rem; margin-bottom: 1.5rem; }
        .info-card h2 { font-size: 1.5rem; margin-bottom: 1.5rem; display: flex; align-items: center; gap: 0.75rem; }
        .info-card h2 i { color: #10b981; }
        .info-card p { line-height: 1.7; color: rgba(255, 255, 255, 0.8); margin-bottom: 1rem; }
        .specs-list { list-style: none; }
        .specs-list li { padding: 0.75rem 0; border-bottom: 1px solid rgba(255, 255, 255, 0.1); display: flex; justify-content: space-between; }
        .specs-list li strong { color: #10b981; }
        .pros-cons { display: grid; grid-template-columns: 1fr 1fr; gap: 1rem; margin-top: 1rem; }
        .pros { background: rgba(16, 185, 129, 0.1); border-left: 3px solid #10b981; padding: 1rem; border-radius: 1rem; }
        .cons { background: rgba(239, 68, 68, 0.1); border-left: 3px solid #ef4444; padding: 1rem; border-radius: 1rem; }
        .pros h3, .cons h3 { margin-bottom: 0.75rem; }
        .pros ul, .cons ul { margin-left: 1.25rem; color: rgba(255, 255, 255, 0.7); }
        .cta-button { display: inline-flex; align-items: center; gap: 0.75rem; background: linear-gradient(135deg, #10b981, #059669); color: white; padding: 1rem 2rem; border-radius: 3rem; text-decoration: none; font-weight: 600; transition: transform 0.3s; margin-top: 1rem; }
        .cta-button:hover { transform: translateY(-2px); }
        .related-formats { display: grid; grid-template-columns: repeat(auto-fit, minmax(150px, 1fr)); gap: 1rem; margin-top: 1rem; }
        .format-link { background: rgba(255, 255, 255, 0.03); padding: 1rem; border-radius: 1rem; text-align: center; text-decoration: none; transition: all 0.3s; color: white; display: block; }
        .format-link:hover { transform: translateY(-3px); background: rgba(255, 255, 255, 0.08); }
        .table-responsive { overflow-x: auto; margin: 1rem 0; }
        .bitrate-table { width: 100%; border-collapse: collapse; }
        .bitrate-table th, .bitrate-table td { padding: 0.75rem; text-align: left; border-bottom: 1px solid rgba(255, 255, 255, 0.1); }
        .bitrate-table th { color: #10b981; font-weight: 600; }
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
            <i class="fas fa-music" style="font-size: 4rem; color: #10b981; margin-bottom: 1rem; display: inline-block;"></i>
            <h1>MP3 Audio Format Guide</h1>
            <p>The world's most popular audio format - everything you need to know about MP3 files</p>
            <div class="hero-badge">🎵 MP3 | .mp3 | Up to 320kbps | Universal Compatibility</div>
        </div>

        <div class="content-grid">
            <div>
                <div class="info-card">
                    <h2><i class="fas fa-history"></i> History & Evolution of MP3</h2>
                    <p>MP3 (MPEG-1 Audio Layer 3) was developed in the early 1990s by the Fraunhofer Society in Germany. It revolutionized digital music by making it possible to compress audio files to about 10% of their original size while maintaining near-CD quality.</p>
                    <p>The format became the standard for digital music distribution in the late 1990s and early 2000s, powering the digital music revolution through platforms like Napster, iTunes, and countless MP3 players, including the iconic iPod. Today, MP3 remains the most widely supported audio format globally.</p>
                </div>

                <div class="info-card">
                    <h2><i class="fas fa-chart-line"></i> Understanding MP3 Bitrates</h2>
                    <p>MP3 quality is determined by bitrate - the amount of data processed per second:</p>
                    <div class="table-responsive">
                        <table class="bitrate-table">
                            <thead><tr><th>Bitrate</th><th>Quality</th><th>Best For</th></tr></thead>
                            <tbody>
                                <tr><td><strong>320 kbps</strong></td><td>Highest quality</td><td>Music listening, archiving</td></tr>
                                <tr><td><strong>256 kbps</strong></td><td>Excellent quality</td><td>High-quality music</td></tr>
                                <tr><td><strong>192 kbps</strong></td><td>Good quality</td><td>Standard music listening</td></tr>
                                <tr><td><strong>128 kbps</strong></td><td>Acceptable quality</td><td>Casual listening, podcasts</td></tr>
                                <tr><td><strong>96 kbps</strong></td><td>Lower quality</td><td>Speech, audiobooks</td></tr>
                            </tbody>
                        </table>
                    </div>
                </div>

                <div class="info-card">
                    <h2><i class="fas fa-balance-scale"></i> Pros & Cons of MP3</h2>
                    <div class="pros-cons">
                        <div class="pros">
                            <h3><i class="fas fa-check-circle"></i> Advantages</h3>
                            <ul>
                                <li>Universal compatibility across all devices</li>
                                <li>Excellent compression ratio (90% size reduction)</li>
                                <li>Small file sizes for easy sharing</li>
                                <li>Widely supported by all software and hardware</li>
                                <li>Good enough quality for most listeners</li>
                            </ul>
                        </div>
                        <div class="cons">
                            <h3><i class="fas fa-times-circle"></i> Disadvantages</h3>
                            <ul>
                                <li>Lossy compression loses some audio data</li>
                                <li>Not suitable for professional editing/mastering</li>
                                <li>Older codec compared to AAC/Opus</li>
                                <li>Limited to 48kHz sample rate</li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>

            <div>
                <div class="info-card">
                    <h2><i class="fas fa-cog"></i> Technical Specifications</h2>
                    <ul class="specs-list">
                        <li><strong>File Extension</strong> .mp3</li>
                        <li><strong>Bitrate Range</strong> 32 - 320 kbps</li>
                        <li><strong>Sample Rate</strong> 16 kHz - 48 kHz</li>
                        <li><strong>Channels</strong> Mono, Stereo, Joint Stereo</li>
                        <li><strong>MIME Type</strong> audio/mpeg</li>
                        <li><strong>Developed By</strong> Fraunhofer Society</li>
                        <li><strong>Year Introduced</strong> 1993</li>
                        <li><strong>License</strong> Patented (now expired)</li>
                    </ul>
                </div>

                <div class="info-card">
                    <h2><i class="fas fa-lightbulb"></i> Best Use Cases</h2>
                    <ul style="margin-left: 1.25rem; color: rgba(255,255,255,0.8); line-height: 1.8;">
                        <li>🎵 Music listening and personal collections</li>
                        <li>📱 Portable music players and smartphones</li>
                        <li>🌐 Web audio and streaming</li>
                        <li>📚 Podcast distribution</li>
                        <li>💾 Archiving with space constraints</li>
                        <li>🎧 Audiobooks and spoken word content</li>
                    </ul>
                </div>

                <div class="info-card" style="text-align: center; background: linear-gradient(135deg, rgba(16,185,129,0.15), rgba(16,185,129,0.05));">
                    <i class="fas fa-cut" style="font-size: 3rem; color: #10b981; margin-bottom: 1rem; display: inline-block;"></i>
                    <h2>Ready to Trim Your MP3?</h2>
                    <p>Cut, edit, and perfect your MP3 files with our professional trimmer. Lossless quality, fast processing.</p>
                    <a href="mp3" class="cta-button">
                        <i class="fas fa-scissors"></i> Try MP3 Trimmer Now
                    </a>
                </div>
            </div>
        </div>

        <div class="info-card">
            <h2><i class="fas fa-link"></i> Explore Other Audio Formats</h2>
            <div class="related-formats">
                <a href="aac-guide" class="format-link" style="border-top: 3px solid #3b82f6;"><i class="fas fa-headphones" style="color: #3b82f6;"></i><div>AAC Guide</div></a>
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