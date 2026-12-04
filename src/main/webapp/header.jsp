<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String siteContextPath = request.getContextPath();
%>
<header class="site-header">
    <div class="site-header-inner">
        <a class="site-brand" href="<%= siteContextPath %>/trimmer" aria-label="AudioTrimmer Pro home">
            <span class="site-brand-mark" aria-hidden="true"><i class="fas fa-scissors"></i></span>
            <span>AudioTrimmer <strong>Pro</strong></span>
        </a>
        <button class="site-menu-toggle" id="siteMenuToggle" type="button" aria-label="Open navigation" aria-expanded="false" aria-controls="siteNavigation">
            <i class="fas fa-bars" aria-hidden="true"></i>
        </button>
        <nav class="site-nav" id="siteNavigation" aria-label="Main navigation">
            <a href="<%= siteContextPath %>/trimmer">Home</a>
            <a href="<%= siteContextPath %>/trimmer#supported-formats">Formats</a>
            <a href="<%= siteContextPath %>/mp3-guide">Guides</a>
            <a href="<%= siteContextPath %>/faq">FAQ</a>
            <a href="<%= siteContextPath %>/about">About</a>
            <a class="site-nav-cta" href="<%= siteContextPath %>/trimmer#uploadPanel">Start trimming</a>
        </nav>
    </div>
</header>
<script>
    (function () {
        var toggle = document.getElementById('siteMenuToggle');
        var navigation = document.getElementById('siteNavigation');
        if (!toggle || !navigation) return;

        function closeMenu() {
            navigation.classList.remove('is-open');
            toggle.setAttribute('aria-expanded', 'false');
            toggle.setAttribute('aria-label', 'Open navigation');
            toggle.innerHTML = '<i class="fas fa-bars" aria-hidden="true"></i>';
        }

        toggle.addEventListener('click', function () {
            var isOpen = navigation.classList.toggle('is-open');
            toggle.setAttribute('aria-expanded', String(isOpen));
            toggle.setAttribute('aria-label', isOpen ? 'Close navigation' : 'Open navigation');
            toggle.innerHTML = isOpen
                ? '<i class="fas fa-xmark" aria-hidden="true"></i>'
                : '<i class="fas fa-bars" aria-hidden="true"></i>';
        });
        navigation.addEventListener('click', function (event) {
            if (event.target.closest('a')) closeMenu();
        });
        document.addEventListener('keydown', function (event) {
            if (event.key === 'Escape') closeMenu();
        });
    })();
</script>
