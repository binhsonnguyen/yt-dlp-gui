# yt-dlp GUI

A graphical user interface for [yt-dlp](https://github.com/yt-dlp/yt-dlp), a feature-rich command-line tool for downloading videos from YouTube and other video platforms.

## About

This project provides a user-friendly GUI for generating yt-dlp commands. Instead of manually typing complex command-line arguments, users can:

- Input a YouTube URL through a clean interface
- Select video format options from a dropdown menu
- Generate the complete yt-dlp command automatically
- Copy the command to paste into their terminal

The app features a classic macOS Aqua-inspired design with glossy blue buttons, rounded corners, and clean typography.

## Features

### Current Features

- **YouTube URL Input**: Enter any YouTube video URL
- **Format Selection**: Choose from multiple video/audio format options:
  - Best (single file) - Default best quality
  - Best* (merge best video + audio) - Requires ffmpeg
  - Best video only
  - Best audio only
  - Best video* + audio / Best (with fallback)
  - Worst quality options
  - All formats separately
  - Merge all formats
- **Command Generation**: Automatically generates the proper yt-dlp command with selected options
- **Copy to Clipboard**: One-click copy button to paste command into terminal
- **Real-time Updates**: Command updates automatically when format selection changes
- **URL Validation**: Basic validation for YouTube URLs

### Design

- Classic macOS Aqua-inspired interface
- Lucida Grande typography
- Glossy blue gradient buttons
- Clean white background
- Subtle shadows and rounded corners
- Blue focus rings on inputs

## Tech Stack

- **Frontend**: Vanilla JavaScript, HTML, CSS
- **Backend**: Tauri (Rust)
- **CLI Tool**: yt-dlp

## Usage

1. Enter a YouTube URL in the input field
2. Select your desired format from the dropdown (default is "Best")
3. Click "Generate Command" or press Enter
4. The yt-dlp command will appear in the terminal viewer
5. Click "Copy" to copy the command to your clipboard
6. Paste and run the command in your terminal

**Note**: Format options marked with asterisk (*) require [ffmpeg](https://ffmpeg.org/) to be installed on your system for merging video and audio streams.

## Development

### Prerequisites

- [Node.js](https://nodejs.org/)
- [Rust](https://www.rust-lang.org/)
- [yt-dlp](https://github.com/yt-dlp/yt-dlp) installed on your system
- [ffmpeg](https://ffmpeg.org/) (optional, for format merging features)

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
