<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>AAC Trimmer - Audio Trimmer Pro</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Inter', sans-serif; background: linear-gradient(135deg, #0f172a 0%, #1e1b4b 100%); min-height: 100vh; color: #fff; }
        .navbar { background: rgba(255, 255, 255, 0.05); backdrop-filter: blur(20px); border-bottom: 1px solid rgba(255, 255, 255, 0.1); position: sticky; top: 0; z-index: 1000; }
        .nav-container { max-width: 1400px; margin: 0 auto; padding: 1rem 2rem; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 1rem; }
        .logo { display: flex; align-items: center; gap: 12px; font-size: 1.5rem; font-weight: 800; background: linear-gradient(135deg, #a855f7, #ec4899); -webkit-background-clip: text; background-clip: text; color: transparent; }
        .back-link { color: rgba(255, 255, 255, 0.7); text-decoration: none; display: flex; align-items: center; gap: 8px; transition: color 0.3s; }
        .back-link:hover { color: #3b82f6; }
        .main-container { max-width: 1400px; margin: 0 auto; padding: 1.5rem; }
        .hero { text-align: center; margin-bottom: 2rem; }
        .hero h1 { font-size: 2.5rem; font-weight: 800; background: linear-gradient(135deg, #fff, #3b82f6); -webkit-background-clip: text; background-clip: text; color: transparent; margin-bottom: 0.75rem; }
        .hero p { color: rgba(255, 255, 255, 0.7); }
        .format-badge { display: inline-block; background: rgba(59, 130, 246, 0.2); padding: 0.25rem 1rem; border-radius: 2rem; font-size: 0.85rem; color: #3b82f6; margin-top: 0.5rem; }
        .player-card { background: rgba(255, 255, 255, 0.05); backdrop-filter: blur(20px); border-radius: 1.5rem; border: 1px solid rgba(255, 255, 255, 0.1); overflow: hidden; margin-bottom: 1.5rem; }
        .player-header { padding: 1.25rem 1.5rem; background: rgba(0, 0, 0, 0.3); border-bottom: 1px solid rgba(255, 255, 255, 0.1); }
        .file-info { display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 1rem; }
        .file-name-display { display: flex; align-items: center; gap: 12px; flex: 1; min-width: 0; }
        .file-name-display i { font-size: 1.8rem; color: #3b82f6; flex-shrink: 0; }
        .file-details h3 { font-size: 1rem; font-weight: 600; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
        .file-details p { font-size: 0.75rem; color: rgba(255, 255, 255, 0.6); }
        .duration-badge { background: rgba(59, 130, 246, 0.2); padding: 0.4rem 0.8rem; border-radius: 2rem; border: 1px solid rgba(59, 130, 246, 0.3); font-size: 0.85rem; white-space: nowrap; }
        .audio-player { padding: 1.5rem; background: rgba(0, 0, 0, 0.2); }
        audio { width: 100%; margin-bottom: 1.5rem; border-radius: 1rem; }
        .waveform-container { position: relative; margin: 1.5rem 0; background: rgba(0, 0, 0, 0.3); border-radius: 1rem; padding: 1rem; cursor: crosshair; user-select: none; touch-action: none; }
        #waveform { width: 100%; height: 120px; cursor: crosshair; }
        .selection-overlay { position: absolute; height: 120px; background: rgba(59, 130, 246, 0.35); border: 2px solid #3b82f6; top: 1rem; pointer-events: none; border-radius: 4px; z-index: 10; }
        .selection-handle { position: absolute; width: 5px; height: 120px; background: #ec4899; cursor: ew-resize; top: 1rem; z-index: 20; border-radius: 3px; }
        .selection-handle::before { content: '◀'; position: absolute; left: -10px; top: -20px; color: #ec4899; font-size: 14px; font-weight: bold; }
        .selection-handle.right::before { content: '▶'; left: auto; right: -10px; }
        .playback-cursor { position: absolute; width: 3px; height: 120px; background: linear-gradient(180deg, #ff4444, #ffffff, #ff4444); top: 1rem; z-index: 25; pointer-events: none; border-radius: 2px; box-shadow: 0 0 12px rgba(255, 68, 68, 0.6); transition: left 0.03s linear; }
        .playback-cursor::before { content: '🔴'; position: absolute; left: -8px; top: -28px; font-size: 14px; color: #ff4444; }
        .time-tooltip { position: fixed; background: rgba(0, 0, 0, 0.9); backdrop-filter: blur(8px); color: #fff; padding: 0.5rem 1rem; border-radius: 2rem; font-size: 0.9rem; font-weight: 600; font-family: monospace; border: 1px solid rgba(59, 130, 246, 0.5); box-shadow: 0 4px 15px rgba(0, 0, 0, 0.3); pointer-events: none; z-index: 100; white-space: nowrap; }
        .action-buttons { display: flex; gap: 1rem; margin-top: 1.5rem; }
        .btn { flex: 1; padding: 0.875rem; border: none; border-radius: 1rem; font-size: 0.95rem; font-weight: 600; cursor: pointer; transition: all 0.3s; display: flex; align-items: center; justify-content: center; gap: 0.75rem; }
        .btn-primary { background: linear-gradient(135deg, #3b82f6, #2563eb); color: white; }
        .btn-primary:hover { transform: translateY(-2px); box-shadow: 0 10px 25px rgba(59, 130, 246, 0.4); }
        .btn-success { background: linear-gradient(135deg, #10b981, #059669); color: white; }
        .btn-danger { background: linear-gradient(135deg, #ef4444, #dc2626); color: white; }
        .btn-secondary { background: rgba(255, 255, 255, 0.1); color: white; border: 1px solid rgba(255, 255, 255, 0.2); }
        .upload-area { border: 2px dashed rgba(59, 130, 246, 0.5); border-radius: 1.5rem; padding: 2.5rem; text-align: center; cursor: pointer; transition: all 0.3s; background: rgba(255, 255, 255, 0.03); }
        .upload-area:hover { border-color: #3b82f6; background: rgba(59, 130, 246, 0.05); }
        .progress-overlay { position: fixed; top: 0; left: 0; right: 0; bottom: 0; background: rgba(0, 0, 0, 0.8); display: none; justify-content: center; align-items: center; z-index: 9999; }
        .progress-overlay.show { display: flex; }
        .progress-card { background: #1e1b4b; padding: 2rem; border-radius: 1.5rem; text-align: center; min-width: 280px; }
        .spinner { width: 50px; height: 50px; border: 3px solid rgba(59, 130, 246, 0.3); border-top-color: #3b82f6; border-radius: 50%; animation: spin 1s linear infinite; margin: 0 auto 1rem; }
        @keyframes spin { to { transform: rotate(360deg); } }
        .toast { position: fixed; bottom: 2rem; right: 2rem; background: rgba(0, 0, 0, 0.9); backdrop-filter: blur(10px); padding: 0.875rem 1.5rem; border-radius: 1rem; border-left: 4px solid #3b82f6; display: none; z-index: 10000; animation: slideIn 0.3s ease; }
        .toast.show { display: block; }
        @keyframes slideIn { from { transform: translateX(100%); opacity: 0; } to { transform: translateX(0); opacity: 1; } }
        @media (max-width: 768px) {
            .main-container { padding: 1rem; }
            .hero h1 { font-size: 1.6rem; }
            .action-buttons { flex-direction: column; gap: 0.75rem; }
            .upload-area { padding: 2rem; }
            #waveform, .selection-overlay, .selection-handle, .playback-cursor { height: 100px; }
            .selection-overlay, .selection-handle, .playback-cursor { top: 0.75rem; }
            .time-tooltip { padding: 0.35rem 0.8rem; font-size: 0.75rem; }
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <div class="nav-container">
            <div class="logo">
                <i class="fas fa-file-audio"></i>
                <span>AAC Trimmer Pro</span>
            </div>
            <a href="audiotrimmer" class="back-link">
                <i class="fas fa-arrow-left"></i> Back to Formats
            </a>
        </div>
    </nav>

    <div class="main-container">
        <div class="hero">
            <h1><i class="fas fa-headphones"></i> AAC Audio Trimmer</h1>
            <p>Trim your AAC/M4A files with precision | Tap and drag on waveform to select region</p>
            <div class="format-badge">🎧 AAC Format | .aac .m4a | Up to 50MB</div>
        </div>

        <!-- Upload Section -->
        <div class="player-card" id="uploadCard">
            <div class="player-header">
                <h3><i class="fas fa-cloud-upload-alt"></i> Upload Your AAC/M4A File</h3>
            </div>
            <div class="audio-player">
                <div class="upload-area" id="uploadArea">
                    <i class="fas fa-headphones" style="font-size: 3rem; margin-bottom: 1rem; color: #3b82f6;"></i>
                    <p style="margin-bottom: 0.5rem;">Click or drag & drop your AAC/M4A file</p>
                    <small style="color: rgba(255,255,255,0.5);">Maximum 50MB · AAC / M4A format only</small>
                    <input type="file" id="fileInput" accept=".aac,.m4a,audio/aac,audio/mp4" style="display: none;">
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
                    <source src="" type="audio/mp4">
                    <source src="" type="audio/aac">
                    Your browser does not support the audio element.
                </audio>
                <div class="waveform-container" id="waveformContainer">
                    <div id="waveform"></div>
                    <div id="selectionOverlay" class="selection-overlay" style="display: none;"></div>
                    <div id="leftHandle" class="selection-handle" style="display: none;"></div>
                    <div id="rightHandle" class="selection-handle right" style="display: none;"></div>
                    <div id="playbackCursor" class="playback-cursor" style="display: none;"></div>
                </div>
                <div class="action-buttons">
                    <button class="btn btn-primary" id="trimActionBtn"><i class="fas fa-cut"></i> Trim Selected Region</button>
                    <button class="btn btn-secondary" id="resetSelectionBtn"><i class="fas fa-undo-alt"></i> Reset</button>
                    <button class="btn btn-danger" id="clearAllBtn"><i class="fas fa-trash"></i> Clear All</button>
                </div>
                <div class="action-buttons" id="downloadSection" style="display: none;">
                    <button class="btn btn-success" id="downloadBtn"><i class="fas fa-download"></i> Download Trimmed AAC</button>
                </div>
            </div>
        </div>
    </div>

    <div class="progress-overlay" id="progressOverlay">
        <div class="progress-card"><div class="spinner"></div><p id="progressText">Processing...</p></div>
    </div>
    <div class="toast" id="toast"><i class="fas fa-check-circle"></i><span id="toastMessage"></span></div>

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
        let animationFrameId = null;
        let timeTooltip = null;
        let lastTooltipTime = 0;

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

        function createTimeTooltip() {
            if (!timeTooltip) {
                timeTooltip = document.createElement('div');
                timeTooltip.className = 'time-tooltip';
                timeTooltip.style.display = 'none';
                timeTooltip.style.position = 'fixed';
                timeTooltip.style.zIndex = '10000';
                document.body.appendChild(timeTooltip);
            }
            return timeTooltip;
        }

        function showTimeTooltip(timeInSeconds, x, y) {
            const tooltip = createTimeTooltip();
            const mins = Math.floor(timeInSeconds / 60);
            const secs = Math.floor(timeInSeconds % 60);
            const formattedTime = `${mins}:${secs.toString().padStart(2, '0')}`;
            tooltip.innerHTML = `<i class="fas fa-play"></i> ${formattedTime}`;
            tooltip.style.display = 'block';
            let leftPos = x + 15;
            let topPos = y - 45;
            if (leftPos + 100 > window.innerWidth) leftPos = x - 100;
            if (topPos < 10) topPos = y + 20;
            tooltip.style.left = leftPos + 'px';
            tooltip.style.top = topPos + 'px';
            clearTimeout(window.tooltipTimeout);
            window.tooltipTimeout = setTimeout(() => {
                if (tooltip) tooltip.style.display = 'none';
            }, 1500);
        }

        function hideTimeTooltip() {
            if (timeTooltip) timeTooltip.style.display = 'none';
        }

        function showToast(msg, isErr) {
            toastMessage.textContent = msg;
            toast.style.borderLeftColor = isErr ? '#ef4444' : '#3b82f6';
            toast.querySelector('i').style.color = isErr ? '#ef4444' : '#3b82f6';
            toast.classList.add('show');
            setTimeout(() => toast.classList.remove('show'), 3000);
        }

        function showProgress(show, text) {
            progressText.textContent = text || 'Processing...';
            if (show) progressOverlay.classList.add('show');
            else progressOverlay.classList.remove('show');
        }

        function formatSimpleTime(s) {
            if (isNaN(s) || s < 0) s = 0;
            const mins = Math.floor(s / 60);
            const secs = Math.floor(s % 60);
            return `${mins}:${secs.toString().padStart(2, '0')}`;
        }

        function updatePlaybackCursor() {
            if (!currentDuration) return;
            const rect = waveformDiv.getBoundingClientRect();
            if (rect.width <= 0) return;
            const ct = audioPlayer.currentTime;
            let px = (ct / currentDuration) * rect.width;
            px = Math.max(0, Math.min(px, rect.width));
            playbackCursor.style.display = 'block';
            playbackCursor.style.left = px + 'px';
            showTimeTooltip(ct, rect.left + px, rect.top);
            lastTooltipTime = ct;
        }

        function startCursorAnimation() {
            if (animationFrameId) cancelAnimationFrame(animationFrameId);
            function animate() {
                updatePlaybackCursor();
                animationFrameId = requestAnimationFrame(animate);
            }
            animate();
        }

        function updateWaveformOverlay() {
            // Ensure values are numbers
            startTime = Number(startTime);
            endTime = Number(endTime);
            if (isNaN(startTime)) startTime = 0;
            if (isNaN(endTime)) endTime = currentDuration;
            
            if (!currentDuration) return;
            const rect = waveformDiv.getBoundingClientRect();
            if (rect.width <= 0) return;
            const lp = (startTime / currentDuration) * rect.width;
            const rp = (endTime / currentDuration) * rect.width;
            if (!isNaN(lp) && !isNaN(rp) && rp > lp) {
                selectionOverlay.style.display = 'block';
                selectionOverlay.style.left = lp + 'px';
                selectionOverlay.style.width = (rp - lp) + 'px';
                leftHandle.style.display = 'block';
                leftHandle.style.left = lp + 'px';
                rightHandle.style.display = 'block';
                rightHandle.style.left = rp + 'px';
            }
            if (audioPlayer && Math.abs(audioPlayer.currentTime - startTime) > 0.01) {
                audioPlayer.currentTime = startTime;
            }
            if (totalDurationSpan && endTime > 0) {
                totalDurationSpan.textContent = formatSimpleTime(endTime);
            }
            updatePlaybackCursor();
        }

        function clientXToTime(clientX) {
            const rect = waveformDiv.getBoundingClientRect();
            let x = clientX - rect.left;
            x = Math.max(0, Math.min(x, rect.width));
            return (x / rect.width) * currentDuration;
        }

        function initWaveform(url) {
            if (wavesurfer) wavesurfer.destroy();
            wavesurfer = WaveSurfer.create({
                container: '#waveform',
                waveColor: 'rgba(59, 130, 246, 0.5)',
                progressColor: '#3b82f6',
                cursorColor: '#ec4899',
                cursorWidth: 2,
                height: 120,
                responsive: true,
                normalize: true,
                barWidth: 2,
                barGap: 1,
                barRadius: 3,
                interact: true
            });
            wavesurfer.load(url);
            
            wavesurfer.on('ready', () => {
                currentDuration = wavesurfer.getDuration();
                startTime = 0;
                endTime = currentDuration;
                totalDurationSpan.textContent = formatSimpleTime(currentDuration);
                updateWaveformOverlay();
                startCursorAnimation();
                console.log('Waveform ready - Duration:', currentDuration);
            });
            
            wavesurfer.on('click', () => {
                const clickedTime = wavesurfer.getCurrentTime();
                console.log('Waveform clicked at:', clickedTime);
                startTime = Math.min(clickedTime, endTime - 0.1);
                if (startTime < 0) startTime = 0;
                if (startTime >= endTime) {
                    startTime = Math.max(0, endTime - 0.1);
                }
                updateWaveformOverlay();
                audioPlayer.currentTime = startTime;
            });
            
            window.addEventListener('resize', () => setTimeout(() => updateWaveformOverlay(), 100));
        }

        function uploadFile(file) {
            // Check file extension/type for AAC/M4A
            const fileName = file.name.toLowerCase();
            const isValid = file.type === 'audio/aac' || 
                           file.type === 'audio/mp4' || 
                           fileName.endsWith('.aac') || 
                           fileName.endsWith('.m4a');
            
            if (!isValid) {
                showToast('Please select a valid AAC/M4A file', true);
                return;
            }
            
            showProgress(true, 'Uploading...');
            const fd = new FormData();
            fd.append('audioFile', file);
            const xhr = new XMLHttpRequest();
            xhr.open('POST', 'upload', true);
            xhr.onload = function() {
                if (xhr.status === 200) {
                    try {
                        const res = JSON.parse(xhr.responseText);
                        if (res.success) {
                            currentDuration = res.duration;
                            startTime = 0;
                            endTime = currentDuration;
                            const reader = new FileReader();
                            reader.onload = function(e) {
                                audioUrl = e.target.result;
                                
                                // Clear existing sources and set up proper audio source
                                audioPlayer.innerHTML = '';
                                const source = document.createElement('source');
                                
                                // Set correct MIME type based on file extension
                                if (fileName.endsWith('.aac')) {
                                    source.type = 'audio/aac';
                                } else if (fileName.endsWith('.m4a')) {
                                    source.type = 'audio/mp4';
                                } else {
                                    source.type = 'audio/mp4';
                                }
                                
                                source.src = audioUrl;
                                audioPlayer.appendChild(source);
                                audioPlayer.load();
                                
                                // Add error handling for audio playback
                                audioPlayer.onerror = function(e) {
                                    console.log('Audio player error:', e);
                                    if (audioPlayer.error) {
                                        console.log('Error code:', audioPlayer.error.code);
                                        if (audioPlayer.error.code === 4) {
                                            showToast('Browser cannot play this format. Try a different browser (Chrome/Firefox recommended).', true);
                                        }
                                    }
                                };
                                
                                audioPlayer.oncanplay = function() {
                                    console.log('Audio can play now');
                                    audioPlayer.volume = 0.8;
                                };
                                
                                initWaveform(audioUrl);
                                audioFileName.textContent = file.name;
                                audioFileSize.textContent = (file.size / 1048576).toFixed(2) + ' MB';
                                totalDurationSpan.textContent = formatSimpleTime(currentDuration);
                                uploadCard.style.display = 'none';
                                editorCard.style.display = 'block';
                                showProgress(false);
                                showToast('File loaded! Click on waveform to select region', false);
                                setTimeout(() => updateWaveformOverlay(), 200);
                            };
                            reader.readAsDataURL(file);
                        } else {
                            showProgress(false);
                            showToast(res.message || 'Upload failed', true);
                        }
                    } catch(e) {
                        showProgress(false);
                        showToast('Error processing response', true);
                    }
                } else {
                    showProgress(false);
                    showToast('Upload failed', true);
                }
            };
            xhr.onerror = () => {
                showProgress(false);
                showToast('Network error', true);
            };
            xhr.send(fd);
        }

        function trimFile() {
            console.log('=== TRIM BUTTON CLICKED ===');
            
            const startVal = Number(startTime);
            const endVal = Number(endTime);
            
            console.log('Start time (raw):', startTime, '-> parsed:', startVal);
            console.log('End time (raw):', endTime, '-> parsed:', endVal);
            console.log('Current duration:', currentDuration);
            
            if (isNaN(startVal) || isNaN(endVal)) {
                showToast('Invalid time values', true);
                return;
            }
            
            if (startVal >= endVal) {
                showToast('Start time must be less than end time', true);
                return;
            }
            
            if (startVal < 0 || endVal > currentDuration) {
                showToast('Invalid time selection', true);
                return;
            }
            
            const params = 'start=' + startVal + '&end=' + endVal;
            console.log('Sending to server:', params);
            
            showProgress(true, 'Trimming...');
            
            const xhr = new XMLHttpRequest();
            xhr.open('POST', 'trim', true);
            xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
            
            xhr.onload = function() {
                console.log('Response status:', xhr.status);
                console.log('Response text:', xhr.responseText);
                
                if (xhr.status === 200) {
                    try {
                        const res = JSON.parse(xhr.responseText);
                        if (res.success) {
                            showProgress(false);
                            downloadSection.style.display = 'flex';
                            showToast('Trimmed successfully!', false);
                        } else {
                            showProgress(false);
                            showToast(res.message || 'Trim failed', true);
                        }
                    } catch(e) {
                        showProgress(false);
                        showToast('Error processing response', true);
                    }
                } else {
                    showProgress(false);
                    showToast('Trim failed', true);
                }
            };
            
            xhr.onerror = () => {
                showProgress(false);
                showToast('Network error', true);
            };
            
            xhr.send(params);
        }

        function downloadFile() {
            window.location.href = 'download';
            showToast('Download started!', false);
        }

        function resetSelection() {
            startTime = 0;
            endTime = currentDuration;
            updateWaveformOverlay();
            if (wavesurfer) wavesurfer.seekTo(0);
            downloadSection.style.display = 'none';
            showToast('Selection reset', false);
        }

        function clearAll() {
            if (wavesurfer) wavesurfer.destroy();
            if (audioUrl) URL.revokeObjectURL(audioUrl);
            if (animationFrameId) cancelAnimationFrame(animationFrameId);
            const xhr = new XMLHttpRequest();
            xhr.open('POST', 'clear', true);
            xhr.send();
            uploadCard.style.display = 'block';
            editorCard.style.display = 'none';
            downloadSection.style.display = 'none';
            fileInput.value = '';
            showToast('Session cleared', false);
        }

        function updateTimeFromPosition(cx, isLeft) {
            const time = clientXToTime(cx);
            if (isLeft) startTime = Math.max(0, Math.min(time, endTime - 0.1));
            else endTime = Math.min(currentDuration, Math.max(time, startTime + 0.1));
            updateWaveformOverlay();
        }

        // Event Listeners
        trimActionBtn.addEventListener('click', trimFile);
        resetSelectionBtn.addEventListener('click', resetSelection);
        clearAllBtn.addEventListener('click', clearAll);
        downloadBtn.addEventListener('click', downloadFile);
        
        uploadArea.addEventListener('click', () => fileInput.click());
        fileInput.addEventListener('change', (e) => {
            if (e.target.files && e.target.files[0]) uploadFile(e.target.files[0]);
        });
        
        uploadArea.addEventListener('dragover', (e) => {
            e.preventDefault();
            uploadArea.style.borderColor = '#3b82f6';
        });
        uploadArea.addEventListener('dragleave', (e) => {
            e.preventDefault();
            uploadArea.style.borderColor = 'rgba(59, 130, 246, 0.5)';
        });
        uploadArea.addEventListener('drop', (e) => {
            e.preventDefault();
            const f = e.dataTransfer.files[0];
            if (f && (f.type === 'audio/aac' || f.type === 'audio/mp4' || f.name.toLowerCase().endsWith('.aac') || f.name.toLowerCase().endsWith('.m4a'))) {
                uploadFile(f);
            } else {
                showToast('Please drop a valid AAC/M4A file', true);
            }
        });
        
        leftHandle.addEventListener('mousedown', (e) => {
            e.preventDefault();
            isDraggingLeft = true;
            document.body.style.cursor = 'ew-resize';
        });
        rightHandle.addEventListener('mousedown', (e) => {
            e.preventDefault();
            isDraggingRight = true;
            document.body.style.cursor = 'ew-resize';
        });
        
        leftHandle.addEventListener('touchstart', (e) => {
            e.preventDefault();
            isDraggingLeft = true;
        }, { passive: false });
        rightHandle.addEventListener('touchstart', (e) => {
            e.preventDefault();
            isDraggingRight = true;
        }, { passive: false });
        
        document.addEventListener('mousemove', (e) => {
            if (isDraggingLeft) updateTimeFromPosition(e.clientX, true);
            else if (isDraggingRight) updateTimeFromPosition(e.clientX, false);
        });
        document.addEventListener('touchmove', (e) => {
            if (e.touches[0]) {
                if (isDraggingLeft) updateTimeFromPosition(e.touches[0].clientX, true);
                else if (isDraggingRight) updateTimeFromPosition(e.touches[0].clientX, false);
            }
        });
        document.addEventListener('mouseup', () => {
            isDraggingLeft = false;
            isDraggingRight = false;
            document.body.style.cursor = '';
        });
        document.addEventListener('touchend', () => {
            isDraggingLeft = false;
            isDraggingRight = false;
        });
        
        createTimeTooltip();
        console.log('AAC Trimmer ready - Click on waveform to set start time');
    </script>
</body>
</html> 