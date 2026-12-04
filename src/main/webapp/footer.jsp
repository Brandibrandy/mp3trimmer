<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String siteFooterContextPath = request.getContextPath();
%>
<footer class="site-footer">
    <div class="site-footer-inner">
        <div class="site-footer-brand">
            <a class="site-brand" href="<%= siteFooterContextPath %>/trimmer">
                <span class="site-brand-mark" aria-hidden="true"><i class="fas fa-scissors"></i></span>
                <span>AudioTrimmer <strong>Pro</strong></span>
            </a>
            <p>Trim audio online in a clear, simple workspace. Supports MP3, AAC, M4A, WAV, FLAC, and OGG.</p>
        </div>
        <nav class="site-footer-links" aria-label="Audio format guides">
            <strong>Format guides</strong>
            <a href="<%= siteFooterContextPath %>/mp3-guide">MP3</a>
            <a href="<%= siteFooterContextPath %>/aac-guide">AAC</a>
            <a href="<%= siteFooterContextPath %>/m4a-guide">M4A</a>
            <a href="<%= siteFooterContextPath %>/wav-guide">WAV</a>
            <a href="<%= siteFooterContextPath %>/flac-guide">FLAC</a>
            <a href="<%= siteFooterContextPath %>/ogg-guide">OGG</a>
        </nav>
        <nav class="site-footer-links" aria-label="Site information">
            <strong>Information</strong>
            <a href="<%= siteFooterContextPath %>/about">About</a>
            <a href="<%= siteFooterContextPath %>/faq">FAQ</a>
            <a href="<%= siteFooterContextPath %>/contact">Contact</a>
            <a href="<%= siteFooterContextPath %>/privacy">Privacy</a>
            <a href="<%= siteFooterContextPath %>/terms">Terms</a>
        </nav>
    </div>
    <div class="site-footer-bottom">
        <span>&copy; <%= java.time.Year.now().getValue() %> AudioTrimmer Pro</span>
        <span>Files are temporary and automatically deleted after one hour.</span>
    </div>
</footer>

<div class="app-toast" id="appToast" hidden>
    <span class="app-toast-icon" id="appToastIcon" aria-hidden="true"></span>
    <span class="app-toast-copy">
        <strong id="appToastTitle"></strong>
        <span id="appToastMessage"></span>
    </span>
    <button class="app-toast-close" id="appToastClose" type="button" aria-label="Dismiss message">
        <i class="fas fa-xmark" aria-hidden="true"></i>
    </button>
</div>
<script>
    (function () {
        var toast = document.getElementById('appToast');
        var title = document.getElementById('appToastTitle');
        var message = document.getElementById('appToastMessage');
        var icon = document.getElementById('appToastIcon');
        var closeButton = document.getElementById('appToastClose');
        var autoHideTimer;
        var hideTimer;

        function hideMessage() {
            window.clearTimeout(autoHideTimer);
            toast.classList.remove('is-visible');
            hideTimer = window.setTimeout(function () {
                if (!toast.classList.contains('is-visible')) toast.hidden = true;
            }, 220);
        }

        window.showAppMessage = function (text, type) {
            var isError = type === 'error';
            window.clearTimeout(autoHideTimer);
            window.clearTimeout(hideTimer);
            toast.classList.toggle('is-error', isError);
            toast.setAttribute('role', isError ? 'alert' : 'status');
            toast.setAttribute('aria-live', isError ? 'assertive' : 'polite');
            title.textContent = isError ? 'Something needs attention' : 'All set';
            message.textContent = String(text || '');
            icon.innerHTML = isError
                ? '<i class="fas fa-circle-exclamation"></i>'
                : '<i class="fas fa-circle-check"></i>';
            toast.hidden = false;
            window.requestAnimationFrame(function () {
                toast.classList.add('is-visible');
            });
            autoHideTimer = window.setTimeout(hideMessage, 5600);
        };

        closeButton.addEventListener('click', hideMessage);
    })();
</script>
