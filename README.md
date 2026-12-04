# AudioTrimmer Pro

A professional web application for trimming MP3, AAC, M4A, WAV, FLAC, and OGG audio in one workspace, powered by FFmpeg.

## ✨ Features

- 📤 **Upload six audio formats** (up to 50MB)
- 🌊 **Preview a waveform** and select a region with handles or precise time controls
- ✂️ **Trim and download** while keeping the source format
- 🗑️ **Automatic temporary-file cleanup** after one hour
- 📱 **Responsive, accessible workspace** for desktop and mobile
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
```

## Publish the Docker image

The GitHub Actions workflow builds and tests the WAR, then builds and pushes
`bmmtechs/mp3trimmer` whenever code is pushed. It publishes the branch name and
commit SHA as tags, and publishes `latest` for the repository's default branch.
Git tags are also published as image tags. You can run the workflow manually
from the Actions tab as well.

Before the first run, create a Docker Hub access token with permission to push
images. In GitHub, open **Settings → Secrets and variables → Actions**, create a
repository secret named `DOCKERHUB_TOKEN`, and set its value to that token. The
workflow uses the Docker Hub account `bmmtechs` as the login username; the token
is never written into the repository.