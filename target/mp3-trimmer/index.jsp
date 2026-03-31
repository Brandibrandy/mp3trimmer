<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>MP3 Trimmer Pro - Professional Audio Editor</title>
    <link href="https://fonts.googleapis.com/css2?family=Space+Mono:wght@400;700&family=Syne:wght@400;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        :root {
            --bg-deep:    #080b14;
            --bg-card:    rgba(255,255,255,0.04);
            --bg-glass:   rgba(255,255,255,0.06);
            --border:     rgba(255,255,255,0.09);
            --accent:     #7c3aed;
            --accent-2:   #db2777;
            --accent-glow:rgba(124,58,237,0.35);
            --text:       #f0f0f8;
            --muted:      rgba(240,240,248,0.5);
            --mono:       'Space Mono', monospace;
            --sans:       'Syne', sans-serif;
        }

        * { margin:0; padding:0; box-sizing:border-box; }

        body {
            font-family: var(--sans);
            background: var(--bg-deep);
            min-height: 100vh;
            color: var(--text);
            overflow-x: hidden;
        }

        /* Subtle ambient glow background */
        body::before {
            content:'';
            position:fixed;
            top:-30%;
            left:-10%;
            width:60%;
            height:60%;
            background: radial-gradient(ellipse, rgba(124,58,237,0.12) 0%, transparent 70%);
            pointer-events:none;
            z-index:0;
        }
        body::after {
            content:'';
            position:fixed;
            bottom:-20%;
            right:-10%;
            width:50%;
            height:50%;
            background: radial-gradient(ellipse, rgba(219,39,119,0.08) 0%, transparent 70%);
            pointer-events:none;
            z-index:0;
        }

        /* ── NAVBAR ── */
        .navbar {
            background: rgba(8,11,20,0.85);
            backdrop-filter: blur(24px);
            border-bottom: 1px solid var(--border);
            position: sticky;
            top: 0;
            z-index: 1000;
        }
        .nav-container {
            max-width: 1100px;
            margin: 0 auto;
            padding: 1rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .logo {
            display: flex;
            align-items: center;
            gap: 10px;
            font-family: var(--sans);
            font-size: 1.25rem;
            font-weight: 800;
            letter-spacing: -0.5px;
        }
        .logo .icon-wrap {
            width: 34px; height: 34px;
            background: linear-gradient(135deg, var(--accent), var(--accent-2));
            border-radius: 8px;
            display: flex; align-items: center; justify-content: center;
            font-size: 0.9rem;
        }
        .logo span { color: var(--text); }
        .logo span em { color: var(--accent); font-style: normal; }

        .file-status {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 0.8rem;
            color: var(--muted);
            font-family: var(--mono);
        }
        .status-dot {
            width: 7px; height: 7px;
            border-radius: 50%;
            background: #ef4444;
            box-shadow: 0 0 6px #ef4444;
            transition: all 0.3s;
        }
        .status-dot.active { background: #10b981; box-shadow: 0 0 8px #10b981; }

        /* ── LAYOUT ── */
        .main-container {
            max-width: 1100px;
            margin: 0 auto;
            padding: 2.5rem 2rem;
            position: relative;
            z-index: 1;
        }

        .hero {
            text-align: center;
            margin-bottom: 2.5rem;
        }
        .hero h1 {
            font-size: clamp(2rem, 5vw, 3.2rem);
            font-weight: 800;
            letter-spacing: -1.5px;
            color: var(--text);
            margin-bottom: 0.6rem;
        }
        .hero h1 span {
            background: linear-gradient(135deg, var(--accent), var(--accent-2));
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }
        .hero p {
            color: var(--muted);
            font-size: 0.95rem;
            font-family: var(--mono);
            letter-spacing: 0.5px;
        }

        /* ── CARD ── */
        .card {
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: 20px;
            overflow: hidden;
            margin-bottom: 1.5rem;
            position: relative;
        }
        .card-header {
            padding: 1.25rem 1.75rem;
            background: rgba(0,0,0,0.25);
            border-bottom: 1px solid var(--border);
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 0.75rem;
        }
        .card-header h3 {
            font-size: 0.9rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 2px;
            color: var(--muted);
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .card-header h3 i { color: var(--accent); }

        .file-meta {
            display: flex;
            align-items: center;
            gap: 12px;
        }
        .file-icon { font-size: 1.8rem; color: var(--accent); }
        .file-details h3 {
            font-size: 1rem;
            font-weight: 700;
            color: var(--text);
            text-transform: none;
            letter-spacing: 0;
        }
        .file-details p {
            font-size: 0.8rem;
            color: var(--muted);
            font-family: var(--mono);
        }

        .duration-pill {
            background: rgba(124,58,237,0.15);
            border: 1px solid rgba(124,58,237,0.3);
            padding: 0.4rem 1rem;
            border-radius: 100px;
            font-family: var(--mono);
            font-size: 0.9rem;
            color: #a78bfa;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        /* ── AUDIO PLAYER ── */
        .audio-section {
            padding: 1.75rem;
        }

        audio {
            width: 100%;
            border-radius: 10px;
            margin-bottom: 1.5rem;
            height: 40px;
            filter: brightness(0.9);
        }
        audio::-webkit-media-controls-panel {
            background: rgba(20,20,40,0.8);
        }

        /* ── WAVEFORM ── */
        .waveform-wrap {
            position: relative;
            background: rgba(0,0,0,0.35);
            border: 1px solid var(--border);
            border-radius: 14px;
            padding: 14px;
            margin-bottom: 1.5rem;
            cursor: crosshair;
            user-select: none;
        }

        #waveform {
            width: 100%;
            height: 130px;
        }

        /* Tick label row */
        .waveform-ticks {
            display: flex;
            justify-content: space-between;
            padding: 4px 0 0;
            font-family: var(--mono);
            font-size: 0.65rem;
            color: rgba(255,255,255,0.25);
        }

        /* Selection overlay */
        #selectionOverlay {
            position: absolute;
            top: 14px;
            height: 130px;
            background: rgba(124,58,237,0.22);
            border: 1.5px solid var(--accent);
            border-radius: 4px;
            pointer-events: none;
            display: none;
            z-index: 10;
        }

        /* Drag handles */
        .sel-handle {
            position: absolute;
            top: 14px;
            width: 6px;
            height: 130px;
            background: var(--accent-2);
            border-radius: 3px;
            cursor: ew-resize;
            display: none;
            z-index: 20;
            box-shadow: 0 0 8px rgba(219,39,119,0.6);
        }
        .sel-handle::after {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            width: 2px;
            height: 40px;
            background: rgba(255,255,255,0.5);
            border-radius: 1px;
        }
        /* Arrow labels */
        .sel-handle .label {
            position: absolute;
            top: -26px;
            background: var(--accent-2);
            color: white;
            font-size: 0.6rem;
            font-family: var(--mono);
            padding: 2px 5px;
            border-radius: 4px;
            white-space: nowrap;
            pointer-events: none;
        }
        #leftHandle .label { left: 50%; transform: translateX(-50%); }
        #rightHandle .label { left: 50%; transform: translateX(-50%); }

        /* Playhead indicator */
        #playhead {
            position: absolute;
            top: 14px;
            width: 2px;
            height: 130px;
            background: rgba(255,255,255,0.5);
            pointer-events: none;
            display: none;
            z-index: 15;
        }

        /* ── TIME DISPLAY ── */
        .time-display {
            display: grid;
            grid-template-columns: 1fr 1fr 1fr;
            gap: 1rem;
            margin-bottom: 1.5rem;
        }

        .time-box {
            background: rgba(0,0,0,0.35);
            border: 1px solid var(--border);
            border-radius: 14px;
            padding: 1rem 1.25rem;
            text-align: center;
            position: relative;
            overflow: hidden;
            transition: border-color 0.2s;
        }
        .time-box.active { border-color: rgba(124,58,237,0.5); }
        .time-box::before {
            content: '';
            position: absolute;
            inset: 0;
            background: linear-gradient(135deg, rgba(124,58,237,0.05), transparent);
            pointer-events: none;
        }

        .time-label {
            font-size: 0.65rem;
            font-family: var(--mono);
            text-transform: uppercase;
            letter-spacing: 2px;
            color: var(--muted);
            margin-bottom: 0.5rem;
        }

        .time-value {
            font-family: var(--mono);
            font-size: 1.6rem;
            font-weight: 700;
            color: #c4b5fd;
            letter-spacing: 2px;
        }
        .time-value.duration-val { color: #f9a8d4; }

        /* ── BUTTONS ── */
        .action-row {
            display: flex;
            gap: 0.75rem;
            flex-wrap: wrap;
        }

        .btn {
            flex: 1;
            min-width: 120px;
            padding: 0.85rem 1rem;
            border: none;
            border-radius: 12px;
            font-size: 0.88rem;
            font-weight: 700;
            font-family: var(--sans);
            letter-spacing: 0.5px;
            cursor: pointer;
            transition: all 0.2s;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.6rem;
        }
        .btn:active { transform: scale(0.97); }

        .btn-primary {
            background: linear-gradient(135deg, var(--accent), var(--accent-2));
            color: white;
            box-shadow: 0 4px 20px var(--accent-glow);
        }
        .btn-primary:hover { box-shadow: 0 6px 28px rgba(124,58,237,0.5); transform: translateY(-1px); }

        .btn-success {
            background: linear-gradient(135deg, #059669, #047857);
            color: white;
            box-shadow: 0 4px 16px rgba(5,150,105,0.3);
        }
        .btn-success:hover { box-shadow: 0 6px 24px rgba(5,150,105,0.45); transform: translateY(-1px); }

        .btn-ghost {
            background: var(--bg-glass);
            color: var(--text);
            border: 1px solid var(--border);
        }
        .btn-ghost:hover { background: rgba(255,255,255,0.08); }

        .btn-danger {
            background: rgba(239,68,68,0.12);
            color: #f87171;
            border: 1px solid rgba(239,68,68,0.25);
        }
        .btn-danger:hover { background: rgba(239,68,68,0.2); }

        .download-row {
            display: none;
            margin-top: 0.75rem;
        }
        .download-row .btn { flex: none; width: 100%; }

        /* ── UPLOAD AREA ── */
        .upload-body { padding: 2rem; }
        .upload-zone {
            border: 2px dashed rgba(124,58,237,0.4);
            border-radius: 16px;
            padding: 3.5rem 2rem;
            text-align: center;
            cursor: pointer;
            transition: all 0.25s;
            background: rgba(124,58,237,0.03);
        }
        .upload-zone:hover,
        .upload-zone.drag-over {
            border-color: var(--accent);
            background: rgba(124,58,237,0.08);
        }
        .upload-icon {
            width: 64px; height: 64px;
            background: rgba(124,58,237,0.15);
            border-radius: 16px;
            display: flex; align-items: center; justify-content: center;
            margin: 0 auto 1.25rem;
            font-size: 1.6rem;
            color: var(--accent);
        }
        .upload-zone h4 {
            font-size: 1.1rem;
            font-weight: 700;
            margin-bottom: 0.4rem;
        }
        .upload-zone p {
            font-size: 0.85rem;
            color: var(--muted);
            font-family: var(--mono);
        }

        /* ── PROGRESS ── */
        .progress-overlay {
            position: fixed;
            inset: 0;
            background: rgba(0,0,0,0.75);
            backdrop-filter: blur(8px);
            display: none;
            justify-content: center;
            align-items: center;
            z-index: 9999;
        }
        .progress-overlay.show { display: flex; }
        .progress-card {
            background: #111827;
            border: 1px solid var(--border);
            padding: 2rem 2.5rem;
            border-radius: 18px;
            text-align: center;
            min-width: 260px;
        }
        .spinner {
            width: 44px; height: 44px;
            border: 3px solid rgba(124,58,237,0.2);
            border-top-color: var(--accent);
            border-radius: 50%;
            animation: spin 0.8s linear infinite;
            margin: 0 auto 1rem;
        }
        @keyframes spin { to { transform: rotate(360deg); } }
        .progress-card p {
            font-family: var(--mono);
            font-size: 0.85rem;
            color: var(--muted);
        }

        /* ── TOAST ── */
        .toast {
            position: fixed;
            bottom: 2rem;
            right: 2rem;
            background: #111827;
            border: 1px solid var(--border);
            border-left: 4px solid var(--accent);
            padding: 0.9rem 1.4rem;
            border-radius: 12px;
            display: none;
            z-index: 10000;
            font-size: 0.875rem;
            font-family: var(--mono);
            animation: toastIn 0.3s ease;
            max-width: 320px;
            gap: 8px;
            align-items: center;
        }
        .toast.show { display: flex; }
        @keyframes toastIn {
            from { transform: translateY(10px); opacity: 0; }
            to   { transform: translateY(0);    opacity: 1; }
        }
        .toast i { font-size: 1rem; }

        /* ── HINT BAR ── */
        .hint-bar {
            background: rgba(124,58,237,0.08);
            border: 1px solid rgba(124,58,237,0.2);
            border-radius: 10px;
            padding: 0.75rem 1.25rem;
            font-size: 0.78rem;
            font-family: var(--mono);
            color: var(--muted);
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .hint-bar i { color: var(--accent); }

        /* ── RESPONSIVE ── */
        @media (max-width: 640px) {
            .main-container { padding: 1.25rem 1rem; }
            .time-display { grid-template-columns: 1fr; gap: 0.6rem; }
            .time-value { font-size: 1.3rem; }
            .action-row { flex-direction: column; }
            .btn { min-width: unset; }
        }
    </style>
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar">
    <div class="nav-container">
        <div class="logo">
            <div class="icon-wrap"><i class="fas fa-scissors"></i></div>
            <span>MP3<em>Trimmer</em> Pro</span>
        </div>
        <div class="file-status" id="fileStatus">
            <div class="status-dot" id="statusDot"></div>
            <span id="statusText">No file loaded</span>
        </div>
    </div>
</nav>

<div class="main-container">
    <div class="hero">
        <h1>Professional <span>Audio Trimmer</span></h1>
        <p>// drag on waveform to select &bull; handles to fine-tune &bull; download instantly</p>
    </div>

    <!-- UPLOAD CARD -->
    <div class="card" id="uploadCard">
        <div class="card-header">
            <h3><i class="fas fa-cloud-upload-alt"></i> Load File</h3>
        </div>
        <div class="upload-body">
            <div class="upload-zone" id="uploadArea">
                <div class="upload-icon"><i class="fas fa-music"></i></div>
                <h4>Drop your MP3 here</h4>
                <p>or click to browse &mdash; max 50 MB &bull; MP3 only</p>
                <input type="file" id="fileInput" accept=".mp3,audio/mpeg" style="display:none;">
            </div>
        </div>
    </div>

    <!-- EDITOR CARD -->
    <div class="card" id="editorCard" style="display:none;">
        <div class="card-header">
            <div class="file-meta">
                <i class="fas fa-headphones file-icon"></i>
                <div class="file-details">
                    <h3 id="audioFileName">—</h3>
                    <p id="audioFileSize">—</p>
                </div>
            </div>
            <div class="duration-pill">
                <i class="far fa-clock"></i>
                <span id="totalDuration">00:00</span>
            </div>
        </div>

        <div class="audio-section">

            <!-- Native player -->
            <audio id="audioPlayer" controls>
                <source src="" type="audio/mpeg">
            </audio>

            <!-- Hint -->
            <div class="hint-bar">
                <i class="fas fa-info-circle"></i>
                Click &amp; drag on the waveform to set start/end &mdash; then drag the pink handles to fine-tune.
            </div>

            <!-- Waveform -->
            <div class="waveform-wrap" id="waveformWrap">
                <div id="waveform"></div>
                <div id="playhead"></div>
                <div id="selectionOverlay"></div>
                <div class="sel-handle" id="leftHandle">
                    <span class="label" id="leftLabel">00:00</span>
                </div>
                <div class="sel-handle" id="rightHandle">
                    <span class="label" id="rightLabel">00:00</span>
                </div>
                <div class="waveform-ticks" id="waveformTicks"></div>
            </div>

            <!-- Time boxes -->
            <div class="time-display">
                <div class="time-box" id="boxStart">
                    <div class="time-label">Start Time</div>
                    <div class="time-value" id="startTimeDisplay">00:00</div>
                </div>
                <div class="time-box" id="boxEnd">
                    <div class="time-label">End Time</div>
                    <div class="time-value" id="endTimeDisplay">00:00</div>
                </div>
                <div class="time-box" id="boxDuration">
                    <div class="time-label">Duration</div>
                    <div class="time-value duration-val" id="durationDisplay">00:00</div>
                </div>
            </div>

            <!-- Actions -->
            <div class="action-row">
                <button class="btn btn-primary" id="trimBtn">
                    <i class="fas fa-cut"></i> Trim Selection
                </button>
                <button class="btn btn-ghost" id="resetBtn">
                    <i class="fas fa-undo-alt"></i> Reset
                </button>
                <button class="btn btn-danger" id="clearBtn">
                    <i class="fas fa-trash"></i> Clear
                </button>
            </div>

            <div class="download-row" id="downloadRow">
                <button class="btn btn-success" id="downloadBtn">
                    <i class="fas fa-download"></i> Download Trimmed MP3
                </button>
            </div>

        </div>
    </div>
</div>

<!-- Progress overlay -->
<div class="progress-overlay" id="progressOverlay">
    <div class="progress-card">
        <div class="spinner"></div>
        <p id="progressText">Processing…</p>
    </div>
</div>

<!-- Toast -->
<div class="toast" id="toast">
    <i class="fas fa-check-circle" id="toastIcon"></i>
    <span id="toastMessage"></span>
</div>

<script src="https://cdn.jsdelivr.net/npm/wavesurfer.js@7"></script>
<script>
/* ═══════════════════════════════════════════════
   STATE
═══════════════════════════════════════════════ */
let wavesurfer   = null;
let currentFileId  = null;
let totalDuration  = 0;   // full audio length in seconds
let selStart       = 0;   // selected start (seconds)
let selEnd         = 0;   // selected end   (seconds)
let audioObjectUrl = null;

// Drag state
let isDraggingLeft  = false;
let isDraggingRight = false;
let isDraggingWave  = false; // drag on waveform to set selection
let dragWaveOriginTime = 0;  // time where drag started

/* ═══════════════════════════════════════════════
   DOM REFS
═══════════════════════════════════════════════ */
const $  = id => document.getElementById(id);
const uploadCard      = $('uploadCard');
const editorCard      = $('editorCard');
const uploadArea      = $('uploadArea');
const fileInput       = $('fileInput');
const audioPlayer     = $('audioPlayer');
const waveformWrap    = $('waveformWrap');
const selOverlay      = $('selectionOverlay');
const leftHandle      = $('leftHandle');
const rightHandle     = $('rightHandle');
const leftLabel       = $('leftLabel');
const rightLabel      = $('rightLabel');
const playhead        = $('playhead');
const startDisplay    = $('startTimeDisplay');
const endDisplay      = $('endTimeDisplay');
const durationDisplay = $('durationDisplay');
const totalDurSpan    = $('totalDuration');
const fileNameSpan    = $('audioFileName');
const fileSizeSpan    = $('audioFileSize');
const progressOverlay = $('progressOverlay');
const progressText    = $('progressText');
const downloadRow     = $('downloadRow');
const statusDot       = $('statusDot');
const statusText      = $('statusText');
const toast           = $('toast');
const toastIcon       = $('toastIcon');
const toastMsg        = $('toastMessage');

/* ═══════════════════════════════════════════════
   UTILITIES
═══════════════════════════════════════════════ */
function fmt(sec) {
    if (isNaN(sec) || sec < 0) sec = 0;
    const m = Math.floor(sec / 60);
    const s = Math.floor(sec % 60);
    return `${String(m).padStart(2,'0')}:${String(s).padStart(2,'0')}`;
}

function showToast(msg, error = false) {
    toastMsg.textContent = msg;
    toast.style.borderLeftColor = error ? '#ef4444' : '#10b981';
    toastIcon.style.color       = error ? '#ef4444' : '#10b981';
    toastIcon.className = error ? 'fas fa-exclamation-circle' : 'fas fa-check-circle';
    toast.classList.add('show');
    clearTimeout(toast._t);
    toast._t = setTimeout(() => toast.classList.remove('show'), 3200);
}

function showProgress(on, msg = 'Processing…') {
    progressText.textContent = msg;
    progressOverlay.classList.toggle('show', on);
}

function setStatus(active, label) {
    statusDot.classList.toggle('active', active);
    statusText.textContent = label;
}

/* ═══════════════════════════════════════════════
   CORE: UPDATE ALL TIME UI FROM selStart / selEnd
═══════════════════════════════════════════════ */
function updateUI() {
    // Clamp
    selStart = Math.max(0, Math.min(selStart, totalDuration));
    selEnd   = Math.max(selStart + 0.05, Math.min(selEnd, totalDuration));

    // Time boxes
    startDisplay.textContent    = fmt(selStart);
    endDisplay.textContent      = fmt(selEnd);
    durationDisplay.textContent = fmt(selEnd - selStart);

    // Handle labels
    leftLabel.textContent  = fmt(selStart);
    rightLabel.textContent = fmt(selEnd);

    // Waveform overlay
    updateOverlay();
}

function updateOverlay() {
    if (!totalDuration) return;

    const wRect = $('waveform').getBoundingClientRect();
    if (wRect.width <= 0) return;

    const leftPx  = (selStart / totalDuration) * wRect.width;
    const rightPx = (selEnd   / totalDuration) * wRect.width;

    selOverlay.style.display = 'block';
    selOverlay.style.left    = leftPx + 'px';
    selOverlay.style.width   = (rightPx - leftPx) + 'px';

    leftHandle.style.display = 'block';
    leftHandle.style.left    = leftPx + 'px';

    rightHandle.style.display = 'block';
    rightHandle.style.left    = rightPx + 'px';
}

/* ═══════════════════════════════════════════════
   WAVEFORM INIT
═══════════════════════════════════════════════ */
function initWaveform(url) {
    if (wavesurfer) { wavesurfer.destroy(); wavesurfer = null; }

    wavesurfer = WaveSurfer.create({
        container:     '#waveform',
        waveColor:     'rgba(124,58,237,0.45)',
        progressColor: 'rgba(124,58,237,0.85)',
        cursorColor:   'rgba(255,255,255,0.4)',
        cursorWidth:   1,
        height:        130,
        responsive:    true,
        normalize:     true,
        barWidth:      2,
        barGap:        1.5,
        barRadius:     2,
        interact:      false   // we handle mouse ourselves
    });

    wavesurfer.load(url);

    wavesurfer.on('ready', () => {
        totalDuration = wavesurfer.getDuration();
        selStart      = 0;
        selEnd        = totalDuration;
        totalDurSpan.textContent = fmt(totalDuration);
        updateUI();
        buildTicks();
        playhead.style.display = 'block';
    });

    wavesurfer.on('audioprocess', () => {
        updatePlayhead(wavesurfer.getCurrentTime());
    });
    wavesurfer.on('seek', () => {
        updatePlayhead(wavesurfer.getCurrentTime());
    });
}

function updatePlayhead(t) {
    if (!totalDuration) return;
    const wRect = $('waveform').getBoundingClientRect();
    const px = (t / totalDuration) * wRect.width;
    playhead.style.left = px + 'px';
}

function buildTicks() {
    const ticks = $('waveformTicks');
    ticks.innerHTML = '';
    const count = Math.min(10, Math.floor(totalDuration));
    for (let i = 0; i <= count; i++) {
        const t = (totalDuration / count) * i;
        const span = document.createElement('span');
        span.textContent = fmt(t);
        ticks.appendChild(span);
    }
}

/* ═══════════════════════════════════════════════
   WAVEFORM MOUSE / TOUCH — DRAG TO SELECT
═══════════════════════════════════════════════ */
function waveXToTime(clientX) {
    const rect = $('waveform').getBoundingClientRect();
    let x = clientX - rect.left;
    x = Math.max(0, Math.min(x, rect.width));
    return (x / rect.width) * totalDuration;
}

// Waveform container: drag to create new selection
waveformWrap.addEventListener('mousedown', e => {
    // Don't capture if clicking handles
    if (e.target === leftHandle || leftHandle.contains(e.target)) return;
    if (e.target === rightHandle || rightHandle.contains(e.target)) return;
    if (!totalDuration) return;

    isDraggingWave = true;
    dragWaveOriginTime = waveXToTime(e.clientX);
    selStart = dragWaveOriginTime;
    selEnd   = dragWaveOriginTime + 0.05;
    updateUI();
    e.preventDefault();
});

waveformWrap.addEventListener('touchstart', e => {
    if (e.target === leftHandle || leftHandle.contains(e.target)) return;
    if (e.target === rightHandle || rightHandle.contains(e.target)) return;
    if (!totalDuration || !e.touches[0]) return;

    isDraggingWave = true;
    dragWaveOriginTime = waveXToTime(e.touches[0].clientX);
    selStart = dragWaveOriginTime;
    selEnd   = dragWaveOriginTime + 0.05;
    updateUI();
    e.preventDefault();
}, { passive: false });

// Handle dragging
leftHandle.addEventListener('mousedown', e => {
    isDraggingLeft = true;
    e.preventDefault();
    e.stopPropagation();
});
leftHandle.addEventListener('touchstart', e => {
    isDraggingLeft = true;
    e.preventDefault();
    e.stopPropagation();
}, { passive: false });

rightHandle.addEventListener('mousedown', e => {
    isDraggingRight = true;
    e.preventDefault();
    e.stopPropagation();
});
rightHandle.addEventListener('touchstart', e => {
    isDraggingRight = true;
    e.preventDefault();
    e.stopPropagation();
}, { passive: false });

function onMove(clientX) {
    const t = waveXToTime(clientX);

    if (isDraggingLeft) {
        selStart = Math.max(0, Math.min(t, selEnd - 0.1));
        updateUI();
    } else if (isDraggingRight) {
        selEnd = Math.min(totalDuration, Math.max(t, selStart + 0.1));
        updateUI();
    } else if (isDraggingWave) {
        if (t > dragWaveOriginTime) {
            selStart = dragWaveOriginTime;
            selEnd   = Math.min(t, totalDuration);
        } else {
            selStart = Math.max(t, 0);
            selEnd   = dragWaveOriginTime;
        }
        updateUI();
    }
}

document.addEventListener('mousemove', e => {
    if (isDraggingLeft || isDraggingRight || isDraggingWave) onMove(e.clientX);
});
document.addEventListener('touchmove', e => {
    if ((isDraggingLeft || isDraggingRight || isDraggingWave) && e.touches[0]) {
        onMove(e.touches[0].clientX);
    }
}, { passive: false });

function stopDrag() {
    if (isDraggingWave && wavesurfer) {
        // Seek to start of selection after drag
        wavesurfer.seekTo(selStart / totalDuration);
        audioPlayer.currentTime = selStart;
    }
    isDraggingLeft  = false;
    isDraggingRight = false;
    isDraggingWave  = false;
    document.body.style.cursor = '';
}
document.addEventListener('mouseup',  stopDrag);
document.addEventListener('touchend', stopDrag);

// Resize: re-draw overlay
window.addEventListener('resize', () => { setTimeout(updateOverlay, 100); });

/* ═══════════════════════════════════════════════
   UPLOAD
═══════════════════════════════════════════════ */
function uploadFile(file) {
    if (!file) return;
    if (!(file.type === 'audio/mpeg' || file.name.toLowerCase().endsWith('.mp3'))) {
        showToast('Please select a valid MP3 file', true);
        return;
    }

    showProgress(true, 'Uploading file…');

    const formData = new FormData();
    formData.append('audioFile', file);

    const xhr = new XMLHttpRequest();
    xhr.open('POST', 'upload', true);

    xhr.onload = () => {
        if (xhr.status === 200) {
            try {
                const res = JSON.parse(xhr.responseText);
                if (res.success) {
                    currentFileId = res.fileId;
                    // Duration comes from server (AudioInfoService)
                    const serverDuration = parseFloat(res.duration) || 0;

                    // Read file locally for waveform + audio player
                    const reader = new FileReader();
                    reader.onload = e => {
                        audioObjectUrl = e.target.result;
                        audioPlayer.src = audioObjectUrl;

                        fileNameSpan.textContent = file.name;
                        fileSizeSpan.textContent = (file.size / (1024 * 1024)).toFixed(2) + ' MB';

                        uploadCard.style.display = 'none';
                        editorCard.style.display = 'block';
                        setStatus(true, file.name);

                        // Init wavesurfer — 'ready' event sets totalDuration & calls updateUI
                        initWaveform(audioObjectUrl);

                        // If server duration available, pre-set while waveform loads
                        if (serverDuration > 0) {
                            totalDuration = serverDuration;
                            selStart = 0;
                            selEnd   = serverDuration;
                            totalDurSpan.textContent = fmt(serverDuration);
                            updateUI();
                        }

                        showProgress(false);
                        showToast('File loaded — drag the waveform to select a region');
                    };
                    reader.readAsDataURL(file);
                } else {
                    showProgress(false);
                    showToast(res.message || 'Upload failed', true);
                }
            } catch(e) {
                showProgress(false);
                showToast('Error reading server response', true);
            }
        } else {
            showProgress(false);
            showToast('Upload failed. Please try again.', true);
        }
    };

    xhr.onerror = () => {
        showProgress(false);
        showToast('Network error — check your connection', true);
    };

    xhr.send(formData);
}

/* ═══════════════════════════════════════════════
   TRIM
═══════════════════════════════════════════════ */
function trimFile() {
    if (selStart >= selEnd) {
        showToast('Start time must be before end time', true);
        return;
    }
    if (!currentFileId) {
        showToast('No file loaded', true);
        return;
    }

    showProgress(true, 'Trimming audio…');

    const xhr = new XMLHttpRequest();
    xhr.open('POST', 'trim', true);
    xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');

    xhr.onload = () => {
        if (xhr.status === 200) {
            try {
                const res = JSON.parse(xhr.responseText);
                if (res.success) {
                    showProgress(false);
                    downloadRow.style.display = 'block';
                    showToast('Trimmed successfully! Ready to download.');
                } else {
                    showProgress(false);
                    showToast(res.message || 'Trim failed', true);
                }
            } catch(e) {
                showProgress(false);
                showToast('Error reading trim response', true);
            }
        } else {
            showProgress(false);
            showToast('Trim request failed', true);
        }
    };
    xhr.onerror = () => { showProgress(false); showToast('Network error during trim', true); };
    xhr.send(`start=${selStart}&end=${selEnd}`);
}

/* ═══════════════════════════════════════════════
   RESET / CLEAR / DOWNLOAD
═══════════════════════════════════════════════ */
function resetSelection() {
    selStart = 0;
    selEnd   = totalDuration;
    updateUI();
    if (wavesurfer) wavesurfer.seekTo(0);
    audioPlayer.currentTime = 0;
    downloadRow.style.display = 'none';
    showToast('Selection reset to full file');
}

function clearAll() {
    if (wavesurfer) { wavesurfer.destroy(); wavesurfer = null; }
    if (audioObjectUrl) { URL.revokeObjectURL(audioObjectUrl); audioObjectUrl = null; }

    const xhr = new XMLHttpRequest();
    xhr.open('POST', 'clear', true);
    xhr.send();

    uploadCard.style.display = 'block';
    editorCard.style.display = 'none';
    downloadRow.style.display = 'none';
    fileInput.value = '';
    totalDuration = 0; selStart = 0; selEnd = 0;
    setStatus(false, 'No file loaded');
    showToast('Session cleared');
}

function downloadFile() {
    window.location.href = 'download';
    showToast('Download started!');
}

/* ═══════════════════════════════════════════════
   BUTTON BINDINGS
═══════════════════════════════════════════════ */
$('trimBtn').addEventListener('click', trimFile);
$('resetBtn').addEventListener('click', resetSelection);
$('clearBtn').addEventListener('click', clearAll);
$('downloadBtn').addEventListener('click', downloadFile);

/* ═══════════════════════════════════════════════
   FILE INPUT BINDINGS
═══════════════════════════════════════════════ */
uploadArea.addEventListener('click', function(e) {
    if (e.target !== fileInput) fileInput.click();
});

// Prevent input click bubbling back to uploadArea (avoids double-trigger loop)
fileInput.addEventListener('click', e => e.stopPropagation());

fileInput.addEventListener('change', e => {
    if (e.target.files && e.target.files.length > 0) {
        const file = e.target.files[0];
        if (file.type === 'audio/mpeg' || file.name.toLowerCase().endsWith('.mp3')) {
            uploadFile(file);
        } else {
            showToast('Please select a valid MP3 file', true);
        }
    }
});

uploadArea.addEventListener('dragover', e => {
    e.preventDefault();
    uploadArea.classList.add('drag-over');
});
uploadArea.addEventListener('dragleave', e => {
    e.preventDefault();
    uploadArea.classList.remove('drag-over');
});
uploadArea.addEventListener('drop', e => {
    e.preventDefault();
    uploadArea.classList.remove('drag-over');
    if (e.dataTransfer.files && e.dataTransfer.files.length > 0) {
        uploadFile(e.dataTransfer.files[0]);
    }
});

/* ═══════════════════════════════════════════════
   SYNC: native <audio> timeupdate → playhead
═══════════════════════════════════════════════ */
audioPlayer.addEventListener('timeupdate', () => {
    if (totalDuration) updatePlayhead(audioPlayer.currentTime);
});

console.log('[MP3 Trimmer Pro] Initialized');
</script>
</body>
</html>
