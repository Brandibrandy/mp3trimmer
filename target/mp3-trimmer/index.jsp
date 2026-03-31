<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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

        .navbar {
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(20px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .nav-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 1rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 1rem;
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 1.5rem;
            font-weight: 800;
            background: linear-gradient(135deg, #a855f7, #ec4899);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }

        .main-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 2rem;
        }

        .hero {
            text-align: center;
            margin-bottom: 3rem;
        }

        .hero h1 {
            font-size: 3rem;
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
        }

        .formats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 1.5rem;
            margin-bottom: 3rem;
        }

        .format-card {
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(20px);
            border-radius: 1.5rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
            padding: 2rem;
            text-align: center;
            transition: all 0.3s;
            cursor: pointer;
            text-decoration: none;
            display: block;
        }

        .format-card:hover {
            transform: translateY(-5px);
            background: rgba(255, 255, 255, 0.1);
            border-color: rgba(168, 85, 247, 0.5);
        }

        .format-icon {
            font-size: 4rem;
            margin-bottom: 1rem;
        }

        .format-name {
            font-size: 1.8rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
            background: linear-gradient(135deg, #fff, #a855f7);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }

        .format-description {
            color: rgba(255, 255, 255, 0.6);
            font-size: 0.9rem;
            margin-bottom: 1rem;
        }

        .format-badge {
            display: inline-block;
            background: rgba(168, 85, 247, 0.2);
            padding: 0.25rem 0.75rem;
            border-radius: 2rem;
            font-size: 0.75rem;
            color: #a855f7;
        }

        .format-card.mp3 { border-top: 3px solid #10b981; }
        .format-card.aac { border-top: 3px solid #3b82f6; }
        .format-card.wav { border-top: 3px solid #f59e0b; }
        .format-card.flac { border-top: 3px solid #ef4444; }
        .format-card.ogg { border-top: 3px solid #8b5cf6; }
        .format-card.m4a { border-top: 3px solid #ec4899; }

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
            .hero h1 { font-size: 1.8rem; }
            .formats-grid { grid-template-columns: 1fr; }
            .format-card { padding: 1.5rem; }
            .format-name { font-size: 1.4rem; }
            .format-icon { font-size: 3rem; }
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <div class="nav-container">
            <div class="logo">
                <i class="fas fa-waveform"></i>
                <span>Audio Trimmer Pro</span>
            </div>
            <div class="tagline">
                <i class="fas fa-music"></i> Multi-Format Audio Editor
            </div>
        </div>
    </nav>

    <div class="main-container">
        <div class="hero">
            <h1>Choose Your Audio Format</h1>
            <p>Professional audio trimming for all popular formats | Powered by FFmpeg</p>
        </div>

        <div class="formats-grid">
            <!-- MP3 Card -->
            <a href="mp3" class="format-card mp3">
                <div class="format-icon">🎵</div>
                <div class="format-name">MP3</div>
                <div class="format-description">Most popular format · Good compression · Universal support</div>
                <span class="format-badge">.mp3</span>
            </a>

            <!-- AAC Card -->
            <a href="aac" class="format-card aac">
                <div class="format-icon">🎧</div>
                <div class="format-name">AAC</div>
                <div class="format-description">Advanced Audio Coding · Better quality than MP3 · Apple compatible</div>
                <span class="format-badge">.aac .m4a</span>
            </a>

            <!-- WAV Card -->
            <a href="wav" class="format-card wav">
                <div class="format-icon">💿</div>
                <div class="format-name">WAV</div>
                <div class="format-description">Uncompressed · Studio quality · Lossless</div>
                <span class="format-badge">.wav</span>
            </a>

            <!-- FLAC Card -->
            <a href="flac" class="format-card flac">
                <div class="format-icon">✨</div>
                <div class="format-name">FLAC</div>
                <div class="format-description">Free Lossless · High quality · Compressed lossless</div>
                <span class="format-badge">.flac</span>
            </a>




            
            <!-- OGG Card -->
            <a href="ogg" class="format-card ogg">
                <div class="format-icon">🎙️</div>
                <div class="format-name">OGG Vorbis</div>
                <div class="format-description">Open source · Great quality · Gaming & streaming</div>
                <span class="format-badge">.ogg</span>
            </a>

            <!-- M4A Card -->
            <a href="m4a" class="format-card m4a">
                <div class="format-icon">🍎</div>
                <div class="format-name">M4A</div>
                <div class="format-description">MPEG-4 Audio · iTunes/Apple Music · AAC/ALAC</div>
                <span class="format-badge">.m4a</span>
            </a>
        </div>

        <div class="info-section">
            <h3><i class="fas fa-info-circle"></i> About Multi-Format Support</h3>
            <p>All trimming operations are powered by FFmpeg, the industry-standard multimedia framework. 
               Your files are processed securely and automatically deleted after 1 hour. 
               Supports up to 50MB files with lossless quality preservation.</p>
        </div>
    </div>
</body>
</html>