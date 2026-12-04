<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Privacy Policy - Audio Trimmer Pro</title>
    <meta name="description" content="Audio Trimmer Pro Privacy Policy - Learn how we protect your data. Files auto-delete after 1 hour. No tracking, no permanent storage.">
    <meta name="keywords" content="privacy policy, data security, audio privacy, file deletion">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Inter', sans-serif; background: linear-gradient(135deg, #0f172a 0%, #1e1b4b 100%); min-height: 100vh; color: #fff; }
        .main-container { max-width: 900px; margin: 0 auto; padding: 2rem; }
        .page-header { text-align: center; margin-bottom: 2rem; }
        .page-header h1 { font-size: 2.5rem; font-weight: 800; background: linear-gradient(135deg, #fff, #a855f7); -webkit-background-clip: text; background-clip: text; color: transparent; margin-bottom: 1rem; }
        .last-updated { color: rgba(255, 255, 255, 0.5); font-size: 0.85rem; text-align: center; margin-bottom: 2rem; }
        .policy-card { background: rgba(255, 255, 255, 0.05); backdrop-filter: blur(20px); border-radius: 1.5rem; border: 1px solid rgba(255, 255, 255, 0.1); overflow: hidden; margin-bottom: 1rem; }
        .policy-header { padding: 1.25rem 1.5rem; background: rgba(0, 0, 0, 0.3); border-bottom: 1px solid rgba(255, 255, 255, 0.1); cursor: pointer; display: flex; justify-content: space-between; align-items: center; transition: background 0.3s; }
        .policy-header:hover { background: rgba(0, 0, 0, 0.4); }
        .policy-header h2 { font-size: 1.2rem; display: flex; align-items: center; gap: 0.75rem; }
        .policy-header i { color: #a855f7; transition: transform 0.3s; }
        .policy-header .chevron { transition: transform 0.3s; }
        .policy-header.active .chevron { transform: rotate(180deg); }
        .policy-body { padding: 0 1.5rem; max-height: 0; overflow: hidden; transition: max-height 0.3s ease-out; }
        .policy-body.open { padding: 1.5rem; max-height: 2000px; }
        .policy-body p { margin-bottom: 1rem; line-height: 1.7; color: rgba(255, 255, 255, 0.8); }
        .policy-body ul { margin-left: 1.5rem; margin-bottom: 1rem; color: rgba(255, 255, 255, 0.8); }
        .policy-body li { margin-bottom: 0.5rem; line-height: 1.6; }
        .highlight { color: #a855f7; font-weight: 600; }
        @media (max-width: 768px) {
            .main-container { padding: 1rem; }
            .page-header h1 { font-size: 1.8rem; }
            .policy-header h2 { font-size: 1rem; }
            .policy-body.open { padding: 1rem; }
        }
    </style>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/site-theme.css">
</head>
<body>
    <%@ include file="header.jsp" %>
    <div class="main-container">
        <div class="page-header">
            <h1>Privacy Policy</h1>
            <p>Your privacy matters. Here's how we protect your data.</p>
        </div>
        <div class="last-updated">Last Updated: March 31, 2024</div>

        <div class="policy-card">
            <div class="policy-header" onclick="togglePolicy(this)">
                <h2><i class="fas fa-database"></i> Data Collection</h2>
                <i class="fas fa-chevron-down chevron"></i>
            </div>
            <div class="policy-body">
                <p><span class="highlight">We collect minimal data:</span> Only the audio file you upload for trimming. We do not collect any personal information like names, emails, or IP addresses for analytics.</p>
                <ul>
                    <li>Audio files are uploaded temporarily for processing</li>
                    <li>No permanent storage of your files</li>
                    <li>No tracking cookies or analytics scripts</li>
                </ul>
            </div>
        </div>

        <div class="policy-card">
            <div class="policy-header" onclick="togglePolicy(this)">
                <h2><i class="fas fa-trash-alt"></i> Data Retention</h2>
                <i class="fas fa-chevron-down chevron"></i>
            </div>
            <div class="policy-body">
                <p>Your files are automatically deleted from our servers after <span class="highlight">1 hour</span> of upload. The deletion process includes:</p>
                <ul>
                    <li>Automatic cleanup of uploaded original files</li>
                    <li>Automatic deletion of trimmed output files</li>
                    <li>Session data removal after inactivity</li>
                </ul>
                <p>We do not backup or archive any user files.</p>
            </div>
        </div>

        <div class="policy-card">
            <div class="policy-header" onclick="togglePolicy(this)">
                <h2><i class="fas fa-shield-alt"></i> Data Security</h2>
                <i class="fas fa-chevron-down chevron"></i>
            </div>
            <div class="policy-body">
                <p>We implement industry-standard security measures:</p>
                <ul>
                    <li>HTTPS encryption for all data transmission</li>
                    <li>Secure session management</li>
                    <li>Files stored in isolated temporary directories</li>
                    <li>Regular security updates and patches</li>
                </ul>
                <p>Your files are never shared with third parties.</p>
            </div>
        </div>

        <div class="policy-card">
            <div class="policy-header" onclick="togglePolicy(this)">
                <h2><i class="fas fa-cookie"></i> Cookies & Tracking</h2>
                <i class="fas fa-chevron-down chevron"></i>
            </div>
            <div class="policy-body">
                <p><span class="highlight">We do not use tracking cookies.</span> Only essential session cookies are used to maintain your active trimming session. These are automatically deleted when you close your browser.</p>
                <ul>
                    <li>No analytics cookies</li>
                    <li>No advertising cookies</li>
                    <li>No third-party tracking</li>
                </ul>
            </div>
        </div>

        <div class="policy-card">
            <div class="policy-header" onclick="togglePolicy(this)">
                <h2><i class="fas fa-users"></i> Third-Party Services</h2>
                <i class="fas fa-chevron-down chevron"></i>
            </div>
            <div class="policy-body">
                <p>We use the following services to power our tool:</p>
                <ul>
                    <li><span class="highlight">FFmpeg</span> - Open-source multimedia framework for audio processing</li>
                    <li><span class="highlight">WaveSurfer.js</span> - Audio waveform visualization library</li>
                    <li><span class="highlight">Google Fonts</span> - For typography (no tracking)</li>
                    <li><span class="highlight">Font Awesome</span> - For icons (no tracking)</li>
                </ul>
                <p>None of these services collect or store your audio files.</p>
            </div>
        </div>

        <div class="policy-card">
            <div class="policy-header" onclick="togglePolicy(this)">
                <h2><i class="fas fa-gavel"></i> Your Rights</h2>
                <i class="fas fa-chevron-down chevron"></i>
            </div>
            <div class="policy-body">
                <p>You have the right to:</p>
                <ul>
                    <li>Request deletion of your uploaded files (they auto-delete within 1 hour)</li>
                    <li>Contact us with privacy concerns</li>
                    <li>Use the tool without creating an account</li>
                </ul>
                <p>Since we don't collect personal data, there's nothing to access or delete beyond your audio files.</p>
            </div>
        </div>

        <div class="policy-card">
            <div class="policy-header" onclick="togglePolicy(this)">
                <h2><i class="fas fa-envelope"></i> Contact Us</h2>
                <i class="fas fa-chevron-down chevron"></i>
            </div>
            <div class="policy-body">
                <p>If you have questions about this privacy policy, please contact us:</p>
                <ul>
                    <li>Email: privacy@audiotrimmerpro.com</li>
                    <li>Through our <a href="contact" style="color: #a855f7;">Contact Page</a></li>
                </ul>
            </div>
        </div>
    </div>

    <script>
        function togglePolicy(header) {
            const body = header.nextElementSibling;
            const isOpen = body.classList.contains('open');
            document.querySelectorAll('.policy-body').forEach(section => {
                if (section !== body) {
                    section.classList.remove('open');
                    section.previousElementSibling.classList.remove('active');
                }
            });
            if (!isOpen) {
                body.classList.add('open');
                header.classList.add('active');
            } else {
                body.classList.remove('open');
                header.classList.remove('active');
            }
        }
        const firstHeader = document.querySelector('.policy-header');
        if (firstHeader) setTimeout(() => togglePolicy(firstHeader), 100);
    </script>

    <%@ include file="footer.jsp" %>
</body>
</html>