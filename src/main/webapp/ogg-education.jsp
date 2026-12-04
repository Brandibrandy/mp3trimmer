<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>OGG Format Guide - Open Source Audio | Audio Trimmer Pro</title>
    <meta name="description" content="Complete guide to OGG Vorbis audio format: open source, patent-free audio used in gaming and streaming. Learn about OGG quality, bitrates, and benefits.">
    <meta name="keywords" content="OGG format, OGG Vorbis, open source audio, gaming audio, streaming audio, OGG vs MP3">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Inter', sans-serif; background: linear-gradient(135deg, #0f172a 0%, #1e1b4b 100%); min-height: 100vh; color: #fff; }
        .main-container { max-width: 1200px; margin: 0 auto; padding: 2rem; }
        .hero { background: linear-gradient(135deg, rgba(139, 92, 246, 0.2), rgba(139, 92, 246, 0.05)); border-radius: 2rem; padding: 3rem; text-align: center; margin-bottom: 2rem; border: 1px solid rgba(139, 92, 246, 0.3); }
        .hero h1 { font-size: 3rem; font-weight: 800; background: linear-gradient(135deg, #fff, #8b5cf6); -webkit-background-clip: text; background-clip: text; color: transparent; margin-bottom: 1rem; }
        .hero-badge { display: inline-block; background: rgba(139, 92, 246, 0.2); padding: 0.5rem 1rem; border-radius: 2rem; font-size: 0.9rem; color: #8b5cf6; margin-top: 1rem; }
        .content-grid { display: grid; grid-template-columns: 2fr 1fr; gap: 2rem; margin-bottom: 2rem; }
        .info-card { background: rgba(255, 255, 255, 0.05); backdrop-filter: blur(20px); border-radius: 1.5rem; border: 1px solid rgba(255, 255, 255, 0.1); padding: 2rem; margin-bottom: 1.5rem; }
        .info-card h2 { font-size: 1.5rem; margin-bottom: 1.5rem; display: flex; align-items: center; gap: 0.75rem; }
        .info-card h2 i { color: #8b5cf6; }
        .specs-list li strong { color: #8b5cf6; }
        .pros { background: rgba(139, 92, 246, 0.1); border-left: 3px solid #8b5cf6; }
        .cta-button { background: linear-gradient(135deg, #8b5cf6, #7c3aed); }
        @media (max-width: 768px) {
            .main-container { padding: 1rem; }
            .hero { padding: 2rem; }
            .hero h1 { font-size: 1.8rem; }
            .content-grid { grid-template-columns: 1fr; }
        }
        .info-card p { line-height: 1.7; color: rgba(255, 255, 255, 0.8); margin-bottom: 1rem; }
        .specs-list { list-style: none; }
        .specs-list li { padding: 0.75rem 0; border-bottom: 1px solid rgba(255, 255, 255, 0.1); display: flex; justify-content: space-between; }
        .pros-cons { display: grid; grid-template-columns: 1fr 1fr; gap: 1rem; margin-top: 1rem; }
        .cons { background: rgba(239, 68, 68, 0.1); border-left: 3px solid #ef4444; padding: 1rem; border-radius: 1rem; }
        .pros h3, .cons h3 { margin-bottom: 0.75rem; }
        .pros ul, .cons ul { margin-left: 1.25rem; color: rgba(255, 255, 255, 0.7); }
        .related-formats { display: grid; grid-template-columns: repeat(auto-fit, minmax(150px, 1fr)); gap: 1rem; margin-top: 1rem; }
        .format-link { background: rgba(255, 255, 255, 0.03); padding: 1rem; border-radius: 1rem; text-align: center; text-decoration: none; transition: all 0.3s; color: white; display: block; }
        .format-link:hover { transform: translateY(-3px); background: rgba(255, 255, 255, 0.08); }
    </style>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/site-theme.css">
</head>
<body>
    <%@ include file="header.jsp" %>
    <div class="main-container">
        <div class="hero">
            <i class="fas fa-microphone-alt" style="font-size: 4rem; color: #8b5cf6; margin-bottom: 1rem; display: inline-block;"></i>
            <h1>OGG Vorbis Format Guide</h1>
            <p>Open source, patent-free audio for the modern web, gaming, and streaming platforms</p>
            <div class="hero-badge">🎙️ OGG Vorbis | .ogg | Open Source | Patent-Free | Up to 500kbps</div>
        </div>

        <div class="content-grid">
            <div>
                <div class="info-card">
                    <h2><i class="fas fa-history"></i> History & Evolution of OGG</h2>
                    <p>OGG Vorbis was developed by the Xiph.Org Foundation as a free, open-source alternative to proprietary audio formats like MP3 and AAC. Released in 2000, it was designed to be completely patent-free, making it ideal for open-source projects and gaming.</p>
                    <p>Today, OGG is widely used in video games (Minecraft, World of Warcraft), streaming platforms, and as the default audio format for many Linux distributions. It delivers excellent quality at lower bitrates and remains completely free of licensing fees.</p>
                </div>

                <div class="info-card">
                    <h2><i class="fas fa-chart-line"></i> Quality Settings (Quality Scale)</h2>
                    <p>OGG Vorbis uses a quality scale (-q) from -1 to 10 instead of fixed bitrates:</p>
                    <ul style="margin-left: 1.5rem; margin-top: 1rem; color: rgba(255,255,255,0.8);">
                        <li><strong>q0 (64 kbps)</strong> - Lower quality, suitable for speech and podcasts</li>
                        <li><strong>q3 (112 kbps)</strong> - Good quality for casual listening</li>
                        <li><strong>q5 (160 kbps)</strong> - Excellent quality, transparent for most listeners</li>
                        <li><strong>q8 (256 kbps)</strong> - Very high quality, near-lossless</li>
                        <li><strong>q9-10 (320-500 kbps)</strong> - Maximum quality, virtually lossless</li>
                    </ul>
                </div>

                <div class="info-card">
                    <h2><i class="fas fa-balance-scale"></i> Pros & Cons of OGG</h2>
                    <div class="pros-cons">
                        <div class="pros">
                            <h3><i class="fas fa-check-circle"></i> Advantages</h3>
                            <ul>
                                <li>Completely open source and patent-free</li>
                                <li>Excellent quality at lower bitrates</li>
                                <li>Widely used in gaming industry (Minecraft, World of Warcraft)</li>
                                <li>No licensing fees or patent restrictions</li>
                                <li>Supports rich metadata and album art</li>
                                <li>Perfect for open-source projects</li>
                            </ul>
                        </div>
                        <div class="cons">
                            <h3><i class="fas fa-times-circle"></i> Disadvantages</h3>
                            <ul>
                                <li>Less hardware support than MP3</li>
                                <li>Not natively supported by Apple devices</li>
                                <li>Older codec compared to Opus (successor)</li>
                                <li>Limited adoption in commercial software</li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>

            <div>
                <div class="info-card">
                    <h2><i class="fas fa-cog"></i> Technical Specifications</h2>
                    <ul class="specs-list">
                        <li><strong>File Extension</strong> .ogg</li>
                        <li><strong>Bitrate Range</strong> 32 - 500 kbps (variable)</li>
                        <li><strong>Sample Rate</strong> Up to 192 kHz</li>
                        <li><strong>Channels</strong> Up to 255 channels</li>
                        <li><strong>License</strong> BSD (Open Source)</li>
                        <li><strong>Developed By</strong> Xiph.Org Foundation</li>
                        <li><strong>Year Introduced</strong> 2000</li>
                        <li><strong>Container</strong> Ogg (open standard)</li>
                    </ul>
                </div>

                <div class="info-card">
                    <h2><i class="fas fa-lightbulb"></i> Best Use Cases</h2>
                    <ul style="margin-left: 1.25rem; color: rgba(255,255,255,0.8); line-height: 1.8;">
                        <li>🎮 Video game audio (Minecraft, World of Warcraft, many indie games)</li>
                        <li>🌐 Open-source projects and Linux distributions</li>
                        <li>🎧 Internet radio streaming (Icecast, Shoutcast)</li>
                        <li>📱 Android applications (native support)</li>
                        <li>🎵 Music distribution for independent artists</li>
                        <li>🔊 Educational and non-commercial projects</li>
                    </ul>
                </div>

                <div class="info-card" style="text-align: center; background: linear-gradient(135deg, rgba(139,92,246,0.15), rgba(139,92,246,0.05));">
                    <i class="fas fa-cut" style="font-size: 3rem; color: #8b5cf6; margin-bottom: 1rem; display: inline-block;"></i>
                    <h2>Ready to Trim Your OGG Files?</h2>
                    <p>Edit open-source OGG audio with professional precision. Perfect for gaming and open-source projects.</p>
                    <a href="ogg" class="cta-button">
                        <i class="fas fa-scissors"></i> Try OGG Trimmer Now
                    </a>
                </div>
            </div>
        </div>

        <div class="info-card">
            <h2><i class="fas fa-link"></i> Explore Other Audio Formats</h2>
            <div class="related-formats">
                <a href="mp3-guide" class="format-link" style="border-top: 3px solid #10b981;"><i class="fas fa-music" style="color: #10b981;"></i><div>MP3 Guide</div></a>
                <a href="aac-guide" class="format-link" style="border-top: 3px solid #3b82f6;"><i class="fas fa-headphones" style="color: #3b82f6;"></i><div>AAC Guide</div></a>
                <a href="wav-guide" class="format-link" style="border-top: 3px solid #f59e0b;"><i class="fas fa-compact-disc" style="color: #f59e0b;"></i><div>WAV Guide</div></a>
                <a href="flac-guide" class="format-link" style="border-top: 3px solid #ef4444;"><i class="fas fa-star" style="color: #ef4444;"></i><div>FLAC Guide</div></a>
                <a href="m4a-guide" class="format-link" style="border-top: 3px solid #ec4899;"><i class="fab fa-apple" style="color: #ec4899;"></i><div>M4A Guide</div></a>
            </div>
        </div>
    </div>

    <%@ include file="footer.jsp" %>
</body>
</html>