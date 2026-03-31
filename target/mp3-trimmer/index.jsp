<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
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
        }

        .player-card {
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(20px);
            border-radius: 2rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
            overflow: hidden;
            margin-bottom: 2rem;
        }

        .player-header {
            padding: 1.5rem;
            background: rgba(0, 0, 0, 0.3);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .file-info {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 1rem;
        }

        .file-name-display {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .file-name-display i {
            font-size: 2rem;
            color: #a855f7;
        }

        .duration-badge {
            background: rgba(168, 85, 247, 0.2);
            padding: 0.5rem 1rem;
            border-radius: 2rem;
            border: 1px solid rgba(168, 85, 247, 0.3);
            font-size: 0.9rem;
        }

        .audio-player {
            padding: 2rem;
            background: rgba(0, 0, 0, 0.2);
        }

        audio {
            width: 100%;
            margin-bottom: 2rem;
            border-radius: 1rem;
        }

        .waveform-container {
            position: relative;
            margin: 2rem 0;
            background: rgba(0, 0, 0, 0.3);
            border-radius: 1rem;
            padding: 1rem;
            cursor: crosshair;
            user-select: none;
            touch-action: none;
        }

        #waveform {
            width: 100%;
            height: 150px;
            cursor: crosshair;
        }

        .selection-overlay {
            position: absolute;
            height: 150px;
            background: rgba(168, 85, 247, 0.35);
            border: 2px solid #a855f7;
            top: 1rem;
            pointer-events: none;
            border-radius: 4px;
            z-index: 10;
        }

        .selection-handle {
            position: absolute;
            width: 5px;
            height: 150px;
            background: #ec4899;
            cursor: ew-resize;
            top: 1rem;
            z-index: 20;
            border-radius: 3px;
        }

        .selection-handle::before {
            content: '◀';
            position: absolute;
            left: -10px;
            top: -20px;
            color: #ec4899;
            font-size: 14px;
            font-weight: bold;
        }

        .selection-handle.right::before {
            content: '▶';
            left: auto;
            right: -10px;
        }

        /* Touch-friendly handle area */
        .selection-handle::after {
            content: '';
            position: absolute;
            width: 30px;
            height: 150px;
            left: -12px;
            top: 0;
        }

        .selection-handle.right::after {
            left: auto;
            right: -12px;
        }

        /* Playback Cursor - MOVING POINTER */
        .playback-cursor {
            position: absolute;
            width: 3px;
            height: 150px;
            background: #ffffff;
            top: 1rem;
            z-index: 25;
            pointer-events: none;
            border-radius: 2px;
            box-shadow: 0 0 10px rgba(255, 255, 255, 0.8);
            transition: left 0.05s linear;
        }

        .playback-cursor::before {
            content: '🔴';
            position: absolute;
            left: -8px;
            top: -25px;
            font-size: 12px;
            color: #ff4444;
            filter: drop-shadow(0 0 3px rgba(255,68,68,0.5));
        }

        .playback-cursor::after {
            content: '';
            position: absolute;
            left: -1px;
            bottom: -15px;
            width: 5px;
            height: 15px;
            background: #ffffff;
            border-radius: 2px;
        }

        .action-buttons {
            display: flex;
            gap: 1rem;
            margin-top: 2rem;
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
            background: linear-gradient(135deg, #a855f7, #ec4899);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(168, 85, 247, 0.4);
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

        .upload-area {
            border: 2px dashed rgba(168, 85, 247, 0.5);
            border-radius: 1.5rem;
            padding: 3rem;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s;
            background: rgba(255, 255, 255, 0.03);
        }

        .upload-area:hover {
            border-color: #a855f7;
            background: rgba(168, 85, 247, 0.05);
        }

        .progress-overlay {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.8);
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
            min-width: 300px;
        }

        .spinner {
            width: 50px;
            height: 50px;
            border: 3px solid rgba(168, 85, 247, 0.3);
            border-top-color: #a855f7;
            border-radius: 50%;
            animation: spin 1s linear infinite;
            margin: 0 auto 1rem;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }

        .toast {
            position: fixed;
            bottom: 2rem;
            right: 2rem;
            background: rgba(0, 0, 0, 0.9);
            backdrop-filter: blur(10px);
            padding: 1rem 1.5rem;
            border-radius: 1rem;
            border-left: 4px solid #a855f7;
            display: none;
            z-index: 10000;
            animation: slideIn 0.3s ease;
        }

        .toast.show {
            display: block;
        }

        @keyframes slideIn {
            from { transform: translateX(100%); opacity: 0; }
            to { transform: translateX(0); opacity: 1; }
        }

        /* Mobile responsive */
        @media (max-width: 768px) {
            .main-container { padding: 1rem; }
            .hero h1 { font-size: 1.8rem; }
            .action-buttons { flex-direction: column; }
            .selection-handle::before { font-size: 10px; top: -15px; }
            .selection-handle::after {
                width: 40px;
                left: -15px;
            }
            .selection-handle.right::after {
                right: -15px;
            }
            .playback-cursor::before {
                font-size: 10px;
                top: -20px;
                left: -5px;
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
            <div class="file-status" id="fileStatus">
                <i class="fas fa-circle" style="font-size: 10px; color: #ef4444;"></i>
                <span style="margin-left: 8px;">No file loaded</span>
            </div>
        </div>
    </nav>

    <div class="main-container">
        <div class="hero">
            <h1>Professional Audio Trimmer</h1>
            <p>Tap and drag on waveform to select region | Drag pink handles to adjust | 🔴 Cursor follows playback</p>
        </div>

        <!-- Upload Section -->
        <div class="player-card" id="uploadCard">
            <div class="player-header">
                <h3><i class="fas fa-cloud-upload-alt"></i> Upload Your MP3</h3>
            </div>
            <div class="audio-player">
                <div class="upload-area" id="uploadArea">
                    <i class="fas fa-music" style="font-size: 3rem; margin-bottom: 1rem; color: #a855f7;"></i>
                    <p style="margin-bottom: 0.5rem;">Click or drag & drop your MP3 file</p>
                    <small style="color: rgba(255,255,255,0.5);">Maximum 50MB · MP3 format only</small>
                    <input type="file" id="fileInput" accept=".mp3,audio/mpeg" style="display: none;">
                </div>
            </div>
        </div>

        <!-- Editor Section -->
        <div class="player-card" id="editorCard" style="display: none;">
            <div class="player-header">
                <div class="file-info">
                    <div class="file-name-display">
                        <i class="fas fa-headphones"></i>
                        <div class="file-details">
                            <h3 id="audioFileName">Loading...</h3>
                            <p id="audioFileSize">0 KB</p>
                        </div>
                    </div>
                    <div class="duration-badge">
                        <i class="far fa-clock"></i>
                        <span id="totalDuration">00:00</span>
                    </div>
                </div>
            </div>

            <div class="audio-player">
                <audio id="audioPlayer" controls style="width: 100%;">
                    <source src="" type="audio/mpeg">
                </audio>

                <div class="waveform-container" id="waveformContainer">
                    <div id="waveform"></div>
                    <div id="selectionOverlay" class="selection-overlay" style="display: none;"></div>
                    <div id="leftHandle" class="selection-handle" style="display: none;"></div>
                    <div id="rightHandle" class="selection-handle right" style="display: none;"></div>
                    <div id="playbackCursor" class="playback-cursor" style="display: none;"></div>
                </div>

                <div class="action-buttons">
                    <button class="btn btn-primary" id="trimActionBtn">
                        <i class="fas fa-cut"></i> Trim Selected Region
                    </button>
                    <button class="btn btn-secondary" id="resetSelectionBtn">
                        <i class="fas fa-undo-alt"></i> Reset
                    </button>
                    <button class="btn btn-danger" id="clearAllBtn">
                        <i class="fas fa-trash"></i> Clear All
                    </button>
                </div>
                <div class="action-buttons" id="downloadSection" style="display: none;">
                    <button class="btn btn-success" id="downloadBtn">
                        <i class="fas fa-download"></i> Download Trimmed MP3
                    </button>
                </div>
            </div>
        </div>
    </div>

    <div class="progress-overlay" id="progressOverlay">
        <div class="progress-card">
            <div class="spinner"></div>
            <p id="progressText">Processing...</p>
        </div>
    </div>

    <div class="toast" id="toast">
        <i class="fas fa-check-circle"></i>
        <span id="toastMessage"></span>
    </div>

<script src="https://cdn.jsdelivr.net/npm/wavesurfer.js@7"></script>
<script>
    // Global variables
    let wavesurfer = null;
    let currentFileId = null;
    let currentDuration = 0;
    let startTime = 0;
    let endTime = 0;
    let audioUrl = null;
    let isDraggingLeft = false;
    let isDraggingRight = false;
    let isDraggingWave = false;
    let dragOriginTime = 0;
    let updateInterval = null;
    let animationFrameId = null;

    // DOM Elements
    const uploadArea = document.getElementById('uploadArea');
    const fileInput = document.getElementById('fileInput');
    const uploadCard = document.getElementById('uploadCard');
    const editorCard = document.getElementById('editorCard');
    const audioPlayer = document.getElementById('audioPlayer');
    const trimActionBtn = document.getElementById('trimActionBtn');
    const resetSelectionBtn = document.getElementById('resetSelectionBtn');
    const clearAllBtn = document.getElementById('clearAllBtn');
    const downloadSection = document.getElementById('downloadSection');
    const downloadBtn = document.getElementById('downloadBtn');
    const progressOverlay = document.getElementById('progressOverlay');
    const progressText = document.getElementById('progressText');
    const toast = document.getElementById('toast');
    const toastMessage = document.getElementById('toastMessage');
    const audioFileName = document.getElementById('audioFileName');
    const audioFileSize = document.getElementById('audioFileSize');
    const totalDurationSpan = document.getElementById('totalDuration');
    const selectionOverlay = document.getElementById('selectionOverlay');
    const leftHandle = document.getElementById('leftHandle');
    const rightHandle = document.getElementById('rightHandle');
    const playbackCursor = document.getElementById('playbackCursor');
    const waveformDiv = document.getElementById('waveform');

    function showToast(message, isError = false) {
        toastMessage.textContent = message;
        toast.style.borderLeftColor = isError ? '#ef4444' : '#10b981';
        toast.querySelector('i').style.color = isError ? '#ef4444' : '#10b981';
        toast.classList.add('show');
        setTimeout(() => toast.classList.remove('show'), 3000);
    }

    function showProgress(show, text = 'Processing...') {
        progressText.textContent = text;
        if (show) {
            progressOverlay.classList.add('show');
        } else {
            progressOverlay.classList.remove('show');
        }
    }

    function formatTime(seconds) {
        let secs = parseFloat(seconds);
        if (isNaN(secs) || secs < 0) secs = 0;
        const mins = Math.floor(secs / 60);
        const remainingSecs = Math.floor(secs % 60);
        return `${mins.toString().padStart(2, '0')}:${remainingSecs.toString().padStart(2, '0')}`;
    }

    function formatSimpleTime(seconds) {
        let secs = parseFloat(seconds);
        if (isNaN(secs) || secs < 0) secs = 0;
        const mins = Math.floor(secs / 60);
        const remainingSecs = Math.floor(secs % 60);
        return `${mins}:${remainingSecs.toString().padStart(2, '0')}`;
    }

    // Update playback cursor position based on current audio time
    function updatePlaybackCursor() {
        if (!currentDuration || currentDuration <= 0) return;
        if (!playbackCursor) return;
        
        const waveformRect = waveformDiv.getBoundingClientRect();
        if (waveformRect.width <= 0) return;
        
        const currentTime = audioPlayer.currentTime;
        
        // Only show cursor if audio is playing or paused within selection
        if (currentTime >= startTime && currentTime <= endTime) {
            playbackCursor.style.display = 'block';
            const cursorPx = (currentTime / currentDuration) * waveformRect.width;
            playbackCursor.style.left = cursorPx + 'px';
        } else if (currentTime < startTime) {
            // If before selection, show at start
            const startPx = (startTime / currentDuration) * waveformRect.width;
            playbackCursor.style.left = startPx + 'px';
            playbackCursor.style.display = 'block';
        } else if (currentTime > endTime) {
            // If after selection, show at end
            const endPx = (endTime / currentDuration) * waveformRect.width;
            playbackCursor.style.left = endPx + 'px';
            playbackCursor.style.display = 'block';
        } else {
            playbackCursor.style.display = 'block';
        }
    }

    // Animation loop for smooth cursor movement
    function startCursorAnimation() {
        if (animationFrameId) {
            cancelAnimationFrame(animationFrameId);
        }
        
        function animate() {
            updatePlaybackCursor();
            animationFrameId = requestAnimationFrame(animate);
        }
        
        animate();
    }

    // Update audio player current time display
    function updateAudioPlayerTime() {
        if (audioPlayer) {
            if (audioPlayer.currentTime !== startTime) {
                audioPlayer.currentTime = startTime;
            }
        }
    }

    // Update the total duration badge to show end time
    function updateDurationBadge() {
        if (totalDurationSpan && endTime > 0) {
            totalDurationSpan.textContent = formatSimpleTime(endTime);
        }
    }

    // Update waveform overlay
    function updateWaveformOverlay() {
        if (!currentDuration || currentDuration <= 0) return;
        
        const waveformRect = waveformDiv.getBoundingClientRect();
        if (waveformRect.width <= 0) return;

        const leftPx = (startTime / currentDuration) * waveformRect.width;
        const rightPx = (endTime / currentDuration) * waveformRect.width;
        
        if (!isNaN(leftPx) && !isNaN(rightPx) && rightPx > leftPx) {
            selectionOverlay.style.display = 'block';
            selectionOverlay.style.left = leftPx + 'px';
            selectionOverlay.style.width = (rightPx - leftPx) + 'px';

            leftHandle.style.display = 'block';
            leftHandle.style.left = leftPx + 'px';

            rightHandle.style.display = 'block';
            rightHandle.style.left = rightPx + 'px';
        }
        
        // Update audio player time when left handle moves
        updateAudioPlayerTime();
        // Update duration badge when right handle moves
        updateDurationBadge();
        // Update playback cursor
        updatePlaybackCursor();
    }

    // Convert clientX to time in seconds
    function clientXToTime(clientX) {
        const rect = waveformDiv.getBoundingClientRect();
        let x = clientX - rect.left;
        x = Math.max(0, Math.min(x, rect.width));
        return (x / rect.width) * currentDuration;
    }

    // Update time from handle drag
    function updateTimeFromPosition(clientX, isLeftHandle) {
        const time = clientXToTime(clientX);
        if (isLeftHandle) {
            startTime = Math.max(0, Math.min(time, endTime - 0.1));
        } else {
            endTime = Math.min(currentDuration, Math.max(time, startTime + 0.1));
        }
        updateWaveformOverlay();
    }

    // Initialize waveform
    function initWaveform(url) {
        if (wavesurfer) {
            wavesurfer.destroy();
        }

        wavesurfer = WaveSurfer.create({
            container: '#waveform',
            waveColor: 'rgba(168, 85, 247, 0.5)',
            progressColor: '#a855f7',
            cursorColor: '#ec4899',
            cursorWidth: 2,
            height: 150,
            responsive: true,
            normalize: true,
            barWidth: 2,
            barGap: 1,
            barRadius: 3
        });

        wavesurfer.load(url);

        wavesurfer.on('ready', () => {
            currentDuration = wavesurfer.getDuration();
            startTime = 0;
            endTime = currentDuration;
            totalDurationSpan.textContent = formatSimpleTime(currentDuration);
            updateWaveformOverlay();
            console.log('Waveform ready - Duration:', currentDuration, 'seconds');
            
            // Start cursor animation
            startCursorAnimation();
        });

        window.addEventListener('resize', () => {
            setTimeout(() => {
                updateWaveformOverlay();
                updatePlaybackCursor();
            }, 100);
        });
    }

    // Drag on waveform to create selection
    function startWaveDrag(e) {
        if (!currentDuration) return;
        
        const target = e.target;
        const isLeft = target === leftHandle || leftHandle.contains(target);
        const isRight = target === rightHandle || rightHandle.contains(target);
        
        if (isLeft || isRight) return;
        
        isDraggingWave = true;
        const clientX = e.clientX || (e.touches && e.touches[0]?.clientX);
        if (clientX) {
            dragOriginTime = clientXToTime(clientX);
            startTime = dragOriginTime;
            endTime = dragOriginTime + 0.05;
            if (endTime > currentDuration) endTime = currentDuration;
            updateWaveformOverlay();
        }
        e.preventDefault();
    }

    // Handle drag movement
    function onDragMove(e) {
        const clientX = e.clientX || (e.touches && e.touches[0]?.clientX);
        if (!clientX) return;
        
        if (isDraggingLeft) {
            updateTimeFromPosition(clientX, true);
        } else if (isDraggingRight) {
            updateTimeFromPosition(clientX, false);
        } else if (isDraggingWave) {
            const t = clientXToTime(clientX);
            if (t >= dragOriginTime) {
                startTime = dragOriginTime;
                endTime = Math.min(t, currentDuration);
            } else {
                startTime = Math.max(t, 0);
                endTime = dragOriginTime;
            }
            updateWaveformOverlay();
        }
    }

    // End drag
    function endDrag() {
        isDraggingLeft = false;
        isDraggingRight = false;
        isDraggingWave = false;
        document.body.style.cursor = '';
    }

    // Drag handle functionality
    function initDragHandles() {
        leftHandle.addEventListener('mousedown', (e) => {
            e.preventDefault();
            e.stopPropagation();
            isDraggingLeft = true;
            document.body.style.cursor = 'ew-resize';
        });

        rightHandle.addEventListener('mousedown', (e) => {
            e.preventDefault();
            e.stopPropagation();
            isDraggingRight = true;
            document.body.style.cursor = 'ew-resize';
        });

        // Touch events for mobile
        leftHandle.addEventListener('touchstart', (e) => {
            e.preventDefault();
            e.stopPropagation();
            isDraggingLeft = true;
        }, { passive: false });

        rightHandle.addEventListener('touchstart', (e) => {
            e.preventDefault();
            e.stopPropagation();
            isDraggingRight = true;
        }, { passive: false });
    }

    // Add drag events to waveform canvas
    if (waveformDiv) {
        waveformDiv.addEventListener('mousedown', startWaveDrag);
        waveformDiv.addEventListener('touchstart', startWaveDrag, { passive: false });
    }

    document.addEventListener('mousemove', onDragMove);
    document.addEventListener('touchmove', onDragMove, { passive: false });
    document.addEventListener('mouseup', endDrag);
    document.addEventListener('touchend', endDrag);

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
                            audioPlayer.src = audioUrl;
                            initWaveform(audioUrl);

                            audioFileName.textContent = file.name;
                            audioFileSize.textContent = (file.size / (1024 * 1024)).toFixed(2) + ' MB';
                            totalDurationSpan.textContent = formatSimpleTime(currentDuration);

                            uploadCard.style.display = 'none';
                            editorCard.style.display = 'block';
                            showProgress(false);
                            showToast('File loaded successfully! Tap and drag on waveform to select region');

                            setTimeout(() => {
                                updateWaveformOverlay();
                            }, 200);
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
        console.log('=== TRIM BUTTON CLICKED ===');
        console.log('Start:', startTime, 'End:', endTime);

        if (startTime >= endTime) {
            showToast('Start time must be less than end time', true);
            return;
        }

        if (startTime < 0 || endTime > currentDuration) {
            showToast('Invalid time selection', true);
            return;
        }

        const params = 'start=' + startTime + '&end=' + endTime;
        console.log('Sending:', params);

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
                        showToast('Audio trimmed successfully!');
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

        xhr.send(params);
    }

    function downloadFile() {
        window.location.href = 'download';
        showToast('Download started!');
    }

    function resetSelection() {
        startTime = 0;
        endTime = currentDuration;
        updateWaveformOverlay();
        if (wavesurfer) {
            wavesurfer.seekTo(0);
        }
        downloadSection.style.display = 'none';
        showToast('Selection reset to full file');
    }

    function clearAll() {
        if (wavesurfer) {
            wavesurfer.destroy();
            wavesurfer = null;
        }
        if (audioUrl) {
            URL.revokeObjectURL(audioUrl);
            audioUrl = null;
        }
        if (updateInterval) {
            clearInterval(updateInterval);
        }
        if (animationFrameId) {
            cancelAnimationFrame(animationFrameId);
        }

        const xhr = new XMLHttpRequest();
        xhr.open('POST', 'clear', true);
        xhr.send();

        uploadCard.style.display = 'block';
        editorCard.style.display = 'none';
        downloadSection.style.display = 'none';
        fileInput.value = '';
        showToast('Session cleared!');
    }

    // Button handlers
    trimActionBtn.addEventListener('click', trimFile);
    resetSelectionBtn.addEventListener('click', resetSelection);
    clearAllBtn.addEventListener('click', clearAll);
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

    uploadArea.addEventListener('dragover', (e) => {
        e.preventDefault();
        uploadArea.style.borderColor = '#a855f7';
        uploadArea.style.background = 'rgba(168, 85, 247, 0.1)';
    });

    uploadArea.addEventListener('dragleave', (e) => {
        e.preventDefault();
        uploadArea.style.borderColor = 'rgba(168, 85, 247, 0.5)';
        uploadArea.style.background = 'rgba(255, 255, 255, 0.03)';
    });

    uploadArea.addEventListener('drop', (e) => {
        e.preventDefault();
        uploadArea.style.borderColor = 'rgba(168, 85, 247, 0.5)';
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

    // Initialize drag handles
    initDragHandles();

    console.log('Application initialized - Playback cursor follows audio');
</script>
</body>
</html>