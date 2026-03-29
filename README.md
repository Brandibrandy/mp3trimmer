# 🎵 MP3 Trimmer Web Application

A professional web application that allows users to trim MP3 files directly in the browser using FFmpeg backend processing.

## ✨ Features

- 📤 **Upload MP3 files** (up to 50MB)
- ⏱️ **Display audio duration** automatically
- ✂️ **Trim audio** with MM:SS time format
- 📥 **Download trimmed MP3** files
- 🗑️ **Auto-cleanup** after 1 hour
- 🎨 **Modern responsive UI** with animations
- ⚡ **AJAX-based** smooth user experience
- 🔒 **Session-based** file isolation

## 🚀 Quick Start

### Prerequisites

- **Java JDK 11+** - [Download](https://adoptium.net/)
- **Apache Maven** - [Download](https://maven.apache.org/download.cgi)
- **Apache Tomcat 9/10** - [Download](https://tomcat.apache.org/download-90.cgi)
- **FFmpeg** - [Download](https://ffmpeg.org/download.html)

### FFmpeg Installation

#### Windows
1. Download FFmpeg from [gyan.dev](https://www.gyan.dev/ffmpeg/builds/)
2. Extract to `C:\ffmpeg`
3. Add `C:\ffmpeg\bin` to system PATH
4. Verify: `ffmpeg -version`

#### macOS
```bash
brew install ffmpeg