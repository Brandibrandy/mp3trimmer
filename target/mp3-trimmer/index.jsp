<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MP3 Trimmer - Professional Audio Cutter</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
            position: relative;
            overflow-x: hidden;
        }

        /* Animated background bubbles */
        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: 
                radial-gradient(circle at 20% 80%, rgba(255,255,255,0.1) 0%, transparent 50%),
                radial-gradient(circle at 80% 20%, rgba(255,255,255,0.1) 0%, transparent 50%);
            pointer-events: none;
        }

        .container {
            background: rgba(255, 255, 255, 0.98);
            border-radius: 30px;
            box-shadow: 0 25px 50px rgba(0,0,0,0.3);
            padding: 40px;
            max-width: 700px;
            width: 100%;
            animation: fadeInUp 0.6s ease-out;
            backdrop-filter: blur(10px);
            transition: transform 0.3s ease;
        }

        .container:hover {
            transform: translateY(-5px);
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

        h1 {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
            text-align: center;
            margin-bottom: 10px;
            font-size: 2.5em;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
        }

        .subtitle {
            text-align: center;
            color: #888;
            margin-bottom: 30px;
            font-size: 1em;
        }

        .upload-area {
            border: 3px dashed #667eea;
            border-radius: 20px;
            padding: 50px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-bottom: 20px;
            background: linear-gradient(135deg, #f8f9ff 0%, #ffffff 100%);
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
            background: radial-gradient(circle, rgba(102,126,234,0.1) 0%, transparent 100%);
            transition: width 0.6s, height 0.6s;
            transform: translate(-50%, -50%);
            border-radius: 50%;
        }

        .upload-area:hover::before {
            width: 300px;
            height: 300px;
        }

        .upload-area:hover {
            border-color: #764ba2;
            background: linear-gradient(135deg, #f0f2ff 0%, #ffffff 100%);
            transform: scale(1.02);
        }

        .upload-area.drag-over {
            border-color: #764ba2;
            background: linear-gradient(135deg, #e8ebff 0%, #f5f5ff 100%);
            transform: scale(1.02);
        }

        .upload-icon {
            font-size: 64px;
            margin-bottom: 15px;
            animation: bounce 2s infinite;
        }

        @keyframes bounce {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-10px); }
        }

        .upload-text {
            color: #667eea;
            font-size: 1.2em;
            font-weight: 500;
        }

        .upload-hint {
            color: #999;
            font-size: 0.85em;
            margin-top: 10px;
        }

        .file-info {
            background: linear-gradient(135deg, #f8f9fa 0%, #ffffff 100%);
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 20px;
            display: none;
            border-left: 4px solid #667eea;
            animation: slideInRight 0.4s ease;
        }

        @keyframes slideInRight {
            from {
                opacity: 0;
                transform: translateX(-20px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        .file-info.show {
            display: block;
        }

        .file-name {
            font-weight: bold;
            color: #333;
            font-size: 1.1em;
            word-break: break-all;
        }

        .file-duration {
            color: #667eea;
            font-size: 0.9em;
            margin-top: 8px;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .trim-controls {
            display: none;
            animation: slideInRight 0.4s ease;
        }

        .trim-controls.show {
            display: block;
        }

        .time-input-group {
            display: flex;
            gap: 20px;
            margin-bottom: 25px;
        }

        .time-input {
            flex: 1;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #555;
            font-weight: 600;
            font-size: 0.9em;
        }

        input[type="text"] {
            width: 100%;
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            font-size: 1.1em;
            transition: all 0.3s;
            font-family: monospace;
            font-weight: bold;
        }

        input[type="text"]:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102,126,234,0.1);
        }

        .time-hint {
            font-size: 0.75em;
            color: #aaa;
            margin-top: 5px;
        }

        button {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            padding: 14px 30px;
            border-radius: 50px;
            font-size: 1.1em;
            cursor: pointer;
            transition: all 0.3s;
            width: 100%;
            font-weight: bold;
            position: relative;
            overflow: hidden;
        }

        button::before {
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

        button:hover::before {
            width: 300px;
            height: 300px;
        }

        button:hover:not(:disabled) {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(102,126,234,0.4);
        }

        button:disabled {
            opacity: 0.6;
            cursor: not-allowed;
        }

        .progress-container {
            display: none;
            margin-top: 25px;
        }

        .progress-container.show {
            display: block;
            animation: fadeIn 0.3s ease;
        }

        .progress-bar {
            width: 100%;
            height: 40px;
            background: #f0f0f0;
            border-radius: 50px;
            overflow: hidden;
            position: relative;
            box-shadow: inset 0 1px 3px rgba(0,0,0,0.1);
        }

        .progress-fill {
            height: 100%;
            background: linear-gradient(90deg, #667eea 0%, #764ba2 100%);
            width: 0%;
            transition: width 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 0.9em;
            font-weight: bold;
            animation: shimmer 1s infinite;
        }

        @keyframes shimmer {
            0% { background-position: -100% 0; }
            100% { background-position: 100% 0; }
        }

        .result-area {
            display: none;
            margin-top: 25px;
            text-align: center;
            animation: fadeInUp 0.4s ease;
        }

        .result-area.show {
            display: block;
        }

        .download-btn {
            background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
            margin-bottom: 12px;
        }

        .clear-btn {
            background: linear-gradient(135deg, #dc3545 0%, #c82333 100%);
        }

        .error-message {
            background: linear-gradient(135deg, #f8d7da 0%, #f5c6cb 100%);
            color: #721c24;
            padding: 12px;
            border-radius: 10px;
            margin-top: 15px;
            display: none;
            border-left: 4px solid #dc3545;
            animation: shake 0.5s ease;
        }

        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            25% { transform: translateX(-5px); }
            75% { transform: translateX(5px); }
        }

        .error-message.show {
            display: block;
        }

        .success-message {
            background: linear-gradient(135deg, #d4edda 0%, #c3e6cb 100%);
            color: #155724;
            padding: 12px;
            border-radius: 10px;
            margin-top: 15px;
            display: none;
            border-left: 4px solid #28a745;
            animation: slideInRight 0.4s ease;
        }

        .success-message.show {
            display: block;
        }

        .button-group {
            display: flex;
            gap: 12px;
            margin-top: 15px;
        }

        .waveform-placeholder {
            background: linear-gradient(135deg, #e0e0e0 0%, #f0f0f0 100%);
            height: 60px;
            border-radius: 30px;
            margin: 20px 0;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 5px;
            overflow: hidden;
        }

        .wave-bar {
            width: 4px;
            height: 30px;
            background: #667eea;
            border-radius: 2px;
            animation: wave 1s infinite ease-in-out;
        }

        @keyframes wave {
            0%, 100% { height: 30px; }
            50% { height: 60px; }
        }

        .feature-badges {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 25px;
            padding-top: 20px;
            border-top: 1px solid #e0e0e0;
        }

        .badge {
            display: flex;
            align-items: center;
            gap: 5px;
            color: #666;
            font-size: 0.8em;
        }

        @media (max-width: 600px) {
            .container {
                padding: 25px;
            }
            
            .time-input-group {
                flex-direction: column;
                gap: 15px;
            }
            
            h1 {
                font-size: 1.8em;
            }
            
            .upload-area {
                padding: 30px;
            }
            
            .feature-badges {
                flex-wrap: wrap;
                gap: 10px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>
            <span>🎵</span>
            MP3 Trimmer
            <span>✂️</span>
        </h1>
        <div class="subtitle">Professional audio cutter - Trim your MP3 files instantly</div>

        <!-- Waveform Animation -->
        <div class="waveform-placeholder" id="waveform">
            <div class="wave-bar" style="animation-delay: 0s"></div>
            <div class="wave-bar" style="animation-delay: 0.1s"></div>
            <div class="wave-bar" style="animation-delay: 0.2s"></div>
            <div class="wave-bar" style="animation-delay: 0.3s"></div>
            <div class="wave-bar" style="animation-delay: 0.4s"></div>
            <div class="wave-bar" style="animation-delay: 0.5s"></div>
            <div class="wave-bar" style="animation-delay: 0.6s"></div>
            <div class="wave-bar" style="animation-delay: 0.7s"></div>
            <div class="wave-bar" style="animation-delay: 0.8s"></div>
            <div class="wave-bar" style="animation-delay: 0.9s"></div>
        </div>

        <!-- Upload Area -->
        <div class="upload-area" id="uploadArea">
            <div class="upload-icon">🎤</div>
            <div class="upload-text">Click or drag & drop MP3 file here</div>
            <div class="upload-hint">Supports MP3 up to 50MB</div>
            <input type="file" id="fileInput" accept=".mp3,audio/mpeg" style="display: none;">
        </div>

        <!-- File Info -->
        <div class="file-info" id="fileInfo">
            <div class="file-name" id="fileName"></div>
            <div class="file-duration" id="fileDuration"></div>
        </div>

        <!-- Trim Controls -->
        <div class="trim-controls" id="trimControls">
            <div class="time-input-group">
                <div class="time-input">
                    <label>⏱️ Start Time</label>
                    <input type="text" id="startTime" placeholder="MM:SS" value="00:00">
                    <div class="time-hint">Example: 01:30 (1 minute 30 seconds)</div>
                </div>
                <div class="time-input">
                    <label>⏲️ End Time</label>
                    <input type="text" id="endTime" placeholder="MM:SS">
                    <div class="time-hint">Leave empty for end of file</div>
                </div>
            </div>
            <button id="trimBtn">✂️ Trim MP3 File</button>
        </div>

        <!-- Progress Bar -->
        <div class="progress-container" id="progressContainer">
            <div class="progress-bar">
                <div class="progress-fill" id="progressFill">0%</div>
            </div>
        </div>

        <!-- Result Area -->
        <div class="result-area" id="resultArea">
            <button class="download-btn" id="downloadBtn">⬇️ Download Trimmed MP3</button>
            <div class="button-group">
                <button class="clear-btn" id="clearBtn">🗑️ Clear & Start Over</button>
            </div>
        </div>

        <!-- Messages -->
        <div class="error-message" id="errorMessage"></div>
        <div class="success-message" id="successMessage"></div>

        <!-- Feature Badges -->
        <div class="feature-badges">
            <div class="badge">⚡ Fast Processing</div>
            <div class="badge">🔒 Private & Secure</div>
            <div class="badge">💯 Lossless Quality</div>
            <div class="badge">🎧 High Fidelity</div>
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
        const trimControls = document.getElementById('trimControls');
        const startTimeInput = document.getElementById('startTime');
        const endTimeInput = document.getElementById('endTime');
        const trimBtn = document.getElementById('trimBtn');
        const progressContainer = document.getElementById('progressContainer');
        const progressFill = document.getElementById('progressFill');
        const resultArea = document.getElementById('resultArea');
        const downloadBtn = document.getElementById('downloadBtn');
        const clearBtn = document.getElementById('clearBtn');
        const errorMessage = document.getElementById('errorMessage');
        const successMessage = document.getElementById('successMessage');
        const waveform = document.getElementById('waveform');

        // Upload area click
        uploadArea.addEventListener('click', (e) => {
            e.preventDefault();
            fileInput.click();
        });

        // Drag and drop - FIXED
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
                    showError('Please upload a valid MP3 file');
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

            showError('', false);
            showSuccess('', false);
            resultArea.classList.remove('show');
            
            const xhr = new XMLHttpRequest();
            xhr.open('POST', 'upload', true);
            
            xhr.upload.addEventListener('progress', (e) => {
                if (e.lengthComputable) {
                    const percent = Math.round((e.loaded / e.total) * 100);
                    showProgress(`Uploading: ${percent}%`, percent);
                }
            });
            
            xhr.onload = function() {
                if (xhr.status === 200) {
                    try {
                        const response = JSON.parse(xhr.responseText);
                        if (response.success) {
                            currentFileId = response.fileId;
                            currentDuration = response.duration;
                            fileName.innerHTML = `📄 ${file.name}`;
                            fileDuration.innerHTML = `⏱️ Duration: ${formatTime(response.duration)}`;
                            fileInfo.classList.add('show');
                            trimControls.classList.add('show');
                            progressContainer.classList.remove('show');
                            
                            if (!endTimeInput.value) {
                                endTimeInput.value = formatTime(response.duration);
                            }
                            
                            showSuccess('✅ File uploaded successfully!');
                        } else {
                            showError(response.message || 'Upload failed');
                        }
                    } catch (e) {
                        showError('Error processing response');
                    }
                } else {
                    showError('Upload failed. Please try again.');
                }
            };
            
            xhr.onerror = () => {
                showError('Network error. Please check your connection.');
            };
            
            xhr.send(formData);
        }

        // Trim file
        trimBtn.addEventListener('click', () => {
            const startTime = startTimeInput.value.trim();
            let endTime = endTimeInput.value.trim();
            
            if (!startTime) {
                showError('Please enter start time');
                return;
            }
            
            const startSeconds = timeToSeconds(startTime);
            if (startSeconds === null) {
                showError('Invalid start time format. Use MM:SS');
                return;
            }
            
            let endSeconds = null;
            if (endTime) {
                endSeconds = timeToSeconds(endTime);
                if (endSeconds === null) {
                    showError('Invalid end time format. Use MM:SS');
                    return;
                }
                if (endSeconds <= startSeconds) {
                    showError('End time must be greater than start time');
                    return;
                }
                if (endSeconds > currentDuration) {
                    showError(`End time cannot exceed ${formatTime(currentDuration)}`);
                    return;
                }
            } else {
                endSeconds = currentDuration;
            }
            
            if (startSeconds >= currentDuration) {
                showError(`Start time cannot exceed ${formatTime(currentDuration)}`);
                return;
            }
            
            showError('', false);
            showSuccess('', false);
            showProgress('Trimming in progress...', 0);
            resultArea.classList.remove('show');
            
            const xhr = new XMLHttpRequest();
            xhr.open('POST', 'trim', true);
            xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
            
            xhr.onprogress = () => {
                showProgress('Processing audio...', 50);
            };
            
            xhr.onload = function() {
                if (xhr.status === 200) {
                    try {
                        const response = JSON.parse(xhr.responseText);
                        if (response.success) {
                            progressFill.style.width = '100%';
                            progressFill.textContent = 'Complete!';
                            setTimeout(() => {
                                progressContainer.classList.remove('show');
                                resultArea.classList.add('show');
                                showSuccess('🎉 MP3 trimmed successfully!');
                            }, 500);
                        } else {
                            progressContainer.classList.remove('show');
                            showError(response.message || 'Trim failed');
                        }
                    } catch (e) {
                        progressContainer.classList.remove('show');
                        showError('Error processing response');
                    }
                } else {
                    progressContainer.classList.remove('show');
                    showError('Trim failed. Please try again.');
                }
            };
            
            xhr.onerror = () => {
                progressContainer.classList.remove('show');
                showError('Network error during trimming');
            };
            
            xhr.send(`start=${startSeconds}&end=${endSeconds}`);
        });

        // Download file
        downloadBtn.addEventListener('click', () => {
            window.location.href = 'download';
        });
        
        // Clear session
        clearBtn.addEventListener('click', () => {
            const xhr = new XMLHttpRequest();
            xhr.open('POST', 'clear', true);
            xhr.onload = function() {
                if (xhr.status === 200) {
                    resetUI();
                    showSuccess('Session cleared! You can upload a new file.');
                }
            };
            xhr.send();
        });
        
        // Reset UI
        function resetUI() {
            currentFileId = null;
            currentDuration = null;
            fileInfo.classList.remove('show');
            trimControls.classList.remove('show');
            resultArea.classList.remove('show');
            progressContainer.classList.remove('show');
            startTimeInput.value = '00:00';
            endTimeInput.value = '';
            fileInput.value = '';
            showError('', false);
            showSuccess('', false);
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
        
        // Show progress
        function showProgress(text, percent) {
            progressContainer.classList.add('show');
            progressFill.style.width = `${percent}%`;
            progressFill.textContent = text;
        }
        
        // Show error
        function showError(msg, show = true) {
            if (show) {
                errorMessage.textContent = msg;
                errorMessage.classList.add('show');
                setTimeout(() => {
                    errorMessage.classList.remove('show');
                }, 5000);
            } else {
                errorMessage.classList.remove('show');
            }
        }
        
        // Show success
        function showSuccess(msg, show = true) {
            if (show && msg) {
                successMessage.textContent = msg;
                successMessage.classList.add('show');
                setTimeout(() => {
                    successMessage.classList.remove('show');
                }, 3000);
            } else {
                successMessage.classList.remove('show');
            }
        }
    </script>
</body>
</html>