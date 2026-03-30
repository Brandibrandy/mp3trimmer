<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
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
            background: rgba(0, 0, 0, 0.5);
            backdrop-filter: blur(20px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            padding: 1rem 2rem;
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .nav-container {
            max-width: 1200px;
            margin: 0 auto;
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
            background: linear-gradient(135deg, #3b82f6, #a855f7);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }

        .main-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 2rem;
        }

        .hero {
            text-align: center;
            margin-bottom: 3rem;
        }

        .hero h1 {
            font-size: 2.5rem;
            font-weight: 800;
            background: linear-gradient(135deg, #fff, #a855f7);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
            margin-bottom: 1rem;
        }

        /* Upload Area - WORKING */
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
            background: rgba(59, 130, 246, 0.1);
            transform: scale(1.02);
        }

        .upload-area.drag-over {
            border-color: #a855f7;
            background: rgba(168, 85, 247, 0.15);
        }

        /* Editor Card */
        .editor-card {
            background: rgba(0, 0, 0, 0.5);
            backdrop-filter: blur(20px);
            border-radius: 1.5rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
            overflow: hidden;
            display: none;
        }

        .file-header {
            padding: 1.5rem;
            background: rgba(0, 0, 0, 0.3);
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
            background: linear-gradient(135deg, #3b82f6, #a855f7);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
        }

        .duration-badge {
            background: rgba(59, 130, 246, 0.2);
            padding: 0.5rem 1rem;
            border-radius: 2rem;
            font-family: monospace;
        }

        /* Waveform */
        .waveform-container {
            padding: 2rem;
            position: relative;
        }

        .waveform-wrapper {
            position: relative;
            background: rgba(0, 0, 0, 0.3);
            border-radius: 1rem;
            padding: 1rem;
            min-height: 200px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        canvas {
            width: 100%;
            height: 180px;
            display: block;
            cursor: pointer;
            border-radius: 0.5rem;
        }

        /* Selection Handles */
        .selection-handle {
            position: absolute;
            width: 4px;
            height: 180px;
            background: #3b82f6;
            cursor: ew-resize;
            top: 1rem;
            border-radius: 2px;
            box-shadow: 0 0 10px rgba(59, 130, 246, 0.5);
            z-index: 10;
        }

        .selection-handle::before {
            content: '◀';
            position: absolute;
            left: -12px;
            top: -20px;
            color: #3b82f6;
            font-size: 12px;
        }

        .selection-handle.end::before {
            content: '▶';
            left: auto;
            right: -12px;
        }

        .selection-overlay {
            position: absolute;
            height: 180px;
            background: rgba(59, 130, 246, 0.25);
            border: 2px solid #3b82f6;
            top: 1rem;
            pointer-events: none;
            border-radius: 4px;
            z-index: 5;
        }

        /* Time Panel */
        .time-panel {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 1rem;
            padding: 1.5rem;
            background: rgba(0, 0, 0, 0.3);
            margin: 0 2rem 1rem 2rem;
            border-radius: 1rem;
        }

        .time-card {
            text-align: center;
        }

        .time-label {
            font-size: 0.7rem;
            text-transform: uppercase;
            color: rgba(255, 255, 255, 0.5);
            margin-bottom: 0.5rem;
        }

        .time-value {
            font-size: 1.5rem;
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
            font-size: 1.2rem;
            width: 130px;
            text-align: center;
            font-family: monospace;
        }

        /* Playback Controls */
        .playback-section {
            display: flex;
            justify-content: center;
            gap: 1rem;
            margin: 1rem 2rem;
            padding: 1rem;
            background: rgba(0, 0, 0, 0.3);
            border-radius: 3rem;
        }

        .play-btn {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background: linear-gradient(135deg, #3b82f6, #a855f7);
            border: none;
            color: white;
            font-size: 1.2rem;
            cursor: pointer;
            transition: all 0.3s;
        }

        .play-btn:hover {
            transform: scale(1.1);
        }

        /* Buttons */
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
            background: linear-gradient(135deg, #3b82f6, #a855f7);
            color: white;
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
        }

        /* Toast */
        .toast {
            position: fixed;
            bottom: 2rem;
            right: 2rem;
            background: rgba(0, 0, 0, 0.9);
            padding: 1rem 1.5rem;
            border-radius: 1rem;
            border-left: 4px solid #10b981;
            display: none;
            z-index: 10000;
        }

        .toast.show {
            display: block;
            animation: slideIn 0.3s ease;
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
            .time-panel {
                grid-template-columns: 1fr;
                margin: 1rem;
            }
            
            .action-buttons {
                flex-direction: column;
                margin: 1rem;
            }
            
            .time-value input {
                width: 100px;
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
            <div id="fileStatusBadge">
                <i class="fas fa-circle" style="font-size: 10px; color: #ef4444;"></i>
                <span style="margin-left: 8px;">No file</span>
            </div>
        </div>
    </nav>

    <div class="main-container">
        <div class="hero">
            <h1>Professional Audio Editor</h1>
            <p>Drag handles to select region • Play only selected part • Precise trimming</p>
        </div>

        <!-- Upload Area -->
        <div class="upload-area" id="uploadArea">
            <i class="fas fa-cloud-upload-alt" style="font-size: 3rem; margin-bottom: 1rem; color: #3b82f6;"></i>
            <p style="font-size: 1.2rem; margin-bottom: 0.5rem;">Click or drag & drop MP3 file</p>
            <small style="color: rgba(255,255,255,0.5);">Max 50MB · MP3 only</small>
            <input type="file" id="fileInput" accept=".mp3,audio/mpeg" style="display: none;">
        </div>

        <!-- Editor -->
        <div class="editor-card" id="editorCard">
            <div class="file-header">
                <div class="file-info">
                    <div class="file-icon"><i class="fas fa-music"></i></div>
                    <div>
                        <h3 id="fileNameDisplay">Loading...</h3>
                        <p id="fileSizeDisplay" style="font-size: 0.8rem; opacity: 0.7;">0 KB</p>
                    </div>
                </div>
                <div class="duration-badge">
                    <i class="far fa-clock"></i> <span id="totalDuration">00:00</span>
                </div>
            </div>

            <div class="waveform-container">
                <div class="waveform-wrapper" id="waveformWrapper" style="position: relative;">
                    <canvas id="waveformCanvas" width="800" height="180"></canvas>
                    <div id="selectionOverlay" class="selection-overlay" style="display: none;"></div>
                    <div id="startHandle" class="selection-handle" style="display: none;"></div>
                    <div id="endHandle" class="selection-handle end" style="display: none;"></div>
                </div>
            </div>

            <div class="time-panel">
                <div class="time-card">
                    <div class="time-label">START TIME</div>
                    <div class="time-value"><input type="text" id="startTime" value="00:00"></div>
                </div>
                <div class="time-card">
                    <div class="time-label">END TIME</div>
                    <div class="time-value"><input type="text" id="endTime" value="00:00"></div>
                </div>
                <div class="time-card">
                    <div class="time-label">SELECTED DURATION</div>
                    <div class="time-value" id="selectedDuration">00:00</div>
                </div>
            </div>

            <div class="playback-section">
                <button class="play-btn" id="playBtn"><i class="fas fa-play"></i></button>
                <button class="play-btn" id="stopBtn" style="background: rgba(255,255,255,0.2);"><i class="fas fa-stop"></i></button>
                <div style="flex: 1; text-align: center;">
                    <small>Playing selected region only</small>
                    <div id="currentTimeDisplay" style="font-family: monospace; margin-top: 5px;">00:00 / 00:00</div>
                </div>
            </div>

            <div class="action-buttons">
                <button class="btn btn-primary" id="trimBtn"><i class="fas fa-cut"></i> Trim Selected</button>
                <button class="btn btn-secondary" id="resetBtn"><i class="fas fa-undo"></i> Reset</button>
                <button class="btn btn-danger" id="clearBtn"><i class="fas fa-trash"></i> Clear</button>
            </div>
            <div class="action-buttons" id="downloadSection" style="display: none;">
                <button class="btn btn-success" id="downloadBtn"><i class="fas fa-download"></i> Download Trimmed MP3</button>
            </div>
        </div>
    </div>

    <div class="toast" id="toast">
        <i class="fas fa-check-circle"></i>
        <span id="toastMsg"></span>
    </div>

    <audio id="audioElement" style="display: none;"></audio>
    <script src="https://cdn.jsdelivr.net/npm/wavesurfer.js@7/dist/wavesurfer.min.js"></script>

    <script>
        // DOM Elements
        const uploadArea = document.getElementById('uploadArea');
        const fileInput = document.getElementById('fileInput');
        const editorCard = document.getElementById('editorCard');
        const fileNameDisplay = document.getElementById('fileNameDisplay');
        const fileSizeDisplay = document.getElementById('fileSizeDisplay');
        const totalDurationSpan = document.getElementById('totalDuration');
        const startTimeInput = document.getElementById('startTime');
        const endTimeInput = document.getElementById('endTime');
        const selectedDurationSpan = document.getElementById('selectedDuration');
        const playBtn = document.getElementById('playBtn');
        const stopBtn = document.getElementById('stopBtn');
        const trimBtn = document.getElementById('trimBtn');
        const resetBtn = document.getElementById('resetBtn');
        const clearBtn = document.getElementById('clearBtn');
        const downloadSection = document.getElementById('downloadSection');
        const downloadBtn = document.getElementById('downloadBtn');
        const toast = document.getElementById('toast');
        const toastMsg = document.getElementById('toastMsg');
        const currentTimeDisplay = document.getElementById('currentTimeDisplay');
        const audioElement = document.getElementById('audioElement');
        const waveformCanvas = document.getElementById('waveformCanvas');
        const waveformWrapper = document.getElementById('waveformWrapper');
        const startHandle = document.getElementById('startHandle');
        const endHandle = document.getElementById('endHandle');
        const selectionOverlay = document.getElementById('selectionOverlay');
        const fileStatusBadge = document.getElementById('fileStatusBadge');

        let wavesurfer = null;
        let currentFileId = null;
        let currentDuration = 0;
        let startTime = 0;
        let endTime = 0;
        let isPlaying = false;
        let playInterval = null;

        function showToast(message, isError = false) {
            toastMsg.textContent = message;
            toast.style.borderLeftColor = isError ? '#ef4444' : '#10b981';
            toast.querySelector('i').style.color = isError ? '#ef4444' : '#10b981';
            toast.classList.add('show');
            setTimeout(() => toast.classList.remove('show'), 3000);
        }

        function formatTime(seconds) {
            const mins = Math.floor(seconds / 60);
            const secs = Math.floor(seconds % 60);
            return `${mins.toString().padStart(2, '0')}:${secs.toString().padStart(2, '0')}`;
        }

        function formatTimePrecise(seconds) {
            const mins = Math.floor(seconds / 60);
            const secs = Math.floor(seconds % 60);
            const ms = Math.floor((seconds % 1) * 100);
            return `${mins.toString().padStart(2, '0')}:${secs.toString().padStart(2, '0')}.${ms.toString().padStart(2, '0')}`;
        }

        function parseTime(timeStr) {
            const parts = timeStr.split(':');
            if (parts.length === 2) {
                return parseInt(parts[0]) * 60 + parseInt(parts[1]);
            }
            return 0;
        }

        function updateSelectionUI() {
            startTimeInput.value = formatTime(startTime);
            endTimeInput.value = formatTime(endTime);
            selectedDurationSpan.textContent = formatTime(endTime - startTime);
            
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

        function stopPlayback() {
            if (playInterval) clearInterval(playInterval);
            audioElement.pause();
            isPlaying = false;
            playBtn.innerHTML = '<i class="fas fa-play"></i>';
            currentTimeDisplay.textContent = `00:00 / ${formatTimePrecise(endTime - startTime)}`;
        }

        function playSelection() {
            if (!audioElement.src || !currentDuration) return;
            stopPlayback();
            audioElement.currentTime = startTime;
            audioElement.play();
            isPlaying = true;
            playBtn.innerHTML = '<i class="fas fa-pause"></i>';
            
            playInterval = setInterval(() => {
                if (audioElement.currentTime >= endTime) {
                    stopPlayback();
                } else if (isPlaying) {
                    const current = audioElement.currentTime - startTime;
                    const total = endTime - startTime;
                    currentTimeDisplay.textContent = `${formatTimePrecise(current)} / ${formatTimePrecise(total)}`;
                }
            }, 100);
            
            audioElement.addEventListener('timeupdate', function onUpdate() {
                if (audioElement.currentTime >= endTime) {
                    stopPlayback();
                    audioElement.removeEventListener('timeupdate', onUpdate);
                }
            });
        }

        function setupDragHandles() {
            let activeHandle = null;
            
            const startDrag = (e, isStart) => {
                e.preventDefault();
                activeHandle = isStart;
                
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
            
            startHandle.addEventListener('mousedown', (e) => startDrag(e, true));
            endHandle.addEventListener('mousedown', (e) => startDrag(e, false));
        }

        function initWaveform(url) {
            if (wavesurfer) wavesurfer.destroy();
            
            wavesurfer = WaveSurfer.create({
                container: waveformCanvas,
                waveColor: 'rgba(59, 130, 246, 0.4)',
                progressColor: '#3b82f6',
                cursorColor: '#a855f7',
                height: 180,
                responsive: true,
                normalize: true,
                barWidth: 2,
                barGap: 1
            });
            
            wavesurfer.load(url);
            
            wavesurfer.on('ready', () => {
                currentDuration = wavesurfer.getDuration();
                endTime = currentDuration;
                updateSelectionUI();
                totalDurationSpan.textContent = formatTime(currentDuration);
                setupDragHandles();
                
                wavesurfer.on('click', (relativeX) => {
                    const time = relativeX * currentDuration;
                    if (Math.abs(time - startTime) < Math.abs(time - endTime)) {
                        startTime = Math.min(time, endTime - 0.1);
                    } else {
                        endTime = Math.max(time, startTime + 0.1);
                    }
                    updateSelectionUI();
                    stopPlayback();
                });
            });
        }

        function uploadFile(file) {
            if (!file || !file.type.includes('mp3')) {
                showToast('Please select a valid MP3 file', true);
                return;
            }
            
            showToast('Uploading file...');
            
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
                                audioElement.src = e.target.result;
                                initWaveform(e.target.result);
                                
                                fileNameDisplay.textContent = file.name;
                                fileSizeDisplay.textContent = (file.size / (1024 * 1024)).toFixed(2) + ' MB';
                                totalDurationSpan.textContent = formatTime(currentDuration);
                                updateSelectionUI();
                                
                                document.querySelector('.upload-area').style.display = 'none';
                                editorCard.style.display = 'block';
                                fileStatusBadge.innerHTML = '<i class="fas fa-circle" style="font-size: 10px; color: #10b981;"></i><span style="margin-left: 8px;">File loaded</span>';
                                showToast('File loaded successfully! Drag the blue handles to select region');
                            };
                            reader.readAsDataURL(file);
                        } else {
                            showToast(response.message || 'Upload failed', true);
                        }
                    } catch(e) {
                        showToast('Error processing response', true);
                    }
                } else {
                    showToast('Upload failed', true);
                }
            };
            
            xhr.onerror = () => showToast('Network error', true);
            xhr.send(formData);
        }

        function trimFile() {
            if (startTime >= endTime) {
                showToast('Start time must be less than end time', true);
                return;
            }
            
            showToast('Trimming audio...');
            
            const xhr = new XMLHttpRequest();
            xhr.open('POST', 'trim', true);
            xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
            
            xhr.onload = function() {
                if (xhr.status === 200) {
                    try {
                        const response = JSON.parse(xhr.responseText);
                        if (response.success) {
                            downloadSection.style.display = 'flex';
                            showToast('Trimmed successfully! Click download');
                        } else {
                            showToast(response.message || 'Trim failed', true);
                        }
                    } catch(e) {
                        showToast('Error processing response', true);
                    }
                } else {
                    showToast('Trim failed', true);
                }
            };
            
            xhr.onerror = () => showToast('Network error', true);
            xhr.send(`start=${startTime}&end=${endTime}`);
        }

        function resetSelection() {
            startTime = 0;
            endTime = currentDuration;
            updateSelectionUI();
            stopPlayback();
            if (wavesurfer) wavesurfer.seekTo(0);
            downloadSection.style.display = 'none';
            showToast('Selection reset to full file');
        }

        function clearAll() {
            if (wavesurfer) wavesurfer.destroy();
            stopPlayback();
            
            const xhr = new XMLHttpRequest();
            xhr.open('POST', 'clear', true);
            xhr.send();
            
            document.querySelector('.upload-area').style.display = 'block';
            editorCard.style.display = 'none';
            downloadSection.style.display = 'none';
            fileInput.value = '';
            fileStatusBadge.innerHTML = '<i class="fas fa-circle" style="font-size: 10px; color: #ef4444;"></i><span style="margin-left: 8px;">No file</span>';
            showToast('Session cleared');
        }

        function downloadFile() {
            window.location.href = 'download';
            showToast('Download started!');
        }

        // Event listeners
        uploadArea.addEventListener('click', () => fileInput.click());
        fileInput.addEventListener('change', (e) => {
            if (e.target.files && e.target.files[0]) uploadFile(e.target.files[0]);
        });
        
        uploadArea.addEventListener('dragover', (e) => {
            e.preventDefault();
            uploadArea.classList.add('drag-over');
        });
        
        uploadArea.addEventListener('dragleave', () => {
            uploadArea.classList.remove('drag-over');
        });
        
        uploadArea.addEventListener('drop', (e) => {
            e.preventDefault();
            uploadArea.classList.remove('drag-over');
            const file = e.dataTransfer.files[0];
            if (file && (file.type === 'audio/mpeg' || file.name.endsWith('.mp3'))) {
                uploadFile(file);
            } else {
                showToast('Please drop a valid MP3 file', true);
            }
        });
        
        startTimeInput.addEventListener('change', () => {
            let newTime = parseTime(startTimeInput.value);
            if (isNaN(newTime)) newTime = 0;
            startTime = Math.max(0, Math.min(newTime, endTime - 0.1));
            updateSelectionUI();
            stopPlayback();
        });
        
        endTimeInput.addEventListener('change', () => {
            let newTime = parseTime(endTimeInput.value);
            if (isNaN(newTime)) newTime = currentDuration;
            endTime = Math.min(currentDuration, Math.max(newTime, startTime + 0.1));
            updateSelectionUI();
            stopPlayback();
        });
        
        playBtn.addEventListener('click', playSelection);
        stopBtn.addEventListener('click', stopPlayback);
        trimBtn.addEventListener('click', trimFile);
        resetBtn.addEventListener('click', resetSelection);
        clearBtn.addEventListener('click', clearAll);
        downloadBtn.addEventListener('click', downloadFile);
        
        console.log('MP3 Trimmer Pro Ready!');
    </script>
</body>
</html>