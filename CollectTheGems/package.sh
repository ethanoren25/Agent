#!/bin/bash
# Package script for CollectTheGems UE4 project
# Cooks content and packages the game for distribution

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}CollectTheGems - Package Script${NC}"
echo -e "${GREEN}========================================${NC}"

# Parse command line arguments
BUILD_CONFIG="Development"
PLATFORM="Linux"
OUTPUT_DIR=""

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
        --output)
            OUTPUT_DIR="$2"
            shift 2
            ;;
        *)
            echo -e "${RED}Unknown option: $1${NC}"
            exit 1
            ;;
    esac
done

# Detect UE4 installation
if [ -z "$UE4_ROOT" ]; then
    POSSIBLE_PATHS=(
        "$HOME/UnrealEngine"
        "/opt/UnrealEngine"
        "/usr/local/UnrealEngine"
        "$HOME/UE_4.27"
        "/opt/UE_4.27"
    )

    for path in "${POSSIBLE_PATHS[@]}"; do
        if [ -f "$path/Engine/Build/BatchFiles/RunUAT.sh" ]; then
            UE4_ROOT="$path"
            break
        fi
    done

    if [ -z "$UE4_ROOT" ]; then
        echo -e "${RED}ERROR: Could not find UE4 installation!${NC}"
        echo -e "${YELLOW}Please set UE4_ROOT environment variable.${NC}"
        exit 1
    fi
fi

echo -e "${GREEN}Using UE4: $UE4_ROOT${NC}"

# Get project paths
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$SCRIPT_DIR"
PROJECT_FILE="$PROJECT_ROOT/CollectTheGems.uproject"

# Set default output directory
if [ -z "$OUTPUT_DIR" ]; then
    OUTPUT_DIR="$PROJECT_ROOT/Package"
fi

echo -e "${YELLOW}Configuration: $BUILD_CONFIG${NC}"
echo -e "${YELLOW}Platform: $PLATFORM${NC}"
echo -e "${YELLOW}Output: $OUTPUT_DIR${NC}"

# Create output directory
mkdir -p "$OUTPUT_DIR"

# Package the project using UAT (Unreal Automation Tool)
echo -e "${YELLOW}Packaging project...${NC}"
echo -e "${YELLOW}This may take a while...${NC}"

"$UE4_ROOT/Engine/Build/BatchFiles/RunUAT.sh" BuildCookRun \
    -project="$PROJECT_FILE" \
    -platform=$PLATFORM \
    -clientconfig=$BUILD_CONFIG \
    -serverconfig=$BUILD_CONFIG \
    -cook \
    -stage \
    -package \
    -build \
    -archive \
    -archivedirectory="$OUTPUT_DIR" \
    -noP4 \
    -utf8output

if [ $? -eq 0 ]; then
    echo -e "${GREEN}========================================${NC}"
    echo -e "${GREEN}✓ Packaging completed successfully!${NC}"
    echo -e "${GREEN}========================================${NC}"
    echo -e "${YELLOW}Package location: $OUTPUT_DIR${NC}"
else
    echo -e "${RED}========================================${NC}"
    echo -e "${RED}✗ Packaging failed!${NC}"
    echo -e "${RED}========================================${NC}"
    exit 1
fi
