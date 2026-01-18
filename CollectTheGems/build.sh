#!/bin/bash
# Build script for CollectTheGems UE4 project
# Compiles the project using UnrealBuildTool

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}CollectTheGems - Build Script${NC}"
echo -e "${GREEN}========================================${NC}"

# Parse command line arguments
BUILD_CONFIG="Development"
BUILD_TARGET="CollectTheGems"
PLATFORM="Linux"

while [[ $# -gt 0 ]]; do
    case $1 in
        --config)
            BUILD_CONFIG="$2"
            shift 2
            ;;
        --shipping)
            BUILD_CONFIG="Shipping"
            shift
            ;;
        --debug)
            BUILD_CONFIG="Debug"
            shift
            ;;
        --clean)
            CLEAN_BUILD=true
            shift
            ;;
        *)
            echo -e "${RED}Unknown option: $1${NC}"
            exit 1
            ;;
    esac
done

# Detect UE4 installation path
if [ -z "$UE4_ROOT" ]; then
    POSSIBLE_PATHS=(
        "$HOME/UnrealEngine"
        "/opt/UnrealEngine"
        "/usr/local/UnrealEngine"
        "$HOME/UE_4.27"
        "/opt/UE_4.27"
    )

    for path in "${POSSIBLE_PATHS[@]}"; do
        if [ -f "$path/Engine/Binaries/Linux/UnrealBuildTool" ]; then
            UE4_ROOT="$path"
            break
        fi
    done

    if [ -z "$UE4_ROOT" ]; then
        echo -e "${RED}ERROR: Could not find UE4 installation!${NC}"
        echo -e "${YELLOW}Please set UE4_ROOT environment variable or run setup.sh first.${NC}"
        exit 1
    fi
fi

echo -e "${GREEN}Using UE4: $UE4_ROOT${NC}"

# Get project paths
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$SCRIPT_DIR"
PROJECT_FILE="$PROJECT_ROOT/CollectTheGems.uproject"

echo -e "${YELLOW}Configuration: $BUILD_CONFIG${NC}"
echo -e "${YELLOW}Platform: $PLATFORM${NC}"
echo -e "${YELLOW}Target: $BUILD_TARGET${NC}"

# Clean build if requested
if [ "$CLEAN_BUILD" = true ]; then
    echo -e "${YELLOW}Cleaning build...${NC}"
    rm -rf "$PROJECT_ROOT/Binaries"
    rm -rf "$PROJECT_ROOT/Intermediate"
    rm -rf "$PROJECT_ROOT/Saved/Logs"
fi

# Build the project
echo -e "${YELLOW}Building project...${NC}"

UBT="$UE4_ROOT/Engine/Binaries/DotNET/UnrealBuildTool.exe"
if [ ! -f "$UBT" ]; then
    UBT="$UE4_ROOT/Engine/Binaries/Linux/UnrealBuildTool"
fi

if [ ! -f "$UBT" ]; then
    echo -e "${RED}ERROR: UnrealBuildTool not found!${NC}"
    exit 1
fi

# Run UnrealBuildTool
if [[ "$UBT" == *.exe ]]; then
    # Use mono for .exe
    mono "$UBT" $BUILD_TARGET $PLATFORM $BUILD_CONFIG -project="$PROJECT_FILE" -progress
else
    # Direct execution for Linux binary
    "$UBT" $BUILD_TARGET $PLATFORM $BUILD_CONFIG -project="$PROJECT_FILE" -progress
fi

if [ $? -eq 0 ]; then
    echo -e "${GREEN}========================================${NC}"
    echo -e "${GREEN}✓ Build completed successfully!${NC}"
    echo -e "${GREEN}========================================${NC}"
    echo -e "${YELLOW}Binary location: $PROJECT_ROOT/Binaries/Linux/${NC}"
    echo -e "${YELLOW}Run ${GREEN}./run.sh${YELLOW} to launch the game${NC}"
else
    echo -e "${RED}========================================${NC}"
    echo -e "${RED}✗ Build failed!${NC}"
    echo -e "${RED}========================================${NC}"
    exit 1
fi
