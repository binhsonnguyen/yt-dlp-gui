const { invoke } = window.__TAURI__.core;

let urlInput;
let generateBtn;
let terminalOutput;
let copyBtn;

function generateCommand() {
  const url = urlInput.value.trim();

  if (!url) {
    terminalOutput.textContent = "Error: Please enter a YouTube URL";
    return;
  }

  // Validate URL format (basic check)
  if (!url.includes('youtube.com') && !url.includes('youtu.be')) {
    terminalOutput.textContent = "Error: Please enter a valid YouTube URL";
    return;
  }

  // Generate basic yt-dlp command
  const command = `yt-dlp "${url}"`;
  terminalOutput.textContent = command;
}

async function copyToClipboard() {
  const text = terminalOutput.textContent.trim();

  if (!text || text.startsWith('Error:')) {
    return;
  }

  try {
    await navigator.clipboard.writeText(text);

    // Visual feedback
    const originalText = copyBtn.textContent;
    copyBtn.textContent = "Copied!";
    copyBtn.style.backgroundColor = "#22c55e";

    setTimeout(() => {
      copyBtn.textContent = originalText;
      copyBtn.style.backgroundColor = "";
    }, 2000);
  } catch (err) {
    console.error("Failed to copy:", err);
    copyBtn.textContent = "Failed";
    setTimeout(() => {
      copyBtn.textContent = "Copy";
    }, 2000);
  }
}

window.addEventListener("DOMContentLoaded", () => {
  urlInput = document.querySelector("#youtube-url");
  generateBtn = document.querySelector("#generate-btn");
  terminalOutput = document.querySelector("#terminal-output");
  copyBtn = document.querySelector("#copy-btn");

  // Event listeners
  generateBtn.addEventListener("click", generateCommand);
  copyBtn.addEventListener("click", copyToClipboard);

  // Allow Enter key to generate command
  urlInput.addEventListener("keypress", (e) => {
    if (e.key === "Enter") {
      generateCommand();
    }
  });

  // Initial message
  terminalOutput.textContent = "Enter a YouTube URL and click 'Generate Command' to get started";
});
