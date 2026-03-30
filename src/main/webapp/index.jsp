<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=no">
    <title>MP3 Trimmer Pro - Professional Audio Editor</title>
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
            background: linear-gradient(135deg, #0a0a0a 0%, #1a1a2e 100%);
            min-height: 100vh;
            color: #fff;
        }

        /* Navigation */
        .navbar {
            background: rgba(0, 0, 0, 0.8);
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
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 1.5rem;
            font-weight: 800;
            background: linear-gradient(135deg, #3b82f6, #8b5cf6);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }

        .logo i {
            background: linear-gradient(135deg, #3b82f6, #8b5cf6);
            -webkit-background-clip: text;
            background-clip: text;
            font-size: 1.8rem;
        }

        /* Main Container */
        .main-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 2rem;
        }

        /* Hero Section */
        .hero {
            text-align: center;
            margin-bottom: 3rem;
        }

        .hero h1 {
            font-size: 3rem;
            font-weight: 800;
            background: linear-gradient(135deg, #fff, #8b5cf6);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
            margin-bottom: 1rem;
        }

        .hero p {
            color: rgba(255, 255, 255, 0.6);
            font-size: 1.1rem;
        }

        /* Upload Area */
        .upload-area {
            border: 2px dashed rgba(59, 130, 246, 0.5);
            border-radius: 1.5rem;
            padding: 3rem;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s;
            background: rgba(255, 255, 255, 0.03);
            margin-bottom: 2rem;
        }

        .upload-area:hover {
            border-color: #3b82f6;
            background: rgba(59, 130, 246, 0.05);
            transform: scale(1.02);
        }

        /* Editor Card */
        .editor-card {
            background: rgba(0, 0, 0, 0.6);
            backdrop-filter: blur(20px);
            border-radius: 1.5rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
            overflow: hidden;
            display: none;
        }

        /* File Header */
        .file-header {
            padding: 1.5rem;
            background: rgba(0, 0, 0, 0.4);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 1rem;
        }

        .file-info {
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .file-icon {
            width: 48px;
            height: 48px;
            background: linear-gradient(135deg, #3b82f6, #8b5cf6);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
        }

        .file-details h3 {
            font-size: 1rem;
            margin-bottom: 4px;
        }

        .file-details p {
            font-size: 0.8rem;
            color: rgba(255, 255, 255, 0.5);
        }

        .duration-badge {
            background: rgba(59, 130, 246, 0.2);
            padding: 0.5rem 1rem;
            border-radius: 2rem;
            font-size: 0.9rem;
            font-family: monospace;
        }

        /* Waveform Container */
        .waveform-container {
            padding: 2rem;
            position: relative;
        }

        .waveform-wrapper {
            position: relative;
            background: rgba(0, 0, 0, 0.3);
            border-radius: 1rem;
            padding: 1rem;
        }

        canvas {
            width: 100%;
            height: 200px;
            display: block;
            cursor: pointer;
            border-radius: 0.5rem;
        }

        /* Selection Handles */
        .selection-handle {
            position: absolute;
            width: 4px;
            height: 200px;
            background: #3b82f6;
            cursor: ew-resize;
            top: 0;
            border-radius: 2px;
            box-shadow: 0 0 10px rgba(59, 130, 246, 0.5);
            z-index: 10;
            transition: all 0.1s;
        }

        .selection-handle:hover {
            width: 6px;
            background: #60a5fa;
        }

        .selection-handle::before {
            content: '◀';
            position: absolute;
            left: -12px;
            top: -25px;
            color: #3b82f6;
            font-size: 12px;
        }

        .selection-handle.end::before {
            content: '▶';
            left: auto;
            right: -12px;
        }

        .selection-handle::after {
            content: '';
            position: absolute;
            width: 20px;
            height: 20px;
            background: #3b82f6;
            border-radius: 50%;
            bottom: -25px;
            left: -8px;
        }

        .selection-overlay {
            position: absolute;
            height: 200px;
            background: rgba(59, 130, 246, 0.2);
            border: 2px solid #3b82f6;
            top: 0;
            pointer-events: none;
            border-radius: 4px;
            cursor: pointer;
        }

        /* Time Display */
        .time-panel {
            display: flex;
            justify-content: space-between;
            gap: 1rem;
            padding: 1.5rem;
            background: rgba(0, 0, 0, 0.4);
            border-radius: 1rem;
            margin: 0 2rem 2rem 2rem;
        }

        .time-card {
            flex: 1;
            text-align: center;
            padding: 1rem;
            background: rgba(0, 0, 0, 0.3);
            border-radius: 1rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }

        .time-label {
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: rgba(255, 255, 255, 0.5);
            margin-bottom: 0.5rem;
        }

        .time-value {
            font-size: 1.8rem;
            font-weight: 700;
            font-family: monospace;
            color: #3b82f6;
        }

        .time-value input {
            background: rgba(0, 0, 0, 0.5);
            border: 1px solid rgba(59, 130, 246, 0.3);
            color: #3b82f6;
            padding: 0.5rem;
            border-radius: 0.5rem;
            font-size: 1.5rem;
            width: 150px;
            text-align: center;
            font-family: monospace;
        }

        /* Playback Controls */
        .playback-controls {
            display: flex;
            justify-content: center;
            gap: 1rem;
            margin: 1rem 2rem;
            padding: 1rem;
            background: rgba(0, 0, 0, 0.3);
            border-radius: 3rem;
        }

        .play-btn {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            background: linear-gradient(135deg, #3b82f6, #8b5cf6);
            border: none;
            color: white;
            font-size: 1.5rem;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .play-btn:hover {
            transform: scale(1.1);
            box-shadow: 0 0 20px rgba(59, 130, 246, 0.5);
        }

        .mode-badge {
            background: rgba(59, 130, 246, 0.2);
            padding: 0.5rem 1rem;
            border-radius: 2rem;
            font-size: 0.8rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        /* Action Buttons */
        .action-buttons {
            display: flex;
            gap: 1rem;
            margin: 1rem 2rem 2rem 2rem;
        }

        .btn {
            flex: 1;
            padding: 1rem;
            border: none;
            border-radius: 1rem;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.75rem;
        }

        .btn-primary {
            background: linear-gradient(135deg, #3b82f6, #8b5cf6);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(59, 130, 246, 0.4);
        }

        .btn-success {
            background: linear-gradient(135deg, #10b981, #059669);
            color: white;
        }

        .btn-danger {
            background: linear-gradient(135deg, #ef4444, #dc2626);
            color: white;
        }

        .btn-secondary {
            background: rgba(255, 255, 255, 0.1);
            color: white;
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        /* Progress Overlay */
        .progress-overlay {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.9);
            display: none;
            justify-content: center;
            align-items: center;
            z-index: 9999;
        }

        .progress-overlay.show {
            display: flex;
        }

        .progress-card {
            background: #1e1b4b;
            padding: 2rem;
            border-radius: 1.5rem;
            text-align: center;
        }

        .spinner {
            width: 50px;
            height: 50px;
            border: 3px solid rgba(59, 130, 246, 0.3);
            border-top-color: #3b82f6;
            border-radius: 50%;
            animation: spin 1s linear infinite;
            margin: 0 auto 1rem;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }

        /* Toast */
        .toast {
            position: fixed;
            bottom: 2rem;
            right: 2rem;
            background: rgba(0, 0, 0, 0.9);
            backdrop-filter: blur(10px);
            padding: 1rem 1.5rem;
            border-radius: 1rem;
            border-left: 4px solid #3b82f6;
            display: none;
            z-index: 10000;
            animation: slideIn 0.3s ease;
        }

        .toast.show {
            display: block;
        }

        @keyframes slideIn {
            from {
                transform: translateX(100%);
                opacity: 0;
            }
            to {
                transform: translateX(0);
                opacity: 1;
            }
        }

        @media (max-width: 768px) {
            .main-container {
                padding: 1rem;
            }
            
            .hero h1 {
                font-size: 1.8rem;
            }
            
            .time-panel {
                flex-direction: column;
            }
            
            .time-value input {
                width: 100px;
                font-size: 1.2rem;
            }
            
            .action-buttons {
                flex-direction: column;
            }
            
            .playback-controls {
                margin: 1rem;
            }
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <div class="nav-container">
            <div class="logo">
                <i class="fas fa-waveform"></i>
                <span>MP3 Trimmer Pro</span>
            </div>
            <div class="mode-badge" id="playModeBadge">
                <i class="fas fa-play-circle"></i>
                <span>Selection Mode</span>
            </div>
        </div>
    </nav>

    <div class="main-container">
        <div class="hero">
            <h1>Professional Audio Editor</h1>
            <p>Drag handles to select region | Play only selected part | Precise trimming</p>
        </div>

        <!-- Upload Area -->
        <div class="upload-area" id="uploadArea">
            <i class="fas fa-cloud-upload-alt" style="font-size: 3rem; margin-bottom: 1rem; color: #3b82f6;"></i>
            <p style="margin-bottom: 0.5rem; font-size: 1.2rem;">Click or drag & drop your MP3 file</p>
            <small style="color: rgba(255,255,255,0.5);">Maximum 50MB · MP3 format only</small>
            <input type="file" id="fileInput" accept=".mp3,audio/mpeg" style="display: none;">
        </div>

        <!-- Editor -->
        <div class="editor-card" id="editorCard">
            <div class="file-header">
                <div class="file-info">
                    <div class="file-icon">
                        <i class="fas fa-music"></i>
                    </div>
                    <div class="file-details">
                        <h3 id="fileName">Eunice Njeri - Pokea Sifa.mp3</h3>
                        <p id="fileSize">5:36 · 12.8 MB</p>
                    </div>
                </div>
                <div class="duration-badge">
                    <i class="far fa-clock"></i>
                    <span id="totalDuration">00:00</span>
                </div>
            </div>

            <!-- Waveform -->
            <div class="waveform-container">
                <div class="waveform-wrapper" id="waveformWrapper" style="position: relative;">
                    <canvas id="waveformCanvas" width="1000" height="200"></canvas>
                    <div id="selectionOverlay" class="selection-overlay" style="display: none;"></div>
                    <div id="startHandle" class="selection-handle" style="display: none; left: 0;"></div>
                    <div id="endHandle" class="selection-handle end" style="display: none; left: 100%;"></div>
                </div>
            </div>

            <!-- Time Panel -->
            <div class="time-panel">
                <div class="time-card">
                    <div class="time-label">START TIME</div>
                    <div class="time-value">
                        <input type="text" id="startTimeInput" value="00:00">
                    </div>
                </div>
                <div class="time-card">
                    <div class="time-label">END TIME</div>
                    <div class="time-value">
                        <input type="text" id="endTimeInput" value="00:00">
                    </div>
                </div>
                <div class="time-card">
                    <div class="time-label">SELECTED DURATION</div>
                    <div class="time-value" id="selectedDuration">00:00</div>
                </div>
            </div>

            <!-- Playback Controls -->
            <div class="playback-controls">
                <button class="play-btn" id="playSelectionBtn">
                    <i class="fas fa-play"></i>
                </button>
                <button class="play-btn" id="stopBtn" style="background: rgba(255,255,255,0.1);">
                    <i class="fas fa-stop"></i>
                </button>
                <div style="flex: 1; text-align: center;">
                    <small style="color: rgba(255,255,255,0.5);">Playing selected region only</small>
                    <div id="currentTimeDisplay" style="font-family: monospace; margin-top: 5px;">00:00 / 00:00</div>
                </div>
            </div>

            <!-- Action Buttons -->
            <div class="action-buttons">
                <button class="btn btn-primary" id="trimBtn">
                    <i class="fas fa-cut"></i> Trim Selected Region
                </button>
                <button class="btn btn-secondary" id="resetSelectionBtn">
                    <i class="fas fa-undo-alt"></i> Reset
                </button>
                <button class="btn btn-danger" id="clearBtn">
                    <i class="fas fa-trash"></i> Clear
                </button>
            </div>
            <div class="action-buttons" id="downloadSection" style="display: none;">
                <button class="btn btn-success" id="downloadBtn">
                    <i class="fas fa-download"></i> Download Trimmed MP3
                </button>
            </div>
        </div>
    </div>

    <!-- Progress Overlay -->
    <div class="progress-overlay" id="progressOverlay">
        <div class="progress-card">
            <div class="spinner"></div>
            <p id="progressText">Processing...</p>
        </div>
    </div>

    <!-- Toast -->
    <div class="toast" id="toast">
        <i class="fas fa-check-circle" style="color: #10b981;"></i>
        <span id="toastMessage"></span>
    </div>

    <!-- Audio Element (hidden, used for playing selection) -->
    <audio id="audioElement" style="display: none;"></audio>

    <script src="https://cdn.jsdelivr.net/npm/wavesurfer.js@7"></script>
    <script>
        let wavesurfer = null;
        let currentFileId = null;
        let currentDuration = 0;
        let startTime = 0;
        let endTime = 0;
        let audioUrl = null;
        let isPlaying = false;
        let playInterval = null;

        // DOM Elements
        const uploadArea = document.getElementById('uploadArea');
        const fileInput = document.getElementById('fileInput');
        const editorCard = document.getElementById('editorCard');
        const fileNameSpan = document.getElementById('fileName');
        const fileSizeSpan = document.getElementById('fileSize');
        const totalDurationSpan = document.getElementById('totalDuration');
        const startTimeInput = document.getElementById('startTimeInput');
        const endTimeInput = document.getElementById('endTimeInput');
        const selectedDurationSpan = document.getElementById('selectedDuration');
        const playSelectionBtn = document.getElementById('playSelectionBtn');
        const stopBtn = document.getElementById('stopBtn');
        const trimBtn = document.getElementById('trimBtn');
        const resetSelectionBtn = document.getElementById('resetSelectionBtn');
        const clearBtn = document.getElementById('clearBtn');
        const downloadSection = document.getElementById('downloadSection');
        const downloadBtn = document.getElementById('downloadBtn');
        const progressOverlay = document.getElementById('progressOverlay');
        const progressText = document.getElementById('progressText');
        const toast = document.getElementById('toast');
        const toastMessage = document.getElementById('toastMessage');
        const currentTimeDisplay = document.getElementById('currentTimeDisplay');
        const audioElement = document.getElementById('audioElement');
        const startHandle = document.getElementById('startHandle');
        const endHandle = document.getElementById('endHandle');
        const selectionOverlay = document.getElementById('selectionOverlay');
        const waveformWrapper = document.getElementById('waveformWrapper');

        // Show toast
        function showToast(message, isError = false) {
            toastMessage.textContent = message;
            toast.style.borderLeftColor = isError ? '#ef4444' : '#3b82f6';
            toast.querySelector('i').style.color = isError ? '#ef4444' : '#10b981';
            toast.classList.add('show');
            setTimeout(() => toast.classList.remove('show'), 3000);
        }

        // Show/hide progress
        function showProgress(show, text = 'Processing...') {
            progressText.textContent = text;
            if (show) {
                progressOverlay.classList.add('show');
            } else {
                progressOverlay.classList.remove('show');
            }
        }

        // Format seconds to MM:SS
        function formatTime(seconds) {
            const mins = Math.floor(seconds / 60);
            const secs = Math.floor(seconds % 60);
            return `${mins.toString().padStart(2, '0')}:${secs.toString().padStart(2, '0')}`;
        }

        // Format seconds to MM:SS.ms
        function formatTimePrecise(seconds) {
            const mins = Math.floor(seconds / 60);
            const secs = Math.floor(seconds % 60);
            const ms = Math.floor((seconds % 1) * 100);
            return `${mins.toString().padStart(2, '0')}:${secs.toString().padStart(2, '0')}.${ms.toString().padStart(2, '0')}`;
        }

        // Parse MM:SS to seconds
        function parseTime(timeStr) {
            const parts = timeStr.split(':');
            if (parts.length === 2) {
                return parseInt(parts[0]) * 60 + parseInt(parts[1]);
            }
            return 0;
        }

        // Update UI with current selection
        function updateSelectionUI() {
            startTimeInput.value = formatTime(startTime);
            endTimeInput.value = formatTime(endTime);
            const duration = endTime - startTime;
            selectedDurationSpan.textContent = formatTime(duration);
            
            // Update waveform selection overlay
            if (wavesurfer && currentDuration > 0) {
                const startPercent = (startTime / currentDuration) * 100;
                const endPercent = (endTime / currentDuration) * 100;
                const widthPercent = endPercent - startPercent;
                
                selectionOverlay.style.display = 'block';
                selectionOverlay.style.left = `${startPercent}%`;
                selectionOverlay.style.width = `${widthPercent}%`;
                
                startHandle.style.display = 'block';
                startHandle.style.left = `${startPercent}%`;
                
                endHandle.style.display = 'block';
                endHandle.style.left = `${endPercent}%`;
            }
        }

        // Play only selected region
        function playSelection() {
            if (!audioElement.src || !currentDuration) return;
            
            stopPlayback();
            audioElement.currentTime = startTime;
            audioElement.play();
            isPlaying = true;
            playSelectionBtn.innerHTML = '<i class="fas fa-pause"></i>';
            
            // Update current time display
            playInterval = setInterval(() => {
                if (audioElement.currentTime >= endTime) {
                    stopPlayback();
                } else if (isPlaying) {
                    const current = audioElement.currentTime - startTime;
                    const total = endTime - startTime;
                    currentTimeDisplay.textContent = `${formatTimePrecise(current)} / ${formatTimePrecise(total)}`;
                }
            }, 100);
            
            // Stop when reaching end time
            audioElement.addEventListener('timeupdate', function onTimeUpdate() {
                if (audioElement.currentTime >= endTime) {
                    stopPlayback();
                    audioElement.removeEventListener('timeupdate', onTimeUpdate);
                }
            });
        }
        
        function stopPlayback() {
            if (playInterval) {
                clearInterval(playInterval);
                playInterval = null;
            }
            audioElement.pause();
            isPlaying = false;
            playSelectionBtn.innerHTML = '<i class="fas fa-play"></i>';
            currentTimeDisplay.textContent = `00:00 / ${formatTimePrecise(endTime - startTime)}`;
        }

        // Initialize waveform with drag handles
        function initWaveform(url, file) {
            if (wavesurfer) {
                wavesurfer.destroy();
            }
            
            wavesurfer = WaveSurfer.create({
                container: '#waveformCanvas',
                waveColor: 'rgba(59, 130, 246, 0.3)',
                progressColor: '#3b82f6',
                cursorColor: '#8b5cf6',
                cursorWidth: 2,
                height: 200,
                responsive: true,
                normalize: true,
                barWidth: 3,
                barGap: 2,
                barRadius: 4
            });
            
            wavesurfer.load(url);
            
            wavesurfer.on('ready', () => {
                currentDuration = wavesurfer.getDuration();
                endTime = currentDuration;
                updateSelectionUI();
                totalDurationSpan.textContent = formatTime(currentDuration);
                
                // Setup drag handles
                setupDragHandles();
            });
            
            wavesurfer.on('click', (relativeX) => {
                const time = relativeX * currentDuration;
                if (Math.abs(time - startTime) < Math.abs(time - endTime)) {
                    startTime = Math.min(time, endTime - 0.1);
                    updateSelectionUI();
                } else {
                    endTime = Math.max(time, startTime + 0.1);
                    updateSelectionUI();
                }
                stopPlayback();
            });
        }
        
        // Setup draggable handles
        function setupDragHandles() {
            let activeHandle = null;
            
            const startDrag = (e, handle, isStart) => {
                e.preventDefault();
                activeHandle = { handle, isStart };
                
                const onMouseMove = (moveEvent) => {
                    const rect = waveformWrapper.getBoundingClientRect();
                    let x = (moveEvent.clientX - rect.left) / rect.width;
                    x = Math.max(0, Math.min(1, x));
                    const time = x * currentDuration;
                    
                    if (isStart) {
                        startTime = Math.min(time, endTime - 0.1);
                    } else {
                        endTime = Math.max(time, startTime + 0.1);
                    }
                    updateSelectionUI();
                    stopPlayback();
                };
                
                const onMouseUp = () => {
                    document.removeEventListener('mousemove', onMouseMove);
                    document.removeEventListener('mouseup', onMouseUp);
                    activeHandle = null;
                };
                
                document.addEventListener('mousemove', onMouseMove);
                document.addEventListener('mouseup', onMouseUp);
            };
            
            startHandle.addEventListener('mousedown', (e) => startDrag(e, startHandle, true));
            endHandle.addEventListener('mousedown', (e) => startDrag(e, endHandle, false));
        }

        // Upload file
        function uploadFile(file) {
            showProgress(true, 'Uploading file...');
            
            const formData = new FormData();
            formData.append('audioFile', file);
            
            const xhr = new XMLHttpRequest();
            xhr.open('POST', 'upload', true);
            
            xhr.onload = function() {
                if (xhr.status === 200) {
                    try {
                        const response = JSON.parse(xhr.responseText);
                        if (response.success) {
                            currentFileId = response.fileId;
                            currentDuration = response.duration;
                            startTime = 0;
                            endTime = currentDuration;
                            
                            const reader = new FileReader();
                            reader.onload = function(e) {
                                audioUrl = e.target.result;
                                audioElement.src = audioUrl;
                                initWaveform(audioUrl, file);
                                
                                fileNameSpan.textContent = file.name;
                                const fileSizeMB = (file.size / (1024 * 1024)).toFixed(1);
                                fileSizeSpan.textContent = `${formatTime(currentDuration)} · ${fileSizeMB} MB`;
                                
                                uploadArea.style.display = 'none';
                                editorCard.style.display = 'block';
                                showProgress(false);
                                showToast('File loaded successfully! Click and drag handles to select region');
                            };
                            reader.readAsDataURL(file);
                        } else {
                            showProgress(false);
                            showToast(response.message || 'Upload failed', true);
                        }
                    } catch(e) {
                        showProgress(false);
                        showToast('Error processing response', true);
                    }
                } else {
                    showProgress(false);
                    showToast('Upload failed. Please try again.', true);
                }
            };
            
            xhr.onerror = function() {
                showProgress(false);
                showToast('Network error. Please check your connection.', true);
            };
            
            xhr.send(formData);
        }

        // Trim file
        function trimFile() {
            if (startTime >= endTime) {
                showToast('Start time must be less than end time', true);
                return;
            }
            
            showProgress(true, 'Trimming audio...');
            
            const xhr = new XMLHttpRequest();
            xhr.open('POST', 'trim', true);
            xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
            
            xhr.onload = function() {
                if (xhr.status === 200) {
                    try {
                        const response = JSON.parse(xhr.responseText);
                        if (response.success) {
                            showProgress(false);
                            downloadSection.style.display = 'flex';
                            stopPlayback();
                            showToast('Audio trimmed successfully! Click download to save');
                        } else {
                            showProgress(false);
                            showToast(response.message || 'Trim failed', true);
                        }
                    } catch(e) {
                        showProgress(false);
                        showToast('Error processing response', true);
                    }
                } else {
                    showProgress(false);
                    showToast('Trim failed. Please try again.', true);
                }
            };
            
            xhr.onerror = function() {
                showProgress(false);
                showToast('Network error during trimming', true);
            };
            
            xhr.send(`start=${startTime}&end=${endTime}`);
        }

        // Reset selection
        function resetSelection() {
            startTime = 0;
            endTime = currentDuration;
            updateSelectionUI();
            stopPlayback();
            if (wavesurfer) {
                wavesurfer.seekTo(0);
            }
            downloadSection.style.display = 'none';
            showToast('Selection reset to full file');
        }

        // Clear all
        function clearAll() {
            if (wavesurfer) {
                wavesurfer.destroy();
                wavesurfer = null;
            }
            if (audioUrl) {
                URL.revokeObjectURL(audioUrl);
                audioUrl = null;
            }
            stopPlayback();
            
            const xhr = new XMLHttpRequest();
            xhr.open('POST', 'clear', true);
            xhr.send();
            
            uploadArea.style.display = 'block';
            editorCard.style.display = 'none';
            downloadSection.style.display = 'none';
            fileInput.value = '';
            showToast('Session cleared!');
        }

        // Download file
        function downloadFile() {
            window.location.href = 'download';
            showToast('Download started!');
        }

        // Event listeners
        startTimeInput.addEventListener('change', () => {
            let newTime = parseTime(startTimeInput.value);
            if (isNaN(newTime)) newTime = 0;
            newTime = Math.max(0, Math.min(newTime, endTime - 0.1));
            startTime = newTime;
            updateSelectionUI();
            stopPlayback();
        });
        
        endTimeInput.addEventListener('change', () => {
            let newTime = parseTime(endTimeInput.value);
            if (isNaN(newTime)) newTime = currentDuration;
            newTime = Math.min(currentDuration, Math.max(newTime, startTime + 0.1));
            endTime = newTime;
            updateSelectionUI();
            stopPlayback();
        });
        
        playSelectionBtn.addEventListener('click', playSelection);
        stopBtn.addEventListener('click', stopPlayback);
        trimBtn.addEventListener('click', trimFile);
        resetSelectionBtn.addEventListener('click', resetSelection);
        clearBtn.addEventListener('click', clearAll);
        downloadBtn.addEventListener('click', downloadFile);
        
        // Upload handlers
        uploadArea.addEventListener('click', () => fileInput.click());
        
        fileInput.addEventListener('change', (e) => {
            if (e.target.files && e.target.files.length > 0) {
                const file = e.target.files[0];
                if (file.type === 'audio/mpeg' || file.name.toLowerCase().endsWith('.mp3')) {
                    uploadFile(file);
                } else {
                    showToast('Please select a valid MP3 file', true);
                }
            }
        });
        
        // Drag and drop
        uploadArea.addEventListener('dragover', (e) => {
            e.preventDefault();
            uploadArea.style.borderColor = '#3b82f6';
            uploadArea.style.background = 'rgba(59, 130, 246, 0.1)';
        });
        
        uploadArea.addEventListener('dragleave', (e) => {
            e.preventDefault();
            uploadArea.style.borderColor = 'rgba(59, 130, 246, 0.5)';
            uploadArea.style.background = 'rgba(255, 255, 255, 0.03)';
        });
        
        uploadArea.addEventListener('drop', (e) => {
            e.preventDefault();
            uploadArea.style.borderColor = 'rgba(59, 130, 246, 0.5)';
            uploadArea.style.background = 'rgba(255, 255, 255, 0.03)';
            
            const files = e.dataTransfer.files;
            if (files && files.length > 0) {
                const file = files[0];
                if (file.type === 'audio/mpeg' || file.name.toLowerCase().endsWith('.mp3')) {
                    uploadFile(file);
                } else {
                    showToast('Please drop a valid MP3 file', true);
                }
            }
        });
        
        console.log('Professional MP3 Trimmer Ready!');
    </script>
</body>
</html>