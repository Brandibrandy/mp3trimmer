<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Terms of Service - Audio Trimmer Pro</title>
    <meta name="description" content="Audio Trimmer Pro Terms of Service - Please read these terms carefully before using our service.">
    <meta name="keywords" content="terms of service, terms and conditions, legal, audio trimming terms">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Inter', sans-serif; background: linear-gradient(135deg, #0f172a 0%, #1e1b4b 100%); min-height: 100vh; color: #fff; }
        .main-container { max-width: 900px; margin: 0 auto; padding: 2rem; }
        .page-header { text-align: center; margin-bottom: 2rem; }
        .page-header h1 { font-size: 2.5rem; font-weight: 800; background: linear-gradient(135deg, #fff, #a855f7); -webkit-background-clip: text; background-clip: text; color: transparent; margin-bottom: 1rem; }
        .last-updated { color: rgba(255, 255, 255, 0.5); font-size: 0.85rem; text-align: center; margin-bottom: 2rem; }
        .terms-card { background: rgba(255, 255, 255, 0.05); backdrop-filter: blur(20px); border-radius: 1.5rem; border: 1px solid rgba(255, 255, 255, 0.1); padding: 2rem; margin-bottom: 1.5rem; transition: transform 0.3s; }
        .terms-card:hover { transform: translateY(-2px); }
        .terms-card h2 { font-size: 1.3rem; margin-bottom: 1rem; display: flex; align-items: center; gap: 0.75rem; }
        .terms-card h2 i { color: #a855f7; }
        .terms-card p { line-height: 1.7; margin-bottom: 1rem; color: rgba(255, 255, 255, 0.8); }
        .terms-card ul { margin-left: 1.5rem; margin-bottom: 1rem; color: rgba(255, 255, 255, 0.8); }
        .terms-card li { margin-bottom: 0.5rem; line-height: 1.6; }
        .highlight { color: #a855f7; font-weight: 600; }
        .warning { background: rgba(239, 68, 68, 0.1); border-left: 3px solid #ef4444; padding: 1rem; border-radius: 0.5rem; margin: 1rem 0; }
        @media (max-width: 768px) {
            .main-container { padding: 1rem; }
            .page-header h1 { font-size: 1.8rem; }
            .terms-card { padding: 1.5rem; }
        }
    </style>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/site-theme.css">
</head>
<body>
    <%@ include file="header.jsp" %>
    <div class="main-container">
        <div class="page-header">
            <h1>Terms of Service</h1>
            <p>Please read these terms carefully before using our service.</p>
        </div>
        <div class="last-updated">Last Updated: March 31, 2024</div>

        <div class="terms-card">
            <h2><i class="fas fa-check-circle"></i> Acceptance of Terms</h2>
            <p>By accessing and using Audio Trimmer Pro, you agree to be bound by these Terms of Service. If you do not agree with any part of these terms, please do not use our service.</p>
        </div>

        <div class="terms-card">
            <h2><i class="fas fa-upload"></i> Use of Service</h2>
            <p>Audio Trimmer Pro provides a free online tool for trimming audio files. You agree to:</p>
            <ul>
                <li>Use the service only for lawful purposes</li>
                <li>Not upload files that violate copyright or intellectual property rights</li>
                <li>Not upload malicious content or files containing viruses</li>
                <li>Not attempt to bypass or disrupt the service's functionality</li>
            </ul>
        </div>

        <div class="terms-card">
            <h2><i class="fas fa-copyright"></i> Intellectual Property</h2>
            <p>You retain all ownership rights to your original audio files. You are responsible for ensuring you have the necessary rights to upload and trim any content.</p>
            <div class="warning">
                <i class="fas fa-exclamation-triangle"></i> We do not claim ownership of your files. All processed files are for your personal use.
            </div>
        </div>

        <div class="terms-card">
            <h2><i class="fas fa-trash-alt"></i> File Storage and Deletion</h2>
            <ul>
                <li>Uploaded files are stored temporarily for processing</li>
                <li>Files are automatically deleted after <span class="highlight">1 hour</span></li>
                <li>We do not backup or retain copies of your files</li>
                <li>You are responsible for downloading your trimmed files before they expire</li>
            </ul>
        </div>

        <div class="terms-card">
            <h2><i class="fas fa-ban"></i> Prohibited Content</h2>
            <p>You may not upload content that:</p>
            <ul>
                <li>Violates any applicable laws or regulations</li>
                <li>Infringes on third-party copyrights or trademarks</li>
                <li>Contains harmful or malicious code</li>
                <li>Is defamatory, obscene, or otherwise offensive</li>
            </ul>
        </div>

        <div class="terms-card">
            <h2><i class="fas fa-shield-alt"></i> Service Availability</h2>
            <p>We strive to maintain high availability, but do not guarantee uninterrupted service. We reserve the right to:</p>
            <ul>
                <li>Modify or discontinue any part of the service</li>
                <li>Perform maintenance that may temporarily affect availability</li>
                <li>Update these terms at any time with notice</li>
            </ul>
        </div>

        <div class="terms-card">
            <h2><i class="fas fa-gavel"></i> Limitation of Liability</h2>
            <p>Audio Trimmer Pro is provided "as is" without warranties of any kind. To the fullest extent permitted by law, we are not liable for:</p>
            <ul>
                <li>Any loss or corruption of data</li>
                <li>Indirect or consequential damages</li>
                <li>Issues arising from the use of trimmed files</li>
                <li>Technical failures beyond our control</li>
            </ul>
        </div>

        <div class="terms-card">
            <h2><i class="fas fa-envelope"></i> Contact Information</h2>
            <p>For questions about these Terms of Service, please contact us at <span class="highlight">legal@audiotrimmerpro.com</span> or through our <a href="contact" style="color: #a855f7;">Contact Page</a>.</p>
        </div>
    </div>

    <%@ include file="footer.jsp" %>
</body>
</html>