<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="theme-color" content="#f5f7fa">
    <meta name="description" content="Trim MP3, AAC, M4A, WAV, FLAC, and OGG audio in one simple workspace.">
    <title>Audio Trimmer - AudioTrimmer Pro</title>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Manrope:wght@500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        :root {
            color-scheme: light;
            --page: #f5f7fa;
            --surface: #ffffff;
            --surface-raised: #f8fafc;
            --border: #dce4ec;
            --text: #182536;
            --muted: #59697a;
            --accent: #167b58;
            --accent-strong: #126b4c;
            --accent-soft: rgba(22, 123, 88, 0.1);
            --danger: #b42318;
            --shadow: 0 18px 48px rgba(24, 37, 54, 0.09);
        }

        * { box-sizing: border-box; }

        body {
            min-width: 320px;
            min-height: 100vh;
            margin: 0;
            color: var(--text);
            background: var(--page);
            font-family: "DM Sans", sans-serif;
        }

        button, input, select { font: inherit; }
        button, a, select, input { -webkit-tap-highlight-color: transparent; }
        button:focus-visible, a:focus-visible, select:focus-visible, input:focus-visible, .dropzone:focus-visible {
            outline: 3px solid rgba(22, 123, 88, 0.4);
            outline-offset: 3px;
        }

        .topbar {
            height: 72px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 clamp(1.25rem, 5vw, 4.5rem);
            border-bottom: 1px solid var(--border);
            background: rgba(255, 255, 255, 0.94);
        }

        .brand, .topbar-link {
            display: inline-flex;
            align-items: center;
            gap: 0.75rem;
            color: var(--text);
            text-decoration: none;
        }

        .brand { font-family: Manrope, sans-serif; font-size: 1.05rem; font-weight: 800; }
        .brand-mark {
            width: 38px;
            height: 38px;
            display: grid;
            place-items: center;
            color: #ffffff;
            background: var(--accent);
            border-radius: 12px;
            box-shadow: 0 5px 16px rgba(22, 123, 88, 0.18);
        }

        .brand-name span { color: var(--accent); }
        .topbar-link { color: var(--muted); font-size: 0.9rem; transition: color 160ms ease; }
        .topbar-link:hover { color: var(--accent); }

        .page-shell { width: min(100% - 2rem, 960px); margin: 0 auto; padding: 2.5rem 0 4rem; }
        .intro { max-width: 680px; margin: 0 auto 1.5rem; text-align: center; }

        h1, h2, h3, p { margin-top: 0; }
        h1 {
            margin: 0 0 0.55rem;
            font-family: Manrope, sans-serif;
            font-size: clamp(1.9rem, 4vw, 2.8rem);
            line-height: 1.08;
            letter-spacing: -0.045em;
        }

        .intro p { max-width: 570px; margin: 0 auto; color: var(--muted); font-size: 1rem; line-height: 1.55; }

        .workspace {
            overflow: hidden;
            border: 1px solid var(--border);
            border-radius: 24px;
            background: var(--surface);
            box-shadow: var(--shadow);
        }

        .workspace-topline { height: 3px; background: var(--accent); }
        .panel { padding: clamp(1.25rem, 4vw, 2.4rem); }
        .panel-heading { display: flex; align-items: flex-start; gap: 1rem; margin-bottom: 1.25rem; }
        .step-number {
            flex: 0 0 34px;
            width: 34px;
            height: 34px;
            display: grid;
            place-items: center;
            color: var(--accent);
            background: var(--accent-soft);
            border: 1px solid rgba(117, 224, 176, 0.2);
            border-radius: 11px;
            font-size: 0.82rem;
            font-weight: 700;
        }

        .panel-heading h2 { margin: 0 0 0.25rem; font-family: Manrope, sans-serif; font-size: 1.15rem; }
        .panel-heading p { margin: 0; color: var(--muted); font-size: 0.9rem; line-height: 1.5; }
        .upload-options { display: flex; align-items: flex-end; justify-content: space-between; gap: 1.25rem; margin-bottom: 1.1rem; }
        .field { display: grid; gap: 0.45rem; }
        .field label { color: #344255; font-size: 0.85rem; font-weight: 700; }
        .field small { color: var(--muted); font-size: 0.78rem; }
        .select-wrap { position: relative; min-width: 220px; }
        .select-wrap select, .time-input {
            width: 100%;
            min-height: 44px;
            padding: 0.65rem 2.5rem 0.65rem 0.85rem;
            color: var(--text);
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 10px;
        }

        .select-wrap select { appearance: none; cursor: pointer; }
        .select-wrap i { position: absolute; top: 50%; right: 0.9rem; color: var(--muted); transform: translateY(-50%); pointer-events: none; }
        .format-note { max-width: 350px; margin: 0 0 0.2rem; color: var(--muted); font-size: 0.82rem; line-height: 1.5; }
        .format-note strong { color: var(--text); font-weight: 600; }

        .dropzone {
            min-height: 210px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 2rem;
            border: 1.5px dashed #a8b8b0;
            border-radius: 17px;
            background: #fbfdfc;
            text-align: center;
            cursor: pointer;
            transition: border-color 160ms ease, background 160ms ease, transform 160ms ease;
        }

        .dropzone:hover, .dropzone.is-dragging { border-color: var(--accent); background: #f3faf6; }
        .dropzone.is-dragging { transform: scale(1.006); }
        .upload-icon {
            width: 54px;
            height: 54px;
            display: grid;
            place-items: center;
            margin-bottom: 0.9rem;
            color: var(--accent);
            background: var(--accent-soft);
            border-radius: 17px;
            font-size: 1.3rem;
        }

        .dropzone strong { font-family: Manrope, sans-serif; font-size: 1.05rem; }
        .dropzone strong span { color: var(--accent); }
        .dropzone .drop-subtitle { margin: 0.55rem 0 0; color: var(--muted); font-size: 0.85rem; }
        .hidden-input { position: absolute; width: 1px; height: 1px; padding: 0; overflow: hidden; clip: rect(0, 0, 0, 0); white-space: nowrap; clip-path: inset(50%); }

        .privacy-note { display: flex; align-items: center; justify-content: center; gap: 0.5rem; margin: 1rem 0 0; color: var(--muted); font-size: 0.8rem; }
        .privacy-note i { color: var(--accent); }
        .editor-panel { border-top: 1px solid var(--border); }
        [hidden] { display: none !important; }
        .file-bar { display: flex; align-items: center; justify-content: space-between; gap: 1rem; margin-bottom: 1.25rem; }
        .file-identity { min-width: 0; display: flex; align-items: center; gap: 0.85rem; }
        .file-icon { width: 44px; height: 44px; flex: 0 0 44px; display: grid; place-items: center; color: var(--accent); background: var(--accent-soft); border-radius: 13px; }
        .file-copy { min-width: 0; }
        .file-copy strong { display: block; overflow: hidden; font-size: 0.98rem; text-overflow: ellipsis; white-space: nowrap; }
        .file-copy span { display: block; margin-top: 0.25rem; color: var(--muted); font-size: 0.78rem; }
        .file-badges { display: flex; align-items: center; gap: 0.5rem; flex-shrink: 0; }
        .badge { padding: 0.42rem 0.65rem; color: #435265; background: #f2f5f8; border: 1px solid var(--border); border-radius: 8px; font-size: 0.75rem; font-weight: 600; }
        .badge.format { color: var(--accent-strong); background: var(--accent-soft); border-color: rgba(22, 123, 88, 0.18); }

        .audio-player { width: 100%; height: 44px; margin-bottom: 1.2rem; accent-color: var(--accent-strong); }
        .wave-label-row { display: flex; align-items: center; justify-content: space-between; gap: 1rem; margin-bottom: 0.55rem; color: var(--muted); font-size: 0.75rem; }
        .wave-label-row strong { color: #344255; font-size: 0.82rem; font-weight: 700; }
        .wave-stage {
            position: relative;
            min-height: 150px;
            overflow: hidden;
            border: 1px solid var(--border);
            border-radius: 14px;
            background:
                linear-gradient(rgba(24,37,54,0.045) 1px, transparent 1px),
                #fbfcfd;
            background-size: 100% 50%;
            touch-action: pan-y;
        }

        #waveform { min-height: 150px; padding: 0.25rem 0; }
        #waveform wave { overflow: hidden !important; }
        .selection-region {
            position: absolute;
            z-index: 3;
            top: 0;
            bottom: 0;
            min-width: 2px;
            background: rgba(22, 123, 88, 0.12);
            border-right: 1px solid rgba(22, 123, 88, 0.8);
            border-left: 1px solid rgba(22, 123, 88, 0.8);
            pointer-events: none;
        }

        .selection-handle {
            position: absolute;
            z-index: 4;
            top: 50%;
            width: 24px;
            height: 58px;
            padding: 0;
            color: #ffffff;
            background: var(--accent);
            border: 2px solid #ffffff;
            border-radius: 9px;
            box-shadow: 0 2px 8px rgba(24,37,54,0.18);
            cursor: ew-resize;
            transform: translate(-50%, -50%);
            touch-action: none;
        }

        .selection-handle::after { content: ""; position: absolute; top: 16px; left: 7px; width: 6px; height: 22px; border-right: 1px solid rgba(255,255,255,0.65); border-left: 1px solid rgba(255,255,255,0.65); }
        .wave-playhead { position: absolute; z-index: 2; top: 0; bottom: 0; width: 2px; background: #c47b18; pointer-events: none; }
        .wave-playhead::before { content: ""; position: absolute; top: 0; left: 50%; width: 8px; height: 8px; background: #c47b18; border-radius: 50%; transform: translateX(-50%); }
        .wave-help { min-height: 1.25rem; margin: 0.5rem 0 0; color: var(--muted); font-size: 0.77rem; }
        .range-controls { display: grid; grid-template-columns: 1fr 1fr; gap: 1.1rem 1.5rem; margin-top: 1.25rem; }
        .range-control { display: grid; grid-template-columns: 1fr auto; align-items: center; gap: 0.65rem 0.8rem; }
        .range-control label { color: #344255; font-size: 0.85rem; font-weight: 700; }
        .time-input { width: 100px; min-height: 38px; padding: 0.45rem 0.6rem; font-variant-numeric: tabular-nums; }
        .range-control input[type=range] { grid-column: 1 / -1; width: 100%; accent-color: var(--accent); cursor: pointer; }
        .selection-summary { display: flex; justify-content: space-between; gap: 1rem; margin: 1rem 0 0; padding: 0.85rem 1rem; color: var(--muted); background: #f3f6f8; border: 1px solid #e6ebf0; border-radius: 10px; font-size: 0.84rem; }
        .selection-summary strong { color: var(--text); font-variant-numeric: tabular-nums; }
        .actions { display: flex; align-items: center; gap: 0.75rem; margin-top: 1.3rem; }
        .button {
            min-height: 46px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 0.55rem;
            padding: 0.7rem 1rem;
            color: var(--text);
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 10px;
            font-size: 0.88rem;
            font-weight: 700;
            text-decoration: none;
            cursor: pointer;
            transition: transform 160ms ease, background 160ms ease, border-color 160ms ease;
        }

        .button:hover { border-color: #aab7c4; background: #f7f9fb; }
        .button:active { transform: translateY(1px); }
        .button-primary { flex: 1; color: #ffffff; background: var(--accent); border-color: var(--accent); }
        .button-primary:hover { background: var(--accent-strong); border-color: var(--accent-strong); }
        .button:disabled { opacity: 0.55; cursor: wait; }
        .button-link { color: var(--muted); font-size: 0.82rem; }
        .result-card { display: flex; align-items: center; justify-content: space-between; gap: 1rem; margin-top: 1rem; padding: 1rem; background: #f0f8f4; border: 1px solid rgba(22, 123, 88, 0.18); border-radius: 12px; }
        .result-copy strong { display: block; margin-bottom: 0.25rem; font-size: 0.88rem; }
        .result-copy span { color: var(--muted); font-size: 0.78rem; }
        .result-card .button { min-height: 40px; }
        .toast { position: fixed; right: 1.25rem; bottom: 1.25rem; z-index: 20; max-width: min(420px, calc(100vw - 2.5rem)); padding: 0.9rem 1.1rem; color: var(--text); background: #ffffff; border: 1px solid var(--border); border-left: 4px solid var(--accent); border-radius: 10px; box-shadow: var(--shadow); }
        .toast.error { border-left-color: var(--danger); }
        .site-footer { margin-top: 1.35rem; color: #637184; font-size: 0.8rem; text-align: center; }
        .site-footer a { color: #435265; text-decoration: none; }
        .site-footer a:hover { color: var(--accent); }

        @media (max-width: 640px) {
            .topbar { height: 64px; }
            .page-shell { width: min(100% - 1rem, 960px); padding-top: 1.6rem; }
            .intro { margin-bottom: 1.5rem; }
            .intro p { font-size: 0.95rem; }
            .workspace { border-radius: 17px; }
            .upload-options { align-items: stretch; flex-direction: column; gap: 0.75rem; }
            .select-wrap { width: 100%; }
            .format-note { max-width: none; margin: 0; }
            .dropzone { min-height: 190px; padding: 1.4rem 1rem; }
            .file-bar { align-items: flex-start; }
            .file-badges { flex-direction: column; align-items: flex-end; }
            .range-controls { grid-template-columns: 1fr; gap: 0.8rem; }
            .range-control { grid-template-columns: 1fr auto; }
            .actions { flex-wrap: wrap; }
            .button-primary { flex-basis: 100%; order: -1; }
            .selection-summary, .result-card { align-items: flex-start; flex-direction: column; }
            .result-card .button { width: 100%; }
        }

        @media (prefers-reduced-motion: reduce) {
            *, *::before, *::after { scroll-behavior: auto !important; transition-duration: 0.01ms !important; }
        }
    </style>
</head>
<body>
    <header class="topbar">
        <a class="brand" href="audiotrimmer" aria-label="AudioTrimmer Pro home">
            <span class="brand-mark"><i class="fas fa-scissors" aria-hidden="true"></i></span>
            <span class="brand-name">Audio<span>Trimmer</span> Pro</span>
        </a>
        <a class="topbar-link" href="audiotrimmer"><i class="fas fa-arrow-left" aria-hidden="true"></i> Home</a>
    </header>

    <main class="page-shell">
        <section class="intro">
            <h1>Trim audio</h1>
            <p>Select the section you want and download it in the original format.</p>
        </section>

        <div class="workspace">
            <div class="workspace-topline"></div>
            <section class="panel upload-panel" id="uploadPanel">
                <div class="panel-heading">
                    <div>
                        <h2>Upload audio</h2>
                    </div>
                </div>

                <div class="upload-options">
                    <div class="field">
                        <label for="formatFilter">Filter by format</label>
                        <div class="select-wrap">
                            <select id="formatFilter">
                                <option value="all">All supported formats</option>
                                <option value="mp3">MP3</option>
                                <option value="aac">AAC</option>
                                <option value="m4a">M4A</option>
                                <option value="wav">WAV</option>
                                <option value="flac">FLAC</option>
                                <option value="ogg">OGG</option>
                            </select>
                            <i class="fas fa-chevron-down" aria-hidden="true"></i>
                        </div>
                    </div>
                    <p class="format-note">The original format is preserved.</p>
                </div>

                <label class="dropzone" id="dropzone" for="audioFile" tabindex="0">
                    <input class="hidden-input" id="audioFile" type="file" accept=".mp3,.aac,.m4a,.wav,.flac,.ogg">
                    <span class="upload-icon"><i class="fas fa-arrow-up-from-bracket" aria-hidden="true"></i></span>
                    <strong>Drag and drop audio or <span>browse files</span></strong>
                    <span class="drop-subtitle">MP3, AAC, M4A, WAV, FLAC or OGG · Up to 50 MB</span>
                </label>
            </section>

            <section class="panel editor-panel" id="editorPanel" hidden>
                <div class="panel-heading">
                    <div>
                        <h2>Choose the section</h2>
                        <p>Adjust the waveform or enter exact start and end times.</p>
                    </div>
                </div>

                <div class="file-bar">
                    <div class="file-identity">
                        <span class="file-icon"><i class="fas fa-file-audio" aria-hidden="true"></i></span>
                        <div class="file-copy">
                            <strong id="fileName">Audio file</strong>
                            <span id="fileSize">0 MB</span>
                        </div>
                    </div>
                    <div class="file-badges">
                        <span class="badge format" id="fileFormat">MP3</span>
                        <span class="badge" id="durationBadge">00:00</span>
                    </div>
                </div>

                <audio class="audio-player" id="audioPlayer" controls preload="metadata"></audio>

                <div class="wave-label-row">
                    <strong><i class="fas fa-wave-square" aria-hidden="true"></i> Waveform</strong>
                    <span id="waveformStatus" aria-live="polite">Drag the green handles to adjust your selection</span>
                </div>
                <div class="wave-stage" id="waveStage" aria-label="Audio waveform and trim selection">
                    <div id="waveform"></div>
                    <div class="selection-region" id="selectionRegion"></div>
                    <div class="wave-playhead" id="wavePlayhead" hidden></div>
                    <button class="selection-handle" id="startHandle" type="button" data-side="start" aria-label="Move trim start"></button>
                    <button class="selection-handle" id="endHandle" type="button" data-side="end" aria-label="Move trim end"></button>
                </div>
                <p class="wave-help">Play the audio to preview your selection.</p>

                <div class="range-controls">
                    <div class="range-control">
                        <label for="startTime">Start time</label>
                        <input class="time-input" id="startTime" type="number" min="0" step="0.01" value="0" inputmode="decimal" aria-label="Start time in seconds">
                        <input id="startRange" type="range" min="0" max="1" step="0.01" value="0" aria-label="Adjust start time">
                    </div>
                    <div class="range-control">
                        <label for="endTime">End time</label>
                        <input class="time-input" id="endTime" type="number" min="0" step="0.01" value="0" inputmode="decimal" aria-label="End time in seconds">
                        <input id="endRange" type="range" min="0" max="1" step="0.01" value="1" aria-label="Adjust end time">
                    </div>
                </div>

                <div class="selection-summary" aria-live="polite">
                    <span>Selected clip <strong id="selectionLength">00:00</strong></span>
                    <span>Output format <strong id="outputFormat">Original format</strong></span>
                </div>

                <div class="actions">
                    <button class="button button-primary" id="trimButton" type="button"><i class="fas fa-scissors" aria-hidden="true"></i> Trim audio</button>
                    <button class="button" id="resetButton" type="button"><i class="fas fa-rotate-left" aria-hidden="true"></i> Reset selection</button>
                    <button class="button" id="replaceButton" type="button"><i class="fas fa-arrow-right-arrow-left" aria-hidden="true"></i> Choose another file</button>
                </div>

                <div class="result-card" id="resultCard" hidden>
                    <div class="result-copy">
                        <strong>Your trimmed audio is ready</strong>
                        <span id="resultDescription">The download keeps the source format.</span>
                    </div>
                    <a class="button button-primary" id="downloadButton" href="download"><i class="fas fa-download" aria-hidden="true"></i> Download audio</a>
                </div>
            </section>
        </div>

        <footer class="site-footer">
            <a href="privacy">Privacy</a> · <a href="faq">Help</a>
        </footer>
    </main>

    <div class="toast" id="toast" role="status" aria-live="polite" hidden></div>
    <script src="https://cdn.jsdelivr.net/npm/wavesurfer.js@7"></script>
    <script>
        const supportedExtensions = ['mp3', 'aac', 'm4a', 'wav', 'flac', 'ogg'];
        const formatLabels = { mp3: 'MP3', aac: 'AAC', m4a: 'M4A', wav: 'WAV', flac: 'FLAC', ogg: 'OGG' };
        const formatSelect = document.getElementById('formatFilter');
        const fileInput = document.getElementById('audioFile');
        const dropzone = document.getElementById('dropzone');
        const uploadPanel = document.getElementById('uploadPanel');
        const editorPanel = document.getElementById('editorPanel');
        const audioPlayer = document.getElementById('audioPlayer');
        const waveStage = document.getElementById('waveStage');
        const waveformNode = document.getElementById('waveform');
        const selectionRegion = document.getElementById('selectionRegion');
        const startHandle = document.getElementById('startHandle');
        const endHandle = document.getElementById('endHandle');
        const wavePlayhead = document.getElementById('wavePlayhead');
        const startTimeInput = document.getElementById('startTime');
        const endTimeInput = document.getElementById('endTime');
        const startRange = document.getElementById('startRange');
        const endRange = document.getElementById('endRange');
        const trimButton = document.getElementById('trimButton');
        const resultCard = document.getElementById('resultCard');
        const toast = document.getElementById('toast');
        let currentDuration = 0;
        let startTime = 0;
        let endTime = 0;
        let activeFile = null;
        let audioUrl = null;
        let wavesurfer = null;
        let draggedSide = null;
        let toastTimer = null;

        function formatTime(seconds) {
            const safeSeconds = Number.isFinite(Number(seconds)) ? Math.max(0, Number(seconds)) : 0;
            const wholeSeconds = Math.floor(safeSeconds);
            const minutes = Math.floor(wholeSeconds / 60);
            const remainingSeconds = String(wholeSeconds % 60).padStart(2, '0');
            return minutes + ':' + remainingSeconds;
        }

        function showToast(message, isError) {
            toast.textContent = message;
            toast.classList.toggle('error', Boolean(isError));
            toast.hidden = false;
            window.clearTimeout(toastTimer);
            toastTimer = window.setTimeout(function () { toast.hidden = true; }, 3600);
        }

        function selectedFormatFromRoute() {
            const route = window.location.pathname.split('/').pop().toLowerCase();
            return supportedExtensions.indexOf(route) >= 0 ? route : 'all';
        }

        function updateFilePickerFilter() {
            const format = formatSelect.value;
            fileInput.accept = format === 'all' ? '.mp3,.aac,.m4a,.wav,.flac,.ogg' : '.' + format;
        }

        function fileExtension(file) {
            const dot = file.name.lastIndexOf('.');
            return dot < 0 ? '' : file.name.substring(dot + 1).toLowerCase();
        }

        function updateSelection() {
            if (!currentDuration) return;
            const minGap = Math.min(0.1, currentDuration);
            startTime = Math.max(0, Math.min(startTime, currentDuration - minGap));
            endTime = Math.max(startTime + minGap, Math.min(endTime, currentDuration));

            startTimeInput.value = startTime.toFixed(2);
            endTimeInput.value = endTime.toFixed(2);
            startRange.max = String(currentDuration);
            endRange.max = String(currentDuration);
            startRange.value = String(startTime);
            endRange.value = String(endTime);
            startHandle.style.left = (startTime / currentDuration * 100) + '%';
            endHandle.style.left = (endTime / currentDuration * 100) + '%';
            selectionRegion.style.left = (startTime / currentDuration * 100) + '%';
            selectionRegion.style.width = ((endTime - startTime) / currentDuration * 100) + '%';
            startHandle.setAttribute('aria-valuetext', formatTime(startTime));
            endHandle.setAttribute('aria-valuetext', formatTime(endTime));
            document.getElementById('selectionLength').textContent = formatTime(endTime - startTime);
            document.getElementById('durationBadge').textContent = formatTime(currentDuration);
        }

        function setSelection(side, value) {
            const parsed = Number(value);
            if (!Number.isFinite(parsed)) return;
            if (side === 'start') {
                startTime = Math.max(0, Math.min(parsed, endTime - Math.min(0.1, currentDuration)));
            } else {
                endTime = Math.min(currentDuration, Math.max(parsed, startTime + Math.min(0.1, currentDuration)));
            }
            updateSelection();
        }

        function initializeWaveform() {
            if (wavesurfer) wavesurfer.destroy();
            if (!window.WaveSurfer) {
                document.getElementById('waveformStatus').textContent = 'Waveform preview is unavailable. Use the time controls to set your cut.';
                return;
            }

            wavesurfer = WaveSurfer.create({
                container: waveformNode,
                height: 144,
                barWidth: 3,
                barGap: 2,
                barRadius: 3,
                normalize: true,
                interact: true,
                waveColor: '#a8b7b0',
                progressColor: '#167b58',
                cursorColor: '#c47b18',
                cursorWidth: 2
            });
            wavesurfer.load(audioUrl);
            wavesurfer.on('ready', function () {
                const waveformDuration = wavesurfer.getDuration();
                if (Number.isFinite(waveformDuration) && waveformDuration > 0) {
                    currentDuration = Math.min(currentDuration, waveformDuration);
                    endTime = currentDuration;
                    updateSelection();
                }
                document.getElementById('waveformStatus').textContent = 'Drag either green handle to fine-tune your selection.';
            });
            wavesurfer.on('error', function () {
                document.getElementById('waveformStatus').textContent = 'Waveform preview is unavailable. Use the time controls to set your cut.';
            });
            wavesurfer.on('timeupdate', function (time) {
                wavePlayhead.hidden = false;
                wavePlayhead.style.left = (Math.max(0, Math.min(time / currentDuration, 1)) * 100) + '%';
            });
            wavesurfer.on('interaction', function (time) {
                audioPlayer.currentTime = time;
            });
        }

        async function uploadFile(file) {
            const extension = fileExtension(file);
            if (supportedExtensions.indexOf(extension) < 0) {
                showToast('Choose an MP3, AAC, M4A, WAV, FLAC, or OGG file.', true);
                return;
            }
            if (formatSelect.value !== 'all' && formatSelect.value !== extension) {
                showToast('The selected format filter does not match this file.', true);
                return;
            }
            if (file.size > 50 * 1024 * 1024) {
                showToast('This file is larger than the 50 MB limit.', true);
                return;
            }
            if (file.size === 0) {
                showToast('This file is empty. Choose another audio file.', true);
                return;
            }

            const uploadButtonText = dropzone.querySelector('strong').textContent;
            dropzone.querySelector('strong').textContent = 'Uploading and reading audio…';
            dropzone.setAttribute('aria-busy', 'true');
            fileInput.disabled = true;
            try {
                const formData = new FormData();
                formData.append('audioFile', file);
                const response = await fetch('upload', { method: 'POST', body: formData });
                const result = await response.json();
                if (!response.ok || !result.success) {
                    throw new Error(result.message || 'The audio could not be uploaded.');
                }

                currentDuration = Number(result.duration);
                if (!Number.isFinite(currentDuration) || currentDuration <= 0) {
                    throw new Error('The audio duration could not be read.');
                }
                activeFile = file;
                startTime = 0;
                endTime = currentDuration;
                if (audioUrl) URL.revokeObjectURL(audioUrl);
                audioUrl = URL.createObjectURL(file);
                audioPlayer.src = audioUrl;
                document.getElementById('fileName').textContent = file.name;
                document.getElementById('fileSize').textContent = (file.size / 1048576).toFixed(2) + ' MB';
                document.getElementById('fileFormat').textContent = formatLabels[extension];
                document.getElementById('outputFormat').textContent = formatLabels[extension] + ' (original)';
                document.getElementById('resultDescription').textContent = 'Your download will remain ' + formatLabels[extension] + '.';
                uploadPanel.hidden = true;
                editorPanel.hidden = false;
                formatSelect.disabled = true;
                resultCard.hidden = true;
                updateSelection();
                initializeWaveform();
                showToast('Audio loaded. Set your start and end points.', false);
            } catch (error) {
                showToast(error.message || 'Upload failed. Please try again.', true);
            } finally {
                dropzone.querySelector('strong').textContent = uploadButtonText;
                dropzone.removeAttribute('aria-busy');
                fileInput.disabled = false;
                fileInput.value = '';
            }
        }

        async function trimAudio() {
            if (!activeFile || endTime <= startTime) {
                showToast('Choose a valid section of audio to trim.', true);
                return;
            }
            trimButton.disabled = true;
            trimButton.innerHTML = '<i class="fas fa-spinner fa-spin" aria-hidden="true"></i> Trimming audio…';
            try {
                const body = new URLSearchParams({ start: String(startTime), end: String(endTime) });
                const response = await fetch('trim', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                    body: body.toString()
                });
                const result = await response.json();
                if (!response.ok || !result.success) {
                    throw new Error(result.message || 'The audio could not be trimmed.');
                }
                resultCard.hidden = false;
                showToast('Your trimmed audio is ready to download.', false);
            } catch (error) {
                showToast(error.message || 'Trimming failed. Please try again.', true);
            } finally {
                trimButton.disabled = false;
                trimButton.innerHTML = '<i class="fas fa-scissors" aria-hidden="true"></i> Trim audio';
            }
        }

        async function clearSession() {
            const response = await fetch('clear', { method: 'POST' });
            if (!response.ok) throw new Error('The uploaded file could not be cleared from the server.');
            if (wavesurfer) {
                wavesurfer.destroy();
                wavesurfer = null;
            }
            if (audioUrl) {
                URL.revokeObjectURL(audioUrl);
                audioUrl = null;
            }
            audioPlayer.removeAttribute('src');
            audioPlayer.load();
            activeFile = null;
            currentDuration = 0;
            startTime = 0;
            endTime = 0;
            resultCard.hidden = true;
            editorPanel.hidden = true;
            uploadPanel.hidden = false;
            formatSelect.disabled = false;
            document.getElementById('waveform').replaceChildren();
            document.getElementById('waveformStatus').textContent = 'Drag the green handles to adjust your selection';
            fileInput.value = '';
        }

        function pointerToTime(event) {
            const bounds = waveStage.getBoundingClientRect();
            return Math.max(0, Math.min(1, (event.clientX - bounds.left) / bounds.width)) * currentDuration;
        }

        formatSelect.value = selectedFormatFromRoute();
        updateFilePickerFilter();
        formatSelect.addEventListener('change', updateFilePickerFilter);
        fileInput.addEventListener('change', function (event) {
            const file = event.target.files && event.target.files[0];
            if (file) uploadFile(file);
        });
        dropzone.addEventListener('keydown', function (event) {
            if (event.key === 'Enter' || event.key === ' ') {
                event.preventDefault();
                fileInput.click();
            }
        });
        dropzone.addEventListener('dragover', function (event) {
            event.preventDefault();
            dropzone.classList.add('is-dragging');
        });
        dropzone.addEventListener('dragleave', function () {
            dropzone.classList.remove('is-dragging');
        });
        dropzone.addEventListener('drop', function (event) {
            event.preventDefault();
            dropzone.classList.remove('is-dragging');
            const file = event.dataTransfer.files && event.dataTransfer.files[0];
            if (file) uploadFile(file);
        });

        [startHandle, endHandle].forEach(function (handle) {
            handle.addEventListener('pointerdown', function (event) {
                draggedSide = handle.dataset.side;
                handle.setPointerCapture(event.pointerId);
                event.preventDefault();
            });
            handle.addEventListener('pointermove', function (event) {
                if (draggedSide) setSelection(draggedSide, pointerToTime(event));
            });
            handle.addEventListener('pointerup', function () { draggedSide = null; });
            handle.addEventListener('pointercancel', function () { draggedSide = null; });
            handle.addEventListener('keydown', function (event) {
                if (event.key !== 'ArrowLeft' && event.key !== 'ArrowRight') return;
                event.preventDefault();
                const direction = event.key === 'ArrowRight' ? 1 : -1;
                const step = Math.max(0.05, currentDuration / 100);
                setSelection(handle.dataset.side, (handle.dataset.side === 'start' ? startTime : endTime) + direction * step);
            });
        });

        startTimeInput.addEventListener('change', function () { setSelection('start', startTimeInput.value); });
        endTimeInput.addEventListener('change', function () { setSelection('end', endTimeInput.value); });
        startRange.addEventListener('input', function () { setSelection('start', startRange.value); });
        endRange.addEventListener('input', function () { setSelection('end', endRange.value); });
        trimButton.addEventListener('click', trimAudio);
        document.getElementById('resetButton').addEventListener('click', function () {
            startTime = 0;
            endTime = currentDuration;
            updateSelection();
            if (wavesurfer) wavesurfer.seekTo(0);
            resultCard.hidden = true;
            showToast('Selection reset to the full audio.', false);
        });
        document.getElementById('replaceButton').addEventListener('click', async function () {
            try {
                await clearSession();
                showToast('Choose another audio file when you’re ready.', false);
            } catch (error) {
                showToast(error.message, true);
            }
        });
        audioPlayer.addEventListener('timeupdate', function () {
            if (!currentDuration) return;
            wavePlayhead.hidden = false;
            wavePlayhead.style.left = (Math.max(0, Math.min(audioPlayer.currentTime / currentDuration, 1)) * 100) + '%';
        });
        window.addEventListener('beforeunload', function () {
            if (wavesurfer) wavesurfer.destroy();
            if (audioUrl) URL.revokeObjectURL(audioUrl);
        });
    </script>
</body>
</html>
