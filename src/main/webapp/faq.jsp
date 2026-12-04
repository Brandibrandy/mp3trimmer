<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>FAQ - Audio Trimmer Pro | Frequently Asked Questions</title>
    <meta name="description" content="Frequently asked questions about Audio Trimmer Pro. Learn how to trim audio, supported formats, privacy, troubleshooting, and more.">
    <meta name="keywords" content="FAQ, audio trimming questions, help, support, troubleshooting, audio formats">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Inter', sans-serif; background: linear-gradient(135deg, #0f172a 0%, #1e1b4b 100%); min-height: 100vh; color: #fff; }
        .main-container { max-width: 900px; margin: 0 auto; padding: 2rem; }
        .page-header { text-align: center; margin-bottom: 2rem; }
        .page-header h1 { font-size: 2.5rem; font-weight: 800; background: linear-gradient(135deg, #fff, #a855f7); -webkit-background-clip: text; background-clip: text; color: transparent; margin-bottom: 1rem; }
        .search-bar { margin-bottom: 2rem; }
        .search-bar input { width: 100%; padding: 1rem; background: rgba(255, 255, 255, 0.05); border: 1px solid rgba(255, 255, 255, 0.2); border-radius: 1rem; color: #fff; font-size: 1rem; transition: all 0.3s; }
        .search-bar input:focus { outline: none; border-color: #a855f7; background: rgba(255, 255, 255, 0.1); }
        .search-bar input::placeholder { color: rgba(255, 255, 255, 0.5); }
        .faq-categories { display: flex; gap: 0.5rem; flex-wrap: wrap; margin-bottom: 2rem; justify-content: center; }
        .category-btn { padding: 0.5rem 1.25rem; background: rgba(255, 255, 255, 0.05); border: 1px solid rgba(255, 255, 255, 0.2); border-radius: 2rem; cursor: pointer; transition: all 0.3s; font-size: 0.85rem; }
        .category-btn:hover, .category-btn.active { background: linear-gradient(135deg, #a855f7, #ec4899); border-color: transparent; }
        .faq-card { background: rgba(255, 255, 255, 0.05); backdrop-filter: blur(20px); border-radius: 1rem; border: 1px solid rgba(255, 255, 255, 0.1); margin-bottom: 1rem; overflow: hidden; transition: transform 0.3s; }
        .faq-card:hover { transform: translateX(5px); }
        .faq-question { padding: 1.25rem; cursor: pointer; display: flex; justify-content: space-between; align-items: center; transition: background 0.3s; }
        .faq-question:hover { background: rgba(255, 255, 255, 0.03); }
        .faq-question h3 { font-size: 1rem; font-weight: 500; flex: 1; }
        .faq-question i { color: #a855f7; transition: transform 0.3s; }
        .faq-answer { padding: 0 1.25rem; max-height: 0; overflow: hidden; transition: max-height 0.3s ease; color: rgba(255, 255, 255, 0.7); line-height: 1.7; border-top: 1px solid transparent; }
        .faq-answer.open { padding: 1.25rem; max-height: 500px; border-top-color: rgba(255, 255, 255, 0.1); }
        .faq-answer ul { margin-left: 1.5rem; margin-top: 0.5rem; }
        .faq-answer li { margin-bottom: 0.5rem; }
        .highlight { color: #a855f7; }
        .no-results { text-align: center; padding: 3rem; color: rgba(255, 255, 255, 0.5); }
        @media (max-width: 768px) {
            .main-container { padding: 1rem; }
            .page-header h1 { font-size: 1.8rem; }
            .faq-question h3 { font-size: 0.9rem; }
        }
    </style>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/site-theme.css">
</head>
<body>
    <%@ include file="header.jsp" %>
    <div class="main-container">
        <div class="page-header">
            <h1>Frequently Asked Questions</h1>
            <p>Find answers to common questions about Audio Trimmer Pro</p>
        </div>

        <div class="search-bar">
            <input type="text" id="searchInput" placeholder="🔍 Search FAQs... (e.g., format, trim, delete)">
        </div>

        <div class="faq-categories">
            <button class="category-btn active" data-category="all">All</button>
            <button class="category-btn" data-category="getting-started">Getting Started</button>
            <button class="category-btn" data-category="formats">Formats</button>
            <button class="category-btn" data-category="privacy">Privacy & Security</button>
            <button class="category-btn" data-category="technical">Technical</button>
            <button class="category-btn" data-category="troubleshooting">Troubleshooting</button>
        </div>

        <div id="faqContainer">
            <div class="faq-card" data-category="getting-started">
                <div class="faq-question" onclick="toggleFaq(this)">
                    <h3>How do I trim an audio file?</h3>
                    <i class="fas fa-chevron-down"></i>
                </div>
                <div class="faq-answer">
                    <p>Trimming is easy! Just follow these steps:</p>
                    <ul>
                        <li>Click or drag your audio file to the upload area</li>
                        <li>Wait for the waveform to load</li>
                        <li>Click on the waveform to set start point, or drag the pink handles</li>
                        <li>Click "Trim Selected Region" button</li>
                        <li>Download your trimmed file</li>
                    </ul>
                </div>
            </div>

            <div class="faq-card" data-category="getting-started">
                <div class="faq-question" onclick="toggleFaq(this)">
                    <h3>What's the maximum file size?</h3>
                    <i class="fas fa-chevron-down"></i>
                </div>
                <div class="faq-answer">
                    <p>The maximum file size is <span class="highlight">50MB</span>. This ensures fast processing and optimal performance.</p>
                </div>
            </div>

            <div class="faq-card" data-category="formats">
                <div class="faq-question" onclick="toggleFaq(this)">
                    <h3>What audio formats do you support?</h3>
                    <i class="fas fa-chevron-down"></i>
                </div>
                <div class="faq-answer">
                    <p>We support <span class="highlight">6 popular formats</span>:</p>
                    <ul>
                        <li><strong>MP3</strong> - Most common format</li>
                        <li><strong>AAC/M4A</strong> - Apple Music, iTunes</li>
                        <li><strong>WAV</strong> - Uncompressed studio quality</li>
                        <li><strong>FLAC</strong> - Lossless compression</li>
                        <li><strong>OGG</strong> - Open source format</li>
                    </ul>
                </div>
            </div>

            <div class="faq-card" data-category="privacy">
                <div class="faq-question" onclick="toggleFaq(this)">
                    <h3>Are my files secure?</h3>
                    <i class="fas fa-chevron-down"></i>
                </div>
                <div class="faq-answer">
                    <p>Absolutely! Your privacy is our priority:</p>
                    <ul>
                        <li>Files are <span class="highlight">automatically deleted after 1 hour</span></li>
                        <li>No permanent storage of your files</li>
                        <li>HTTPS encryption for all transfers</li>
                        <li>No tracking cookies or analytics</li>
                    </ul>
                </div>
            </div>

            <div class="faq-card" data-category="technical">
                <div class="faq-question" onclick="toggleFaq(this)">
                    <h3>How accurate is the trimming?</h3>
                    <i class="fas fa-chevron-down"></i>
                </div>
                <div class="faq-answer">
                    <p>Very accurate! Our tool uses <span class="highlight">FFmpeg</span>, the industry-standard multimedia framework, ensuring frame-perfect trimming with no quality loss.</p>
                </div>
            </div>

            <div class="faq-card" data-category="troubleshooting">
                <div class="faq-question" onclick="toggleFaq(this)">
                    <h3>Why isn't my file uploading?</h3>
                    <i class="fas fa-chevron-down"></i>
                </div>
                <div class="faq-answer">
                    <p>Common reasons:</p>
                    <ul>
                        <li>File is larger than <span class="highlight">50MB</span></li>
                        <li>File format is not supported</li>
                        <li>File is corrupted</li>
                        <li>Check your internet connection</li>
                    </ul>
                </div>
            </div>

            <div class="faq-card" data-category="troubleshooting">
                <div class="faq-question" onclick="toggleFaq(this)">
                    <h3>Trim failed. What should I do?</h3>
                    <i class="fas fa-chevron-down"></i>
                </div>
                <div class="faq-answer">
                    <p>If trimming fails, try these steps:</p>
                    <ul>
                        <li>Ensure start time is less than end time</li>
                        <li>Make sure the file is a valid audio file</li>
                        <li>Try resetting the selection</li>
                        <li>Refresh the page and try again</li>
                        <li>Contact support if issue persists</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>

    <script>
        function toggleFaq(element) {
            const answer = element.nextElementSibling;
            const isOpen = answer.classList.contains('open');
            const icon = element.querySelector('.fa-chevron-down');
            answer.classList.toggle('open');
            icon.style.transform = isOpen ? 'rotate(0deg)' : 'rotate(180deg)';
        }

        const categoryBtns = document.querySelectorAll('.category-btn');
        const faqCards = document.querySelectorAll('.faq-card');

        categoryBtns.forEach(btn => {
            btn.addEventListener('click', () => {
                categoryBtns.forEach(b => b.classList.remove('active'));
                btn.classList.add('active');
                const category = btn.dataset.category;
                faqCards.forEach(card => {
                    if (category === 'all' || card.dataset.category === category) {
                        card.style.display = 'block';
                    } else {
                        card.style.display = 'none';
                    }
                });
            });
        });

        const searchInput = document.getElementById('searchInput');
        searchInput.addEventListener('input', (e) => {
            const searchTerm = e.target.value.toLowerCase();
            faqCards.forEach(card => {
                const question = card.querySelector('.faq-question h3').textContent.toLowerCase();
                const answer = card.querySelector('.faq-answer').textContent.toLowerCase();
                if (question.includes(searchTerm) || answer.includes(searchTerm)) {
                    card.style.display = 'block';
                } else {
                    card.style.display = 'none';
                }
            });
        });
    </script>

    <%@ include file="footer.jsp" %>
</body>
</html>