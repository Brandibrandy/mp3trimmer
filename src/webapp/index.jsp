<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MP3 Trimmer - Cut Your Audio Files Online</title>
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
        }

        .container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            padding: 40px;
            max-width: 600px;
            width: 100%;
            animation: fadeIn 0.5s ease-in;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        h1 {
            color: #333;
            text-align: center;
            margin-bottom: 10px;
            font-size: 2em;
        }

        .subtitle {
            text-align: center;
            color: #666;
            margin-bottom: 30px;
            font-size: 0.9em;
        }

        .upload-area {
            border: 2px dashed #667eea;
            border-radius: 10px;
            padding: 40px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-bottom: 20px;
        }

        .upload-area:hover {
            border-color: #764ba2;
            background: #f8f9ff;
        }

        .upload-area.drag-over {
            border-color: #764ba2;
            background: #f0f0ff;
        }

        .upload-icon {
            font-size: 48px;
            margin-bottom: 10px;
        }

        .upload-text {
            color: #666;
            font-size: 1.1em;
        }

        .file-info {
            background: #f8f9fa;
            border-radius: 10px;
            padding: 15px;
            margin-bottom: 20px;
            display: none;
        }

        .file-info.show {
            display: block;
            animation: slideDown 0.3s ease;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .file-name {
            font-weight: bold;
            color: #333;
            word-break: break-all;
        }

        .file-duration {
            color: #667eea;
            font-size: 0.9em;
            margin-top: 5px;
        }

        .trim-controls {
            display: none;
            margin-bottom: 20px;
        }

        .trim-controls.show {
            display: block;
            animation: slideDown 0.3s ease;
        }

        .time-input-group {
            display: flex;
            gap: 15px;
            margin-bottom: 20px;
        }

        .time-input {
            flex: 1;
        }

        label {
            display: block;
            margin-bottom: 5px;
            color: #555;
            font-weight: 500;
        }

        input[type="text"] {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 1em;
            transition: border-color 0.3s;
        }

        input[type="text"]:focus {
            outline: none;
            border-color: #667eea;
        }

        .time-hint {
            font-size: 0.8em;
            color: #888;
            margin-top: 5px;
        }

        button {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 25px;
            font-size: 1em;
            cursor: pointer;
            transition: transform 0.2s, box-shadow 0.2s;
            width: 100%;
            font-weight: bold;
        }

        button:hover:not(:disabled) {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }

        button:disabled {
            opacity: 0.6;
            cursor: not-allowed;
        }

        .progress-container {
            display: none;
            margin-top: 20px;
        }

        .progress-container.show {
            display: block;
        }

        .progress-bar {
            width: 100%;
            height: 30px;
            background: #f0f0f0;
            border-radius: 15px;
            overflow: hidden;
            position: relative;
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
        }

        .result-area {
            display: none;
            margin-top: 20px;
            text-align: center;
        }

        .result-area.show {
            display: block;
            animation: slideDown 0.3s ease;
        }

        .download-btn {
            background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
            margin-bottom: 10px;
        }

        .clear-btn {
            background: linear-gradient(135deg, #dc3545 0%, #c82333 100%);
        }

        .error-message {
            background: #f8d7da;
            color: #721c24;
            padding: 10px;
            border-radius: 5px;
            margin-top: 10px;
            display: none;
        }

        .error-message.show {
            display: block;
            animation: shake 0.5s ease;
        }

        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            25% { transform: translateX(-5px); }
            75% { transform: translateX(5px); }
        }

        .success-message {
            background: #d4edda;
            color: #155724;
            padding: 10px;
            border-radius: 5px;
            margin-top: 10px;
            display: none;
        }

        .success-message.show {
            display: block;
        }

        .button-group {
            display: flex;
            gap: 10px;
            margin-top: 20px;
        }

        .button-group button {
            flex: 1;
        }

        @media (max-width: 480px) {
            .container {
                padding: 20px;
            }
            
            .time-input-group {
                flex-direction: column;
                gap: 10px;
            }
            
            h1 {
                font-size: 1.5em;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🎵 MP3 Trimmer</h1>
        <div class="subtitle">Cut your MP3 files easily and quickly</div>

        <!-- Upload Area -->
        <div class="upload-area" id="uploadArea">
            <div class="upload-icon">📁</div>
            <div class="upload-text">Click or drag & drop MP3 file here</div>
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
                    <label>Start Time (MM:SS)</label>
                    <input type="text" id="startTime" placeholder="00:00" value="00:00">
                    <div class="time-hint">Example: 01:30 (1 minute 30 seconds)</div>
                </div>
                <div class="time-input">
                    <label>End Time (MM:SS)</label>
                    <input type="text" id="endTime" placeholder="00:00">
                    <div class="time-hint">Leave empty for end of file</div>
                </div>
            </div>
            <button id="trimBtn">✂️ Trim MP3</button>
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

        // Upload area click
        uploadArea.addEventListener('click', () => {
            fileInput.click();
        });

        // Drag and drop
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
            if (file && file.type === 'audio/mpeg') {
                uploadFile(file);
            } else {
                showError('Please upload a valid MP3 file');
            }
        });

        // File input change
        fileInput.addEventListener('change', (e) => {
            const file = e.target.files[0];
            if (file) {
                uploadFile(file);
            }
        });

        // Upload file
        function uploadFile(file) {
            const formData = new FormData();
            formData.append('audioFile', file);

            showError('', false);
            showSuccess('', false);
            
            const xhr = new XMLHttpRequest();
            xhr.open('POST', 'upload', true);
            
            xhr.upload.addEventListener('progress', (e) => {
                if (e.lengthComputable) {
                    const percent = (e.loaded / e.total) * 100;
                    showProgress(`Uploading: ${Math.round(percent)}%`, percent);
                }
            });
            
            xhr.onload = function() {
                if (xhr.status === 200) {
                    try {
                        const response = JSON.parse(xhr.responseText);
                        if (response.success) {
                            currentFileId = response.fileId;
                            currentDuration = response.duration;
                            fileName.textContent = `📄 ${file.name}`;
                            fileDuration.textContent = `⏱️ Duration: ${formatTime(response.duration)}`;
                            fileInfo.classList.add('show');
                            trimControls.classList.add('show');
                            progressContainer.classList.remove('show');
                            
                            // Set end time to full duration if empty
                            if (!endTimeInput.value) {
                                endTimeInput.value = formatTime(response.duration);
                            }
                            
                            showSuccess('File uploaded successfully!');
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
            
            // Validate start time
            if (!startTime) {
                showError('Please enter start time');
                return;
            }
            
            const startSeconds = timeToSeconds(startTime);
            if (startSeconds === null) {
                showError('Invalid start time format. Use MM:SS');
                return;
            }
            
            // Validate end time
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
            
            // Proceed with trim
            showError('', false);
            showSuccess('', false);
            showProgress('Trimming...', 0);
            resultArea.classList.remove('show');
            
            const xhr = new XMLHttpRequest();
            xhr.open('POST', 'trim', true);
            xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
            
            xhr.onprogress = () => {
                showProgress('Processing...', 50);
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
                                showSuccess('MP3 trimmed successfully!');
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
        
        // Helper: Format seconds to MM:SS
        function formatTime(seconds) {
            const mins = Math.floor(seconds / 60);
            const secs = Math.floor(seconds % 60);
            return `${mins.toString().padStart(2, '0')}:${secs.toString().padStart(2, '0')}`;
        }
        
        // Helper: Convert MM:SS to seconds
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
        
        // Helper: Show progress
        function showProgress(text, percent) {
            progressContainer.classList.add('show');
            progressFill.style.width = `${percent}%`;
            progressFill.textContent = text;
        }
        
        // Helper: Show error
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
        
        // Helper: Show success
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