<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>M4A Format Guide - Apple Music Audio | Audio Trimmer Pro</title>
    <meta name="description" content="Complete guide to M4A audio format: Apple Music, iTunes, and high-quality AAC audio. Learn about M4A files, AAC vs ALAC, and best practices.">
    <meta name="keywords" content="M4A format, M4A audio, Apple Music format, iTunes audio, AAC audio, ALAC, MP4 audio">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Inter', sans-serif; background: linear-gradient(135deg, #0f172a 0%, #1e1b4b 100%); min-height: 100vh; color: #fff; }
        .main-container { max-width: 1200px; margin: 0 auto; padding: 2rem; }
        .hero { background: linear-gradient(135deg, rgba(236, 72, 153, 0.2), rgba(236, 72, 153, 0.05)); border-radius: 2rem; padding: 3rem; text-align: center; margin-bottom: 2rem; border: 1px solid rgba(236, 72, 153, 0.3); }
        .hero h1 { font-size: 3rem; font-weight: 800; background: linear-gradient(135deg, #fff, #ec4899); -webkit-background-clip: text; background-clip: text; color: transparent; margin-bottom: 1rem; }
        .hero-badge { display: inline-block; background: rgba(236, 72, 153, 0.2); padding: 0.5rem 1rem; border-radius: 2rem; font-size: 0.9rem; color: #ec4899; margin-top: 1rem; }
        .content-grid { display: grid; grid-template-columns: 2fr 1fr; gap: 2rem; margin-bottom: 2rem; }
        .info-card { background: rgba(255, 255, 255, 0.05); backdrop-filter: blur(20px); border-radius: 1.5rem; border: 1px solid rgba(255, 255, 255, 0.1); padding: 2rem; margin-bottom: 1.5rem; }
        .info-card h2 { font-size: 1.5rem; margin-bottom: 1.5rem; display: flex; align-items: center; gap: 0.75rem; }
        .info-card h2 i { color: #ec4899; }
        .specs-list li strong { color: #ec4899; }
        .pros { background: rgba(236, 72, 153, 0.1); border-left: 3px solid #ec4899; }
        .cta-button { background: linear-gradient(135deg, #ec4899, #db2777); }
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
            <i class="fab fa-apple" style="font-size: 4rem; color: #ec4899; margin-bottom: 1rem; display: inline-block;"></i>
            <h1>M4A Audio Format Guide</h1>
            <p>The native format for Apple Music, iTunes, and high-quality AAC audio in an MP4 container</p>
            <div class="hero-badge">🍎 M4A | .m4a .mp4 | Apple Compatible | AAC/ALAC | Up to 320kbps</div>
        </div>

        <div class="content-grid">
            <div>
                <div class="info-card">
                    <h2><i class="fas fa-history"></i> History & Evolution of M4A</h2>
                    <p>M4A (MPEG-4 Audio) is a filename extension for audio files encoded with AAC (Advanced Audio Coding) or ALAC (Apple Lossless) in an MP4 container. It was introduced by Apple in 2004 as the standard format for iTunes and iPod, replacing MP3.</p>
                    <p>Today, M4A is the default format for Apple Music, iPhone ringtones, and all audio content in the Apple ecosystem. It offers superior quality at smaller file sizes than MP3 and supports both lossy (AAC) and lossless (ALAC) compression.</p>
                </div>

                <div class="info-card">
                    <h2><i class="fas fa-chart-line"></i> M4A Variants: AAC vs ALAC</h2>
                    <p>M4A can contain two different types of audio:</p>
                    <ul style="margin-left: 1.5rem; margin-top: 1rem; color: rgba(255,255,255,0.8);">
                        <li><strong>AAC (Advanced Audio Coding)</strong> - Lossy compression, smaller files, excellent quality. Used for Apple Music streaming and standard iTunes purchases.</li>
                        <li><strong>ALAC (Apple Lossless Audio Codec)</strong> - Lossless compression, larger files, perfect quality. Used for Apple Music Lossless and high-resolution audio.</li>
                    </ul>
                </div>

                <div class="info-card">
                    <h2><i class="fas fa-balance-scale"></i> Pros & Cons of M4A</h2>
                    <div class="pros-cons">
                        <div class="pros">
                            <h3><i class="fas fa-check-circle"></i> Advantages</h3>
                            <ul>
                                <li>Native Apple ecosystem support (iPhone, iPad, Mac)</li>
                                <li>Better quality than MP3 at same bitrate (AAC)</li>
                                <li>Supports rich metadata and album art</li>
                                <li>Can be lossless (ALAC) or lossy (AAC)</li>
                                <li>Widely supported on modern devices</li>
                                <li>Smaller files than MP3 at equivalent quality</li>
                            </ul>
                        </div>
                        <div class="cons">
                            <h3><i class="fas fa-times-circle"></i> Disadvantages</h3>
                            <ul>
                                <li>Less universal than MP3 (though widely supported)</li>
                                <li>DRM-protected versions exist (iTunes purchases)</li>
                                <li>Not ideal for open-source projects</li>
                                <li>ALAC files are larger than AAC</li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>

            <div>
                <div class="info-card">
                    <h2><i class="fas fa-cog"></i> Technical Specifications</h2>
                    <ul class="specs-list">
                        <li><strong>File Extensions</strong> .m4a, .mp4</li>
                        <li><strong>Codec</strong> AAC (lossy) or ALAC (lossless)</li>
                        <li><strong>Bitrate Range (AAC)</strong> 16 - 320 kbps</li>
                        <li><strong>Bitrate (ALAC)</strong> Variable, 700-1400 kbps</li>
                        <li><strong>Sample Rate</strong> Up to 96 kHz (AAC), 192 kHz (ALAC)</li>
                        <li><strong>Container</strong> MPEG-4 Part 14</li>
                        <li><strong>Developed By</strong> Apple Inc.</li>
                        <li><strong>Year Introduced</strong> 2004</li>
                    </ul>
                </div>

                <div class="info-card">
                    <h2><i class="fas fa-lightbulb"></i> Best Use Cases</h2>
                    <ul style="margin-left: 1.25rem; color: rgba(255,255,255,0.8); line-height: 1.8;">
                        <li>🍎 Apple Music and iTunes library</li>
                        <li>📱 iPhone, iPad, and iPod audio</li>
                        <li>🔔 Custom ringtones (.m4r extension)</li>
                        <li>🎧 High-quality music listening (Apple Music Lossless)</li>
                        <li>📀 Audiobooks (M4B variant with bookmarking)</li>
                        <li>🎬 Video audio tracks (in MP4 container)</li>
                    </ul>
                </div>

                <div class="info-card" style="text-align: center; background: linear-gradient(135deg, rgba(236,72,153,0.15), rgba(236,72,153,0.05));">
                    <i class="fas fa-cut" style="font-size: 3rem; color: #ec4899; margin-bottom: 1rem; display: inline-block;"></i>
                    <h2>Ready to Trim Your M4A Files?</h2>
                    <p>Edit Apple Music and iTunes files with professional precision. Perfect for iOS users.</p>
                    <a href="m4a" class="cta-button">
                        <i class="fas fa-scissors"></i> Try M4A Trimmer Now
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
                <a href="ogg-guide" class="format-link" style="border-top: 3px solid #8b5cf6;"><i class="fas fa-microphone-alt" style="color: #8b5cf6;"></i><div>OGG Guide</div></a>
            </div>
        </div>
    </div>

    <%@ include file="footer.jsp" %>
</body>
</html>