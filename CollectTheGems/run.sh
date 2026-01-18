#!/bin/bash
# Run script for CollectTheGems UE4 project
# Launches the compiled game in standalone mode

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}CollectTheGems - Run Script${NC}"
echo -e "${GREEN}========================================${NC}"

# Parse command line arguments
MAP_NAME="MainLevel"
WINDOWED=""
RESOLUTION=""
ADDITIONAL_ARGS=""

while [[ $# -gt 0 ]]; do
    case $1 in
        --map)
            MAP_NAME="$2"
            shift 2
            ;;
        --windowed)
            WINDOWED="-windowed"
            shift
            ;;
        --resolution)
            RESOLUTION="-ResX=$2 -ResY=$3"
            shift 3
            ;;
        --fullscreen)
            WINDOWED="-fullscreen"
            shift
            ;;
        *)
            ADDITIONAL_ARGS="$ADDITIONAL_ARGS $1"
            shift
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
        if [ -d "$path/Engine" ]; then
            UE4_ROOT="$path"
            break
        fi
    done

    if [ -z "$UE4_ROOT" ]; then
        echo -e "${RED}ERROR: Could not find UE4 installation!${NC}"
        exit 1
    fi
fi

# Get project paths
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$SCRIPT_DIR"
PROJECT_FILE="$PROJECT_ROOT/CollectTheGems.uproject"

# Check if binary exists
BINARY="$PROJECT_ROOT/Binaries/Linux/CollectTheGems"
if [ ! -f "$BINARY" ]; then
    echo -e "${RED}ERROR: Game binary not found!${NC}"
    echo -e "${YELLOW}Please run ${GREEN}./build.sh${YELLOW} first to compile the project.${NC}"
    exit 1
fi

# Make binary executable
chmod +x "$BINARY"

echo -e "${GREEN}Launching CollectTheGems...${NC}"
echo -e "${YELLOW}Map: $MAP_NAME${NC}"

# Launch the game
"$BINARY" "/Game/Maps/$MAP_NAME" -game $WINDOWED $RESOLUTION $ADDITIONAL_ARGS

echo -e "${GREEN}Game closed.${NC}"
