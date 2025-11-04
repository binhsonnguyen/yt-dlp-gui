# yt-dlp GUI

A graphical user interface for [yt-dlp](https://github.com/yt-dlp/yt-dlp), a feature-rich command-line tool for downloading videos from YouTube and other video platforms.

## About

This project provides a user-friendly GUI wrapper for yt-dlp, making it easier to download and manage video downloads without needing to use the command line.

## Tech Stack

- **Frontend**: Vanilla JavaScript, HTML, CSS
- **Backend**: Tauri (Rust)
- **CLI Tool**: yt-dlp

## Development

### Prerequisites

- [Node.js](https://nodejs.org/)
- [Rust](https://www.rust-lang.org/)
- [yt-dlp](https://github.com/yt-dlp/yt-dlp) installed on your system

### Recommended IDE Setup

- [VS Code](https://code.visualstudio.com/) + [Tauri](https://marketplace.visualstudio.com/items?itemName=tauri-apps.tauri-vscode) + [rust-analyzer](https://marketplace.visualstudio.com/items?itemName=rust-lang.rust-analyzer)

### Installation

```bash
npm install
```

### Running in Development

```bash
npm run tauri dev
```

### Building for Production

```bash
npm run tauri build
```
