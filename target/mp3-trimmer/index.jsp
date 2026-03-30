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
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }

        .container {
            max-width: 800px;
            margin: 0 auto;
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            overflow: hidden;
        }

        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 30px;
            text-align: center;
        }

        .header h1 {
            font-size: 2em;
            margin-bottom: 10px;
        }

        .header p {
            opacity: 0.9;
        }

        .content {
            padding: 30px;
        }

        /* Upload Area - FIXED */
        .upload-area {
            border: 3px dashed #667eea;
            border-radius: 15px;
            padding: 50px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
            background: #f8f9ff;
            margin-bottom: 20px;
        }

        .upload-area:hover {
            background: #f0f2ff;
            border-color: #764ba2;
        }

        .upload-area.drag-over {
            background: #e8ebff;
            border-color: #764ba2;
            transform: scale(1.02);
        }

        .upload-icon {
            font-size: 64px;
            margin-bottom: 15px;
        }

        .upload-text {
            font-size: 18px;
            color: #333;
            margin-bottom: 8px;
        }

        .upload-hint {
            font-size: 14px;
            color: #888;
        }

        /* File Info */
        .file-info {
            background: #f0fdf4;
            border-left: 4px solid #22c55e;
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 20px;
            display: none;
        }

        .file-info.show {
            display: block;
        }

        .file-name {
            font-weight: bold;
            margin-bottom: 5px;
            word-break: break-all;
        }

        .file-duration {
            color: #667eea;
            font-size: 14px;
        }

        /* Trim Controls */
        .trim-controls {
            display: none;
            margin-bottom: 20px;
        }

        .trim-controls.show {
            display: block;
        }

        .time-group {
            display: flex;
            gap: 15px;
            margin-bottom: 20px;
        }

        .time-input {
            flex: 1;
        }

        .time-input label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #555;
        }

        .time-input input {
            width: 100%;
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 16px;
            font-family: monospace;
            text-align: center;
        }

        .time-input input:focus {
            outline: none;
            border-color: #667eea;
        }

        .time-hint {
            font-size: 12px;
            color: #888;
            margin-top: 5px;
        }

        /* Buttons */
        button {
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102,126,234,0.4);
        }

        .btn-success {
            background: linear-gradient(135deg, #22c55e 0%, #16a34a 100%);
            color: white;
        }

        .btn-danger {
            background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
            color: white;
        }

        /* Progress */
        .progress {
            display: none;
            margin-top: 20px;
        }

        .progress.show {
            display: block;
        }

        .progress-bar {
            width: 100%;
            height: 40px;
            background: #f0f0f0;
            border-radius: 20px;
            overflow: hidden;
        }

        .progress-fill {
            height: 100%;
            background: linear-gradient(90deg, #667eea 0%, #764ba2 100%);
            width: 0%;
            transition: width 0.3s;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: bold;
        }

        /* Result */
        .result {
            display: none;
            margin-top: 20px;
        }

        .result.show {
            display: block;
        }

        .button-group {
            display: flex;
            gap: 10px;
            margin-top: 10px;
        }

        /* Messages */
        .message {
            padding: 12px;
            border-radius: 8px;
            margin-top: 15px;
            display: none;
        }

        .message.success {
            background: #d4edda;
            color: #155724;
            border-left: 4px solid #28a745;
        }

        .message.error {
            background: #f8d7da;
            color: #721c24;
            border-left: 4px solid #dc3545;
        }

        .message.show {
            display: block;
        }

        @media (max-width: 600px) {
            .time-group {
                flex-direction: column;
                gap: 15px;
            }
            
            .upload-area {
                padding: 30px;
            }
            
            .content {
                padding: 20px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🎵 MP3 Trimmer</h1>
            <p>Cut your audio files with precision</p>
        </div>
        
        <div class="content">
            <!-- Upload Area -->
            <div class="upload-area" id="uploadArea">
                <div class="upload-icon">📁</div>
                <div class="upload-text">Click to select or drag & drop MP3 file</div>
                <div class="upload-hint">Maximum 50MB · MP3 format only</div>
                <input type="file" id="fileInput" accept=".mp3,audio/mpeg" style="display: none;">
            </div>

            <!-- File Info -->
            <div class="file-info" id="fileInfo">
                <div class="file-name" id="fileName"></div>
                <div class="file-duration" id="fileDuration"></div>
            </div>

            <!-- Trim Controls -->
            <div class="trim-controls" id="trimControls">
                <div class="time-group">
                    <div class="time-input">
                        <label>⏵ Start Time</label>
                        <input type="text" id="startTime" placeholder="MM:SS" value="00:00">
                        <div class="time-hint">Example: 01:30</div>
                    </div>
                    <div class="time-input">
                        <label>⏸ End Time</label>
                        <input type="text" id="endTime" placeholder="MM:SS">
                        <div class="time-hint">Leave empty for end of file</div>
                    </div>
                </div>
                <button class="btn-primary" id="trimBtn">✂️ Trim MP3</button>
            </div>

            <!-- Progress -->
            <div class="progress" id="progress">
                <div class="progress-bar">
                    <div class="progress-fill" id="progressFill">0%</div>
                </div>
            </div>

            <!-- Result -->
            <div class="result" id="result">
                <button class="btn-success" id="downloadBtn">⬇️ Download Trimmed MP3</button>
                <div class="button-group">
                    <button class="btn-danger" id="clearBtn">🗑️ Clear & Start Over</button>
                </div>
            </div>

            <!-- Messages -->
            <div class="message success" id="successMsg"></div>
            <div class="message error" id="errorMsg"></div>
        </div>
    </div>

    <script>
        // Get elements
        const uploadArea = document.getElementById('uploadArea');
        const fileInput = document.getElementById('fileInput');
        const fileInfo = document.getElementById('fileInfo');
        const fileName = document.getElementById('fileName');
        const fileDuration = document.getElementById('fileDuration');
        const trimControls = document.getElementById('trimControls');
        const startTimeInput = document.getElementById('startTime');
        const endTimeInput = document.getElementById('endTime');
        const trimBtn = document.getElementById('trimBtn');
        const progress = document.getElementById('progress');
        const progressFill = document.getElementById('progressFill');
        const result = document.getElementById('result');
        const downloadBtn = document.getElementById('downloadBtn');
        const clearBtn = document.getElementById('clearBtn');
        const successMsg = document.getElementById('successMsg');
        const errorMsg = document.getElementById('errorMsg');

        let currentFileId = null;
        let currentDuration = null;

        // Show message
        function showMessage(msg, type) {
            if (type === 'success') {
                successMsg.textContent = msg;
                successMsg.classList.add('show');
                setTimeout(() => successMsg.classList.remove('show'), 3000);
            } else {
                errorMsg.textContent = msg;
                errorMsg.classList.add('show');
                setTimeout(() => errorMsg.classList.remove('show'), 3000);
            }
        }

        // Upload file function
        function uploadFile(file) {
            console.log('Uploading file:', file.name);
            
            const formData = new FormData();
            formData.append('audioFile', file);
            
            const xhr = new XMLHttpRequest();
            xhr.open('POST', 'upload', true);
            
            xhr.upload.onprogress = function(e) {
                if (e.lengthComputable) {
                    const percent = Math.round((e.loaded / e.total) * 100);
                    progress.classList.add('show');
                    progressFill.style.width = percent + '%';
                    progressFill.textContent = 'Uploading: ' + percent + '%';
                }
            };
            
            xhr.onload = function() {
                console.log('Response:', xhr.status, xhr.responseText);
                if (xhr.status === 200) {
                    try {
                        const response = JSON.parse(xhr.responseText);
                        if (response.success) {
                            currentFileId = response.fileId;
                            currentDuration = response.duration;
                            
                            fileName.textContent = file.name;
                            fileDuration.textContent = 'Duration: ' + formatTime(response.duration);
                            fileInfo.classList.add('show');
                            trimControls.classList.add('show');
                            progress.classList.remove('show');
                            
                            if (!endTimeInput.value) {
                                endTimeInput.value = formatTime(response.duration);
                            }
                            
                            showMessage('File uploaded successfully!', 'success');
                        } else {
                            showMessage(response.message || 'Upload failed', 'error');
                            progress.classList.remove('show');
                        }
                    } catch(e) {
                        console.error('Parse error:', e);
                        showMessage('Error processing response', 'error');
                        progress.classList.remove('show');
                    }
                } else {
                    showMessage('Upload failed. Server error: ' + xhr.status, 'error');
                    progress.classList.remove('show');
                }
            };
            
            xhr.onerror = function() {
                showMessage('Network error. Please check your connection.', 'error');
                progress.classList.remove('show');
            };
            
            xhr.send(formData);
        }

        // Handle click on upload area
        uploadArea.onclick = function(e) {
            console.log('Upload area clicked');
            fileInput.click();
        };

        // Handle file input change
        fileInput.onchange = function(e) {
            console.log('File input changed');
            if (fileInput.files && fileInput.files.length > 0) {
                const file = fileInput.files[0];
                if (file.type === 'audio/mpeg' || file.name.toLowerCase().endsWith('.mp3')) {
                    uploadFile(file);
                } else {
                    showMessage('Please select a valid MP3 file', 'error');
                }
            }
        };

        // Drag and drop
        uploadArea.ondragover = function(e) {
            e.preventDefault();
            uploadArea.classList.add('drag-over');
        };
        
        uploadArea.ondragleave = function(e) {
            e.preventDefault();
            uploadArea.classList.remove('drag-over');
        };
        
        uploadArea.ondrop = function(e) {
            e.preventDefault();
            uploadArea.classList.remove('drag-over');
            console.log('Drop event triggered');
            
            const files = e.dataTransfer.files;
            if (files && files.length > 0) {
                const file = files[0];
                if (file.type === 'audio/mpeg' || file.name.toLowerCase().endsWith('.mp3')) {
                    uploadFile(file);
                } else {
                    showMessage('Please drop a valid MP3 file', 'error');
                }
            }
        };

        // Trim button
        trimBtn.onclick = function() {
            const startTime = startTimeInput.value.trim();
            let endTime = endTimeInput.value.trim();
            
            if (!startTime) {
                showMessage('Please enter start time', 'error');
                return;
            }
            
            const startSeconds = timeToSeconds(startTime);
            if (startSeconds === null) {
                showMessage('Invalid start time format. Use MM:SS', 'error');
                return;
            }
            
            let endSeconds = null;
            if (endTime) {
                endSeconds = timeToSeconds(endTime);
                if (endSeconds === null) {
                    showMessage('Invalid end time format. Use MM:SS', 'error');
                    return;
                }
                if (endSeconds <= startSeconds) {
                    showMessage('End time must be greater than start time', 'error');
                    return;
                }
                if (endSeconds > currentDuration) {
                    showMessage('End time cannot exceed ' + formatTime(currentDuration), 'error');
                    return;
                }
            } else {
                endSeconds = currentDuration;
            }
            
            if (startSeconds >= currentDuration) {
                showMessage('Start time cannot exceed ' + formatTime(currentDuration), 'error');
                return;
            }
            
            result.classList.remove('show');
            progress.classList.add('show');
            progressFill.style.width = '0%';
            progressFill.textContent = 'Trimming...';
            
            const xhr = new XMLHttpRequest();
            xhr.open('POST', 'trim', true);
            xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
            
            xhr.onload = function() {
                if (xhr.status === 200) {
                    try {
                        const response = JSON.parse(xhr.responseText);
                        if (response.success) {
                            progressFill.style.width = '100%';
                            progressFill.textContent = 'Complete!';
                            setTimeout(() => {
                                progress.classList.remove('show');
                                result.classList.add('show');
                                showMessage('MP3 trimmed successfully!', 'success');
                            }, 500);
                        } else {
                            progress.classList.remove('show');
                            showMessage(response.message || 'Trim failed', 'error');
                        }
                    } catch(e) {
                        progress.classList.remove('show');
                        showMessage('Error processing response', 'error');
                    }
                } else {
                    progress.classList.remove('show');
                    showMessage('Trim failed. Please try again.', 'error');
                }
            };
            
            xhr.onerror = function() {
                progress.classList.remove('show');
                showMessage('Network error during trimming', 'error');
            };
            
            xhr.send(`start=${startSeconds}&end=${endSeconds}`);
        };

        // Download button
        downloadBtn.onclick = function() {
            window.location.href = 'download';
            showMessage('Download started!', 'success');
        };
        
        // Clear button
        clearBtn.onclick = function() {
            const xhr = new XMLHttpRequest();
            xhr.open('POST', 'clear', true);
            xhr.onload = function() {
                if (xhr.status === 200) {
                    currentFileId = null;
                    currentDuration = null;
                    fileInfo.classList.remove('show');
                    trimControls.classList.remove('show');
                    result.classList.remove('show');
                    progress.classList.remove('show');
                    startTimeInput.value = '00:00';
                    endTimeInput.value = '';
                    fileInput.value = '';
                    showMessage('Session cleared!', 'success');
                }
            };
            xhr.send();
        };

        // Helper functions
        function formatTime(seconds) {
            const mins = Math.floor(seconds / 60);
            const secs = Math.floor(seconds % 60);
            return `${mins.toString().padStart(2, '0')}:${secs.toString().padStart(2, '0')}`;
        }
        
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
        
        console.log('Page loaded, upload area ready');
    </script>
</body>
</html>