#!/bin/bash

# YtDlp GUI Build Script
# This script builds the Tauri application into a distributable app

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Default values
BUILD_MODE="release"
TARGET=""

# Print usage
print_usage() {
    echo "Usage: ./build.sh [OPTIONS]"
    echo ""
    echo "Options:"
    echo "  -d, --debug       Build in debug mode (faster, larger binary)"
    echo "  -r, --release     Build in release mode (default, optimized)"
    echo "  -t, --target      Specify target platform (e.g., universal-apple-darwin)"
    echo "  -h, --help        Show this help message"
    echo ""
    echo "Examples:"
    echo "  ./build.sh                    # Build release version"
    echo "  ./build.sh --debug            # Build debug version"
    echo "  ./build.sh -t universal-apple-darwin  # Build universal macOS binary"
}

# Parse arguments
while [[ $# -gt 0 ]]; do
    case $1 in
        -d|--debug)
            BUILD_MODE="debug"
            shift
            ;;
        -r|--release)
            BUILD_MODE="release"
            shift
            ;;
        -t|--target)
            TARGET="$2"
            shift 2
            ;;
        -h|--help)
            print_usage
            exit 0
            ;;
        *)
            echo -e "${RED}Error: Unknown option $1${NC}"
            print_usage
            exit 1
            ;;
    esac
done

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}  YtDlp GUI Build Script${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# Check prerequisites
echo -e "${YELLOW}Checking prerequisites...${NC}"

if ! command -v cargo &> /dev/null; then
    echo -e "${RED}Error: Rust/Cargo is not installed${NC}"
    echo "Please install Rust from https://rustup.rs/"
    exit 1
fi

if ! command -v npm &> /dev/null; then
    echo -e "${RED}Error: npm is not installed${NC}"
    exit 1
fi

echo -e "${GREEN}✓ All prerequisites satisfied${NC}"
echo ""

# Install dependencies if needed
if [ ! -d "node_modules" ]; then
    echo -e "${YELLOW}Installing npm dependencies...${NC}"
    npm install
    echo ""
fi

# Build command
BUILD_CMD="npm run build"
if [ "$BUILD_MODE" = "debug" ]; then
    BUILD_CMD="npm run build:debug"
fi

if [ -n "$TARGET" ]; then
    BUILD_CMD="$BUILD_CMD -- --target $TARGET"
fi

# Build the application
echo -e "${YELLOW}Building application in ${BUILD_MODE} mode...${NC}"
echo -e "${BLUE}Command: ${BUILD_CMD}${NC}"
echo ""

eval $BUILD_CMD

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  Build Complete!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""

# Show output location
OUTPUT_DIR="src-tauri/target/${BUILD_MODE}/bundle"
echo -e "${BLUE}Build artifacts location:${NC}"
echo "  $OUTPUT_DIR"
echo ""

# Platform-specific instructions
if [[ "$OSTYPE" == "darwin"* ]]; then
    echo -e "${BLUE}macOS Bundles:${NC}"
    if [ -d "$OUTPUT_DIR/macos" ]; then
        echo "  App Bundle: $OUTPUT_DIR/macos/YtDlp GUI.app"
    fi
    if [ -d "$OUTPUT_DIR/dmg" ]; then
        echo "  DMG: $OUTPUT_DIR/dmg/YtDlp GUI_*.dmg"
    fi
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    echo -e "${BLUE}Linux Bundles:${NC}"
    if [ -d "$OUTPUT_DIR/deb" ]; then
        echo "  DEB: $OUTPUT_DIR/deb/*.deb"
    fi
    if [ -d "$OUTPUT_DIR/appimage" ]; then
        echo "  AppImage: $OUTPUT_DIR/appimage/*.AppImage"
    fi
elif [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "win32" ]]; then
    echo -e "${BLUE}Windows Bundles:${NC}"
    if [ -d "$OUTPUT_DIR/msi" ]; then
        echo "  MSI: $OUTPUT_DIR/msi/*.msi"
    fi
    if [ -d "$OUTPUT_DIR/nsis" ]; then
        echo "  NSIS Installer: $OUTPUT_DIR/nsis/*.exe"
    fi
fi

echo ""
echo -e "${GREEN}You can now run/install the application from the bundle directory!${NC}"