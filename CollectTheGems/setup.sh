#!/bin/bash
# Setup script for CollectTheGems UE4 project
# This script generates project files and prepares the project for building

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}CollectTheGems - Setup Script${NC}"
echo -e "${GREEN}========================================${NC}"

# Detect UE4 installation path
if [ -z "$UE4_ROOT" ]; then
    # Common installation paths
    POSSIBLE_PATHS=(
        "$HOME/UnrealEngine"
        "/opt/UnrealEngine"
        "/usr/local/UnrealEngine"
        "$HOME/UE_4.27"
        "/opt/UE_4.27"
    )

    echo -e "${YELLOW}UE4_ROOT environment variable not set. Searching for UE4 installation...${NC}"

    for path in "${POSSIBLE_PATHS[@]}"; do
        if [ -f "$path/Engine/Build/BatchFiles/Linux/GenerateProjectFiles.sh" ]; then
            UE4_ROOT="$path"
            echo -e "${GREEN}Found UE4 at: $UE4_ROOT${NC}"
            break
        fi
    done

    if [ -z "$UE4_ROOT" ]; then
        echo -e "${RED}ERROR: Could not find UE4 installation!${NC}"
        echo -e "${YELLOW}Please set UE4_ROOT environment variable to your UE4 installation path.${NC}"
        echo -e "${YELLOW}Example: export UE4_ROOT=/path/to/UnrealEngine${NC}"
        exit 1
    fi
else
    echo -e "${GREEN}Using UE4_ROOT: $UE4_ROOT${NC}"
fi

# Verify UE4 installation
if [ ! -f "$UE4_ROOT/Engine/Build/BatchFiles/Linux/GenerateProjectFiles.sh" ]; then
    echo -e "${RED}ERROR: Invalid UE4 installation path!${NC}"
    echo -e "${RED}GenerateProjectFiles.sh not found at: $UE4_ROOT/Engine/Build/BatchFiles/Linux/${NC}"
    exit 1
fi

# Get the directory where this script is located
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$SCRIPT_DIR"
PROJECT_FILE="$PROJECT_ROOT/CollectTheGems.uproject"

echo -e "${YELLOW}Project directory: $PROJECT_ROOT${NC}"

# Check if .uproject file exists
if [ ! -f "$PROJECT_FILE" ]; then
    echo -e "${RED}ERROR: CollectTheGems.uproject not found!${NC}"
    exit 1
fi

echo -e "${GREEN}Found project file: $PROJECT_FILE${NC}"

# Generate project files
echo -e "${YELLOW}Generating project files...${NC}"
"$UE4_ROOT/Engine/Build/BatchFiles/Linux/GenerateProjectFiles.sh" -project="$PROJECT_FILE" -game -engine

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Project files generated successfully!${NC}"
else
    echo -e "${RED}ERROR: Failed to generate project files!${NC}"
    exit 1
fi

# Create Makefile symlink if it doesn't exist
if [ ! -f "$PROJECT_ROOT/Makefile" ]; then
    echo -e "${YELLOW}Creating Makefile symlink...${NC}"
    ln -s "$UE4_ROOT/Engine/Build/BatchFiles/Linux/Makefile" "$PROJECT_ROOT/Makefile"
fi

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}Setup completed successfully!${NC}"
echo -e "${GREEN}========================================${NC}"
echo -e "${YELLOW}Next steps:${NC}"
echo -e "  1. Run ${GREEN}./build.sh${NC} to compile the project"
echo -e "  2. Run ${GREEN}./run.sh${NC} to launch the game"
echo -e ""
