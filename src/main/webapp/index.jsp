<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <meta name="description" content="Professional MP3 Trimmer - Cut your audio files with precision. Free, fast, and secure online audio cutter.">
    <meta name="keywords" content="MP3 trimmer, audio cutter, trim MP3, online audio editor">
    <meta name="author" content="MP3 Trimmer">
    <meta property="og:title" content="MP3 Trimmer - Professional Audio Cutter">
    <meta property="og:description" content="Cut your MP3 files with precision. Free and easy to use.">
    <meta property="og:type" content="website">
    <title>MP3 Trimmer | Professional Audio Cutter</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,300;14..32,400;14..32,500;14..32,600;14..32,700;14..32,800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        :root {
            --primary: #6366f1;
            --primary-dark: #4f46e5;
            --primary-light: #818cf8;
            --secondary: #ec4899;
            --success: #10b981;
            --warning: #f59e0b;
            --error: #ef4444;
            --dark: #0f172a;
            --gray-800: #1e293b;
            --gray-600: #475569;
            --gray-400: #94a3b8;
            --gray-100: #f1f5f9;
            --white: #ffffff;
            --gradient-1: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            --gradient-2: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            --gradient-3: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
            --shadow-sm: 0 1px 2px 0 rgb(0 0 0 / 0.05);
            --shadow-md: 0 4px 6px -1px rgb(0 0 0 / 0.1);
            --shadow-lg: 0 10px 15px -3px rgb(0 0 0 / 0.1);
            --shadow-xl: 0 20px 25px -5px rgb(0 0 0 / 0.1);
            --shadow-2xl: 0 25px 50px -12px rgb(0 0 0 / 0.25);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f093fb 100%);
            min-height: 100vh;
            color: var(--dark);
            overflow-x: hidden;
            position: relative;
        }

        /* Animated background */
        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: 
                radial-gradient(circle at 20% 50%, rgba(255,255,255,0.1) 0%, transparent 50%),
                radial-gradient(circle at 80% 80%, rgba(255,255,255,0.1) 0%, transparent 50%),
                radial-gradient(circle at 40% 20%, rgba(255,255,255,0.08) 0%, transparent 50%);
            pointer-events: none;
            animation: float 20s ease-in-out infinite;
        }

        @keyframes float {
            0%, 100% { transform: translate(0, 0) rotate(0deg); }
            33% { transform: translate(2%, 1%) rotate(1deg); }
            66% { transform: translate(-1%, 2%) rotate(-1deg); }
        }

        /* Custom scrollbar */
        ::-webkit-scrollbar {
            width: 10px;
        }

        ::-webkit-scrollbar-track {
            background: var(--gray-100);
        }

        ::-webkit-scrollbar-thumb {
            background: var(--primary);
            border-radius: 10px;
        }

        ::-webkit-scrollbar-thumb:hover {
            background: var(--primary-dark);
        }

        /* Navigation */
        .navbar {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            box-shadow: var(--shadow-sm);
            position: sticky;
            top: 0;
            z-index: 1000;
            border-bottom: 1px solid rgba(255,255,255,0.2);
        }

        .nav-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 1rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            font-size: 1.5rem;
            font-weight: 800;
            background: var(--gradient-1);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }

        .logo i {
            background: none;
            -webkit-background-clip: unset;
            background-clip: unset;
            color: var(--primary);
            font-size: 2rem;
        }

        .nav-links {
            display: flex;
            gap: 2rem;
            align-items: center;
        }

        .nav-links a {
            text-decoration: none;
            color: var(--gray-600);
            font-weight: 500;
            transition: color 0.3s;
        }

        .nav-links a:hover {
            color: var(--primary);
        }

        /* Main container */
        .main-wrapper {
            max-width: 1400px;
            margin: 0 auto;
            padding: 2rem;
        }

        /* Hero section */
        .hero {
            text-align: center;
            margin-bottom: 3rem;
        }

        .hero h1 {
            font-size: 3.5rem;
            font-weight: 800;
            background: linear-gradient(135deg, #fff 0%, #e0e7ff 100%);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
            margin-bottom: 1rem;
            animation: fadeInUp 0.6s ease;
        }

        .hero p {
            font-size: 1.2rem;
            color: rgba(255,255,255,0.9);
            max-width: 600px;
            margin: 0 auto;
            animation: fadeInUp 0.6s ease 0.1s backwards;
        }

        /* Main card */
        .main-card {
            background: rgba(255, 255, 255, 0.98);
            backdrop-filter: blur(10px);
            border-radius: 2rem;
            box-shadow: var(--shadow-2xl);
            overflow: hidden;
            animation: fadeInUp 0.6s ease 0.2s backwards;
            transition: transform 0.3s ease;
        }

        .main-card:hover {
            transform: translateY(-5px);
        }

        .card-header {
            background: linear-gradient(135deg, var(--primary) 0%, var(--secondary) 100%);
            padding: 2rem;
            text-align: center;
            color: white;
        }

        .card-header h2 {
            font-size: 1.8rem;
            margin-bottom: 0.5rem;
        }

        .card-header p {
            opacity: 0.9;
        }

        .card-body {
            padding: 2.5rem;
        }

        /* Upload area - Enhanced */
        .upload-area {
            border: 2px dashed var(--primary);
            border-radius: 1.5rem;
            padding: 3rem;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
            background: linear-gradient(135deg, #f8fafc 0%, #ffffff 100%);
            position: relative;
            overflow: hidden;
        }

        .upload-area::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            width: 0;
            height: 0;
            background: radial-gradient(circle, rgba(99,102,241,0.1) 0%, transparent 100%);
            transition: width 0.6s, height 0.6s;
            transform: translate(-50%, -50%);
            border-radius: 50%;
            z-index: 0;
        }

        .upload-area:hover::before {
            width: 400px;
            height: 400px;
        }

        .upload-area:hover {
            border-color: var(--primary-dark);
            background: linear-gradient(135deg, #f0f4ff 0%, #ffffff 100%);
            transform: scale(1.02);
        }

        .upload-area.drag-over {
            border-color: var(--primary-dark);
            background: linear-gradient(135deg, #e0e8ff 0%, #f5f7ff 100%);
            transform: scale(1.02);
        }

        .upload-icon {
            font-size: 4rem;
            color: var(--primary);
            margin-bottom: 1rem;
            animation: floatIcon 3s ease-in-out infinite;
            position: relative;
            z-index: 1;
        }

        @keyframes floatIcon {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-10px); }
        }

        .upload-text {
            font-size: 1.2rem;
            font-weight: 600;
            color: var(--dark);
            margin-bottom: 0.5rem;
            position: relative;
            z-index: 1;
        }

        .upload-hint {
            color: var(--gray-400);
            font-size: 0.85rem;
            position: relative;
            z-index: 1;
        }

        /* File info card */
        .file-info-card {
            background: linear-gradient(135deg, #f0f9ff 0%, #e0f2fe 100%);
            border-radius: 1rem;
            padding: 1.5rem;
            margin-bottom: 1.5rem;
            display: none;
            border-left: 4px solid var(--primary);
            animation: slideIn 0.4s ease;
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translateX(-20px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        .file-info-card.show {
            display: block;
        }

        .file-detail {
            display: flex;
            align-items: center;
            gap: 1rem;
            margin-bottom: 0.75rem;
        }

        .file-detail i {
            font-size: 1.5rem;
            color: var(--primary);
        }

        .file-name {
            font-weight: 600;
            color: var(--dark);
            word-break: break-all;
        }

        .duration-badge {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            background: white;
            padding: 0.5rem 1rem;
            border-radius: 2rem;
            font-size: 0.9rem;
            color: var(--primary);
            font-weight: 600;
        }

        /* Trim controls - Enhanced */
        .trim-panel {
            display: none;
            animation: slideIn 0.4s ease;
        }

        .trim-panel.show {
            display: block;
        }

        .time-controls {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1.5rem;
            margin-bottom: 2rem;
        }

        .time-input-wrapper {
            background: var(--gray-100);
            border-radius: 1rem;
            padding: 1.25rem;
            transition: all 0.3s;
        }

        .time-input-wrapper:focus-within {
            background: white;
            box-shadow: 0 0 0 3px rgba(99,102,241,0.1);
        }

        .time-label {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            font-weight: 600;
            color: var(--gray-600);
            margin-bottom: 0.75rem;
        }

        .time-label i {
            color: var(--primary);
        }

        .time-input {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid var(--gray-400);
            border-radius: 0.5rem;
            font-size: 1.1rem;
            font-family: monospace;
            font-weight: 600;
            transition: all 0.3s;
        }

        .time-input:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(99,102,241,0.1);
        }

        /* Buttons - Modern */
        .btn-primary {
            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
            color: white;
            border: none;
            padding: 1rem 2rem;
            border-radius: 3rem;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            width: 100%;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.75rem;
            position: relative;
            overflow: hidden;
        }

        .btn-primary::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            width: 0;
            height: 0;
            background: rgba(255,255,255,0.3);
            border-radius: 50%;
            transform: translate(-50%, -50%);
            transition: width 0.6s, height 0.6s;
        }

        .btn-primary:hover::before {
            width: 300px;
            height: 300px;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(99,102,241,0.4);
        }

        .btn-success {
            background: linear-gradient(135deg, var(--success) 0%, #059669 100%);
        }

        .btn-danger {
            background: linear-gradient(135deg, var(--error) 0%, #dc2626 100%);
        }

        /* Progress section */
        .progress-section {
            display: none;
            margin-top: 1.5rem;
        }

        .progress-section.show {
            display: block;
            animation: fadeIn 0.4s ease;
        }

        .progress-bar-wrapper {
            background: var(--gray-100);
            border-radius: 3rem;
            height: 3rem;
            overflow: hidden;
            position: relative;
        }

        .progress-fill {
            height: 100%;
            background: linear-gradient(90deg, var(--primary) 0%, var(--secondary) 100%);
            width: 0%;
            transition: width 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 600;
            font-size: 0.9rem;
            position: relative;
            overflow: hidden;
        }

        .progress-fill::after {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
            animation: shimmer 1.5s infinite;
        }

        @keyframes shimmer {
            0% { transform: translateX(-100%); }
            100% { transform: translateX(100%); }
        }

        /* Result section */
        .result-section {
            display: none;
            margin-top: 1.5rem;
            animation: fadeIn 0.4s ease;
        }

        .result-section.show {
            display: block;
        }

        .button-group {
            display: flex;
            gap: 1rem;
            margin-top: 1rem;
        }

        /* Toast notifications */
        .toast-container {
            position: fixed;
            top: 1rem;
            right: 1rem;
            z-index: 9999;
            display: flex;
            flex-direction: column;
            gap: 0.5rem;
        }

        .toast {
            padding: 1rem 1.5rem;
            border-radius: 0.75rem;
            background: white;
            box-shadow: var(--shadow-lg);
            display: flex;
            align-items: center;
            gap: 0.75rem;
            min-width: 300px;
            animation: slideInRight 0.3s ease;
            transform: translateX(0);
        }

        .toast.success {
            border-left: 4px solid var(--success);
        }

        .toast.error {
            border-left: 4px solid var(--error);
        }

        .toast.info {
            border-left: 4px solid var(--primary);
        }

        @keyframes slideInRight {
            from {
                opacity: 0;
                transform: translateX(100px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        .toast.fade-out {
            animation: slideOutRight 0.3s ease forwards;
        }

        @keyframes slideOutRight {
            to {
                opacity: 0;
                transform: translateX(100px);
            }
        }

        /* Features grid */
        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
            margin-top: 3rem;
        }

        .feature-card {
            background: rgba(255,255,255,0.95);
            backdrop-filter: blur(10px);
            border-radius: 1rem;
            padding: 1.5rem;
            text-align: center;
            transition: all 0.3s;
            animation: fadeInUp 0.6s ease backwards;
        }

        .feature-card:nth-child(1) { animation-delay: 0.3s; }
        .feature-card:nth-child(2) { animation-delay: 0.4s; }
        .feature-card:nth-child(3) { animation-delay: 0.5s; }
        .feature-card:nth-child(4) { animation-delay: 0.6s; }

        .feature-card:hover {
            transform: translateY(-5px);
            box-shadow: var(--shadow-xl);
        }

        .feature-icon {
            font-size: 2.5rem;
            margin-bottom: 1rem;
        }

        .feature-title {
            font-size: 1.1rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
            color: var(--dark);
        }

        .feature-desc {
            font-size: 0.85rem;
            color: var(--gray-600);
        }

        /* Footer */
        .footer {
            text-align: center;
            padding: 2rem;
            margin-top: 3rem;
            color: rgba(255,255,255,0.8);
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        /* Responsive */
        @media (max-width: 768px) {
            .nav-container {
                flex-direction: column;
                gap: 1rem;
            }
            
            .hero h1 {
                font-size: 2rem;
            }
            
            .card-body {
                padding: 1.5rem;
            }
            
            .time-controls {
                grid-template-columns: 1fr;
                gap: 1rem;
            }
            
            .upload-area {
                padding: 2rem;
            }
            
            .features-grid {
                grid-template-columns: 1fr;
            }
            
            .button-group {
                flex-direction: column;
            }
            
            .toast {
                min-width: auto;
                width: calc(100vw - 2rem);
            }
        }
    </style>
</head>
<body>

    <!-- Navigation -->
    <nav class="navbar">
        <div class="nav-container">
            <div class="logo">
                <i class="fas fa-cut"></i>
                <span>MP3 Trimmer</span>
            </div>
            <div class="nav-links">
                <a href="#home">Home</a>
                <a href="#features">Features</a>
                <a href="#how-it-works">How it works</a>
                <a href="#faq">FAQ</a>
            </div>
        </div>
    </nav>

    <!-- Toast Container -->
    <div class="toast-container" id="toastContainer"></div>

    <div class="main-wrapper">
        <!-- Hero Section -->
        <div class="hero" id="home">
            <h1>Trim Your MP3 Files<br>With Precision</h1>
            <p>Professional audio cutter - Fast, secure, and completely free</p>
        </div>

        <!-- Main Card -->
        <div class="main-card">
            <div class="card-header">
                <h2><i class="fas fa-scissors"></i> Audio Trimmer</h2>
                <p>Cut your MP3 files in seconds</p>
            </div>
            <div class="card-body">
                <!-- Upload Area -->
                <div class="upload-area" id="uploadArea">
                    <div class="upload-icon">
                        <i class="fas fa-cloud-upload-alt"></i>
                    </div>
                    <div class="upload-text">Click or drag & drop your MP3 file</div>
                    <div class="upload-hint">Maximum file size: 50MB · MP3 format only</div>
                    <input type="file" id="fileInput" accept=".mp3,audio/mpeg" style="display: none;">
                </div>

                <!-- File Info -->
                <div class="file-info-card" id="fileInfo">
                    <div class="file-detail">
                        <i class="fas fa-music"></i>
                        <span class="file-name" id="fileName"></span>
                    </div>
                    <div class="duration-badge">
                        <i class="far fa-clock"></i>
                        <span id="fileDuration"></span>
                    </div>
                </div>

                <!-- Trim Panel -->
                <div class="trim-panel" id="trimPanel">
                    <div class="time-controls">
                        <div class="time-input-wrapper">
                            <div class="time-label">
                                <i class="fas fa-play-circle"></i>
                                <span>Start Time</span>
                            </div>
                            <input type="text" class="time-input" id="startTime" placeholder="MM:SS" value="00:00">
                            <small style="color: #888; font-size: 0.75rem;">Example: 01:30</small>
                        </div>
                        <div class="time-input-wrapper">
                            <div class="time-label">
                                <i class="fas fa-stop-circle"></i>
                                <span>End Time</span>
                            </div>
                            <input type="text" class="time-input" id="endTime" placeholder="MM:SS">
                            <small style="color: #888; font-size: 0.75rem;">Leave empty for end of file</small>
                        </div>
                    </div>
                    <button class="btn-primary" id="trimBtn">
                        <i class="fas fa-cut"></i>
                        Trim MP3 File
                    </button>
                </div>

                <!-- Progress Section -->
                <div class="progress-section" id="progressSection">
                    <div class="progress-bar-wrapper">
                        <div class="progress-fill" id="progressFill">0%</div>
                    </div>
                </div>

                <!-- Result Section -->
                <div class="result-section" id="resultSection">
                    <button class="btn-primary btn-success" id="downloadBtn">
                        <i class="fas fa-download"></i>
                        Download Trimmed MP3
                    </button>
                    <div class="button-group">
                        <button class="btn-primary btn-danger" id="clearBtn">
                            <i class="fas fa-trash-alt"></i>
                            Clear & Start Over
                        </button>
                    </div>
                </div>
            </div>
        </div>

        <!-- Features Section -->
        <div class="features-grid" id="features">
            <div class="feature-card">
                <div class="feature-icon">⚡</div>
                <div class="feature-title">Lightning Fast</div>
                <div class="feature-desc">Process your files in seconds with optimized FFmpeg backend</div>
            </div>
            <div class="feature-card">
                <div class="feature-icon">🔒</div>
                <div class="feature-title">100% Secure</div>
                <div class="feature-desc">Files are automatically deleted after 1 hour</div>
            </div>
            <div class="feature-card">
                <div class="feature-icon">🎧</div>
                <div class="feature-title">Lossless Quality</div>
                <div class="feature-desc">Preserve original audio quality with smart trimming</div>
            </div>
            <div class="feature-card">
                <div class="feature-icon">🌍</div>
                <div class="feature-title">No Registration</div>
                <div class="feature-desc">Use instantly without signing up</div>
            </div>
        </div>

        <!-- Footer -->
        <div class="footer">
            <p>&copy; 2024 MP3 Trimmer - Professional Audio Cutter. All rights reserved.</p>
        </div>
    </div>

    <script>
        let currentFileId = null;
        let currentDuration = null;

        // DOM Elements
        const uploadArea = document.getElementById('uploadArea');
        const fileInput = document.getElementById('fileInput');
        const fileInfo = document.getElementById('fileInfo');
        const fileName = document.getElementById('fileName');
        const fileDuration = document.getElementById('fileDuration');
        const trimPanel = document.getElementById('trimPanel');
        const startTimeInput = document.getElementById('startTime');
        const endTimeInput = document.getElementById('endTime');
        const trimBtn = document.getElementById('trimBtn');
        const progressSection = document.getElementById('progressSection');
        const progressFill = document.getElementById('progressFill');
        const resultSection = document.getElementById('resultSection');
        const downloadBtn = document.getElementById('downloadBtn');
        const clearBtn = document.getElementById('clearBtn');
        const toastContainer = document.getElementById('toastContainer');

        // Toast notification system
        function showToast(message, type = 'info') {
            const toast = document.createElement('div');
            toast.className = `toast ${type}`;
            
            let icon = '';
            if (type === 'success') icon = '<i class="fas fa-check-circle" style="color: #10b981;"></i>';
            else if (type === 'error') icon = '<i class="fas fa-exclamation-circle" style="color: #ef4444;"></i>';
            else icon = '<i class="fas fa-info-circle" style="color: #6366f1;"></i>';
            
            toast.innerHTML = `${icon}<span>${message}</span>`;
            toastContainer.appendChild(toast);
            
            setTimeout(() => {
                toast.classList.add('fade-out');
                setTimeout(() => toast.remove(), 300);
            }, 4000);
        }

        // Upload area click
        uploadArea.addEventListener('click', () => {
            fileInput.click();
        });

        // Drag and drop
        uploadArea.addEventListener('dragover', (e) => {
            e.preventDefault();
            e.stopPropagation();
            uploadArea.classList.add('drag-over');
        });

        uploadArea.addEventListener('dragleave', (e) => {
            e.preventDefault();
            e.stopPropagation();
            uploadArea.classList.remove('drag-over');
        });

        uploadArea.addEventListener('drop', (e) => {
            e.preventDefault();
            e.stopPropagation();
            uploadArea.classList.remove('drag-over');
            
            const files = e.dataTransfer.files;
            if (files && files.length > 0) {
                const file = files[0];
                if (file.type === 'audio/mpeg' || file.name.toLowerCase().endsWith('.mp3')) {
                    uploadFile(file);
                } else {
                    showToast('Please upload a valid MP3 file', 'error');
                }
            }
        });

        // File input change
        fileInput.addEventListener('change', (e) => {
            if (e.target.files && e.target.files.length > 0) {
                uploadFile(e.target.files[0]);
            }
        });

        // Upload file
        function uploadFile(file) {
            const formData = new FormData();
            formData.append('audioFile', file);

            resultSection.classList.remove('show');
            
            const xhr = new XMLHttpRequest();
            xhr.open('POST', 'upload', true);
            
            xhr.upload.addEventListener('progress', (e) => {
                if (e.lengthComputable) {
                    const percent = Math.round((e.loaded / e.total) * 100);
                    progressSection.classList.add('show');
                    progressFill.style.width = `${percent}%`;
                    progressFill.textContent = `Uploading: ${percent}%`;
                }
            });
            
            xhr.onload = function() {
                if (xhr.status === 200) {
                    try {
                        const response = JSON.parse(xhr.responseText);
                        if (response.success) {
                            currentFileId = response.fileId;
                            currentDuration = response.duration;
                            fileName.textContent = file.name;
                            fileDuration.textContent = formatTime(response.duration);
                            fileInfo.classList.add('show');
                            trimPanel.classList.add('show');
                            progressSection.classList.remove('show');
                            
                            if (!endTimeInput.value) {
                                endTimeInput.value = formatTime(response.duration);
                            }
                            
                            showToast('File uploaded successfully!', 'success');
                        } else {
                            showToast(response.message || 'Upload failed', 'error');
                            progressSection.classList.remove('show');
                        }
                    } catch (e) {
                        showToast('Error processing response', 'error');
                        progressSection.classList.remove('show');
                    }
                } else {
                    showToast('Upload failed. Please try again.', 'error');
                    progressSection.classList.remove('show');
                }
            };
            
            xhr.onerror = () => {
                showToast('Network error. Please check your connection.', 'error');
                progressSection.classList.remove('show');
            };
            
            xhr.send(formData);
        }

        // Trim file
        trimBtn.addEventListener('click', () => {
            const startTime = startTimeInput.value.trim();
            let endTime = endTimeInput.value.trim();
            
            if (!startTime) {
                showToast('Please enter start time', 'error');
                return;
            }
            
            const startSeconds = timeToSeconds(startTime);
            if (startSeconds === null) {
                showToast('Invalid start time format. Use MM:SS', 'error');
                return;
            }
            
            let endSeconds = null;
            if (endTime) {
                endSeconds = timeToSeconds(endTime);
                if (endSeconds === null) {
                    showToast('Invalid end time format. Use MM:SS', 'error');
                    return;
                }
                if (endSeconds <= startSeconds) {
                    showToast('End time must be greater than start time', 'error');
                    return;
                }
                if (endSeconds > currentDuration) {
                    showToast(`End time cannot exceed ${formatTime(currentDuration)}`, 'error');
                    return;
                }
            } else {
                endSeconds = currentDuration;
            }
            
            if (startSeconds >= currentDuration) {
                showToast(`Start time cannot exceed ${formatTime(currentDuration)}`, 'error');
                return;
            }
            
            resultSection.classList.remove('show');
            progressSection.classList.add('show');
            progressFill.style.width = '0%';
            progressFill.textContent = 'Trimming...';
            
            const xhr = new XMLHttpRequest();
            xhr.open('POST', 'trim', true);
            xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
            
            let progressInterval = setInterval(() => {
                const currentWidth = parseInt(progressFill.style.width) || 0;
                if (currentWidth < 70) {
                    progressFill.style.width = `${currentWidth + 10}%`;
                    progressFill.textContent = `Processing... ${currentWidth + 10}%`;
                }
            }, 300);
            
            xhr.onload = function() {
                clearInterval(progressInterval);
                if (xhr.status === 200) {
                    try {
                        const response = JSON.parse(xhr.responseText);
                        if (response.success) {
                            progressFill.style.width = '100%';
                            progressFill.textContent = 'Complete!';
                            setTimeout(() => {
                                progressSection.classList.remove('show');
                                resultSection.classList.add('show');
                                showToast('MP3 trimmed successfully!', 'success');
                            }, 500);
                        } else {
                            progressSection.classList.remove('show');
                            showToast(response.message || 'Trim failed', 'error');
                        }
                    } catch (e) {
                        progressSection.classList.remove('show');
                        showToast('Error processing response', 'error');
                    }
                } else {
                    progressSection.classList.remove('show');
                    showToast('Trim failed. Please try again.', 'error');
                }
            };
            
            xhr.onerror = () => {
                clearInterval(progressInterval);
                progressSection.classList.remove('show');
                showToast('Network error during trimming', 'error');
            };
            
            xhr.send(`start=${startSeconds}&end=${endSeconds}`);
        });

        // Download file
        downloadBtn.addEventListener('click', () => {
            window.location.href = 'download';
            showToast('Download started!', 'success');
        });
        
        // Clear session
        clearBtn.addEventListener('click', () => {
            const xhr = new XMLHttpRequest();
            xhr.open('POST', 'clear', true);
            xhr.onload = function() {
                if (xhr.status === 200) {
                    resetUI();
                    showToast('Session cleared! You can upload a new file.', 'success');
                }
            };
            xhr.send();
        });
        
        // Reset UI
        function resetUI() {
            currentFileId = null;
            currentDuration = null;
            fileInfo.classList.remove('show');
            trimPanel.classList.remove('show');
            resultSection.classList.remove('show');
            progressSection.classList.remove('show');
            startTimeInput.value = '00:00';
            endTimeInput.value = '';
            fileInput.value = '';
        }
        
        // Format seconds to MM:SS
        function formatTime(seconds) {
            const mins = Math.floor(seconds / 60);
            const secs = Math.floor(seconds % 60);
            return `${mins.toString().padStart(2, '0')}:${secs.toString().padStart(2, '0')}`;
        }
        
        // Convert MM:SS to seconds
        function timeToSeconds(timeStr) {
            const parts = timeStr.split(':');
            if (parts.length === 2) {
                const mins = parseInt(parts[0]);
                const secs = parseInt(parts[1]);
                if (!isNaN(mins) && !isNaN(secs) && secs >= 0 && secs < 60) {
                    return mins * 60 + secs;
                }
            }
            return null;
        }
    </script>
</body>
</html>