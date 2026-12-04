<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Contact Us - Audio Trimmer Pro</title>
    <meta name="description" content="Contact Audio Trimmer Pro for support, feedback, bug reports, or feature requests. We're here to help!">
    <meta name="keywords" content="contact, support, feedback, bug report, feature request">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Inter', sans-serif; background: linear-gradient(135deg, #0f172a 0%, #1e1b4b 100%); min-height: 100vh; color: #fff; }
        .main-container { max-width: 1000px; margin: 0 auto; padding: 2rem; }
        .page-header { text-align: center; margin-bottom: 2rem; }
        .page-header h1 { font-size: 2.5rem; font-weight: 800; background: linear-gradient(135deg, #fff, #a855f7); -webkit-background-clip: text; background-clip: text; color: transparent; margin-bottom: 1rem; }
        .contact-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 2rem; }
        .contact-card { background: rgba(255, 255, 255, 0.05); backdrop-filter: blur(20px); border-radius: 1.5rem; border: 1px solid rgba(255, 255, 255, 0.1); padding: 2rem; transition: transform 0.3s; }
        .contact-card:hover { transform: translateY(-3px); }
        .contact-card h2 { font-size: 1.3rem; margin-bottom: 1.5rem; display: flex; align-items: center; gap: 0.75rem; }
        .contact-card h2 i { color: #a855f7; }
        .contact-method { display: flex; align-items: center; gap: 1rem; margin-bottom: 1.5rem; padding: 1rem; background: rgba(255, 255, 255, 0.03); border-radius: 1rem; transition: all 0.3s; }
        .contact-method:hover { transform: translateX(5px); background: rgba(255, 255, 255, 0.05); }
        .contact-icon { width: 50px; height: 50px; background: rgba(168, 85, 247, 0.2); border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 1.5rem; color: #a855f7; }
        .contact-details h3 { font-size: 1rem; margin-bottom: 0.25rem; }
        .contact-details p { color: rgba(255, 255, 255, 0.6); font-size: 0.9rem; }
        .contact-details a { color: #a855f7; text-decoration: none; }
        .form-group { margin-bottom: 1.5rem; }
        .form-group label { display: block; margin-bottom: 0.5rem; font-size: 0.9rem; color: rgba(255, 255, 255, 0.7); }
        .form-group input, .form-group select, .form-group textarea { width: 100%; padding: 0.875rem; background: rgba(255, 255, 255, 0.05); border: 1px solid rgba(255, 255, 255, 0.2); border-radius: 0.75rem; color: #fff; font-family: inherit; transition: all 0.3s; }
        .form-group input:focus, .form-group select:focus, .form-group textarea:focus { outline: none; border-color: #a855f7; background: rgba(255, 255, 255, 0.1); }
        .form-group textarea { resize: vertical; min-height: 120px; }
        .btn-submit { width: 100%; padding: 1rem; background: linear-gradient(135deg, #a855f7, #ec4899); border: none; border-radius: 0.75rem; color: white; font-weight: 600; cursor: pointer; transition: all 0.3s; }
        .btn-submit:hover { transform: translateY(-2px); box-shadow: 0 10px 25px rgba(168, 85, 247, 0.4); }
        .note { font-size: 0.8rem; color: rgba(255, 255, 255, 0.5); text-align: center; margin-top: 1rem; }
        .faq-preview { margin-top: 2rem; }
        .faq-item { margin-bottom: 1rem; }
        .faq-question { padding: 1rem; background: rgba(255, 255, 255, 0.03); border-radius: 0.75rem; cursor: pointer; display: flex; justify-content: space-between; align-items: center; transition: background 0.3s; }
        .faq-question:hover { background: rgba(255, 255, 255, 0.05); }
        .faq-answer { padding: 0 1rem; max-height: 0; overflow: hidden; transition: max-height 0.3s ease; color: rgba(255, 255, 255, 0.6); line-height: 1.6; }
        .faq-answer.open { padding: 1rem; max-height: 200px; }
        @media (max-width: 768px) {
            .main-container { padding: 1rem; }
            .page-header h1 { font-size: 1.8rem; }
            .contact-grid { grid-template-columns: 1fr; }
        }
    </style>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/site-theme.css">
</head>
<body>
    <%@ include file="header.jsp" %>
    <div class="main-container">
        <div class="page-header">
            <h1>Contact Us</h1>
            <p>Have questions or feedback? We'd love to hear from you.</p>
        </div>

        <div class="contact-grid">
            <div class="contact-card">
                <h2><i class="fas fa-envelope"></i> Get in Touch</h2>
                <div class="contact-method">
                    <div class="contact-icon"><i class="fas fa-envelope"></i></div>
                    <div class="contact-details">
                        <h3>Email Support</h3>
                        <p><a href="mailto:support@audiotrimmerpro.com">support@audiotrimmerpro.com</a></p>
                        <p style="font-size: 0.8rem;">Response within 24-48 hours</p>
                    </div>
                </div>
                <div class="contact-method">
                    <div class="contact-icon"><i class="fas fa-bug"></i></div>
                    <div class="contact-details">
                        <h3>Report a Bug</h3>
                        <p><a href="mailto:bugs@audiotrimmerpro.com">bugs@audiotrimmerpro.com</a></p>
                        <p style="font-size: 0.8rem;">Include steps to reproduce</p>
                    </div>
                </div>
                <div class="contact-method">
                    <div class="contact-icon"><i class="fas fa-lightbulb"></i></div>
                    <div class="contact-details">
                        <h3>Feature Requests</h3>
                        <p><a href="mailto:feedback@audiotrimmerpro.com">feedback@audiotrimmerpro.com</a></p>
                        <p style="font-size: 0.8rem;">We value your suggestions</p>
                    </div>
                </div>
                <div class="contact-method">
                    <div class="contact-icon"><i class="fab fa-twitter"></i></div>
                    <div class="contact-details">
                        <h3>Twitter/X</h3>
                        <p><a href="#">@audiotrimmerpro</a></p>
                        <p style="font-size: 0.8rem;">Follow for updates</p>
                    </div>
                </div>
            </div>

            <div class="contact-card">
                <h2><i class="fas fa-paper-plane"></i> Send a Message</h2>
                <form id="contactForm" action="#" method="POST">
                    <div class="form-group">
                        <label for="name">Your Name</label>
                        <input type="text" id="name" name="name" placeholder="John Doe" required>
                    </div>
                    <div class="form-group">
                        <label for="email">Email Address</label>
                        <input type="email" id="email" name="email" placeholder="john@example.com" required>
                    </div>
                    <div class="form-group">
                        <label for="subject">Subject</label>
                        <select id="subject" name="subject">
                            <option value="general">General Inquiry</option>
                            <option value="bug">Bug Report</option>
                            <option value="feature">Feature Request</option>
                            <option value="feedback">Feedback</option>
                            <option value="other">Other</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="message">Message</label>
                        <textarea id="message" name="message" placeholder="Tell us how we can help..." required></textarea>
                    </div>
                    <button type="submit" class="btn-submit">
                        <i class="fas fa-paper-plane"></i> Send Message
                    </button>
                    <div class="note">
                        <i class="fas fa-lock"></i> Your information is kept confidential. We'll respond within 48 hours.
                    </div>
                </form>
            </div>
        </div>

        <div class="contact-card faq-preview">
            <h2><i class="fas fa-question-circle"></i> Frequently Asked Questions</h2>
            <div class="faq-item">
                <div class="faq-question" onclick="toggleFaq(this)">
                    <span>How long does trimming take?</span>
                    <i class="fas fa-chevron-down"></i>
                </div>
                <div class="faq-answer">
                    Most files are trimmed within 2-5 seconds. Larger files may take slightly longer.
                </div>
            </div>
            <div class="faq-item">
                <div class="faq-question" onclick="toggleFaq(this)">
                    <span>What formats do you support?</span>
                    <i class="fas fa-chevron-down"></i>
                </div>
                <div class="faq-answer">
                    We support MP3, AAC, WAV, FLAC, OGG, and M4A formats.
                </div>
            </div>
            <div class="faq-item">
                <div class="faq-question" onclick="toggleFaq(this)">
                    <span>Is my data secure?</span>
                    <i class="fas fa-chevron-down"></i>
                </div>
                <div class="faq-answer">
                    Yes! All files are automatically deleted after 1 hour. We don't store or share your data.
                </div>
            </div>
            <div style="text-align: center; margin-top: 1rem;">
                <a href="faq" style="color: #a855f7; text-decoration: none;">View all FAQs →</a>
            </div>
        </div>
    </div>

    <script>
        function toggleFaq(element) {
            const answer = element.nextElementSibling;
            const isOpen = answer.classList.contains('open');
            answer.classList.toggle('open');
            element.querySelector('.fa-chevron-down').style.transform = isOpen ? 'rotate(0deg)' : 'rotate(180deg)';
        }
        document.getElementById('contactForm')?.addEventListener('submit', function(e) {
            e.preventDefault();
            window.showAppMessage('Thank you for your message! We will get back to you soon.', 'success');
            this.reset();
        });
    </script>

    <%@ include file="footer.jsp" %>
</body>
</html>