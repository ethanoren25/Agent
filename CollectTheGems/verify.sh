#!/bin/bash
# Verification script for CollectTheGems UE4 project
# Checks if all prerequisites and files are in place

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}CollectTheGems - Verification Script${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

ERRORS=0
WARNINGS=0

# Function to check and report
check_file() {
    if [ -f "$1" ]; then
        echo -e "${GREEN}✓${NC} Found: $1"
        return 0
    else
        echo -e "${RED}✗${NC} Missing: $1"
        ((ERRORS++))
        return 1
    fi
}

check_dir() {
    if [ -d "$1" ]; then
        echo -e "${GREEN}✓${NC} Found: $1"
        return 0
    else
        echo -e "${RED}✗${NC} Missing: $1"
        ((ERRORS++))
        return 1
    fi
}

check_executable() {
    if command -v "$1" &> /dev/null; then
        echo -e "${GREEN}✓${NC} Found: $1"
        return 0
    else
        echo -e "${YELLOW}⚠${NC} Not found: $1"
        ((WARNINGS++))
        return 1
    fi
}

# Get project root
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$SCRIPT_DIR"

echo -e "${BLUE}Checking UE4 Installation...${NC}"
echo ""

# Check for UE4_ROOT
if [ -z "$UE4_ROOT" ]; then
    echo -e "${YELLOW}⚠${NC} UE4_ROOT environment variable not set"
    echo -e "  ${YELLOW}Searching for UE4 installation...${NC}"

    POSSIBLE_PATHS=(
        "$HOME/UnrealEngine"
        "/opt/UnrealEngine"
        "/usr/local/UnrealEngine"
        "$HOME/UE_4.27"
        "/opt/UE_4.27"
    )

    FOUND=false
    for path in "${POSSIBLE_PATHS[@]}"; do
        if [ -d "$path/Engine" ]; then
            echo -e "${GREEN}✓${NC} Found UE4 at: $path"
            export UE4_ROOT="$path"
            FOUND=true
            break
        fi
    done

    if [ "$FOUND" = false ]; then
        echo -e "${RED}✗${NC} UE4 installation not found!"
        ((ERRORS++))
    fi
else
    echo -e "${GREEN}✓${NC} UE4_ROOT is set: $UE4_ROOT"
fi

if [ -n "$UE4_ROOT" ]; then
    check_file "$UE4_ROOT/Engine/Build/BatchFiles/Linux/GenerateProjectFiles.sh"
    check_file "$UE4_ROOT/Engine/Build/BatchFiles/RunUAT.sh"

    if [ -f "$UE4_ROOT/Engine/Binaries/Linux/UnrealBuildTool" ]; then
        check_file "$UE4_ROOT/Engine/Binaries/Linux/UnrealBuildTool"
    elif [ -f "$UE4_ROOT/Engine/Binaries/DotNET/UnrealBuildTool.exe" ]; then
        check_file "$UE4_ROOT/Engine/Binaries/DotNET/UnrealBuildTool.exe"
    else
        echo -e "${RED}✗${NC} UnrealBuildTool not found!"
        ((ERRORS++))
    fi
fi

echo ""
echo -e "${BLUE}Checking System Dependencies...${NC}"
echo ""

check_executable "clang"
check_executable "mono"
check_executable "cmake"
check_executable "make"

echo ""
echo -e "${BLUE}Checking Project Structure...${NC}"
echo ""

# Check project file
check_file "$PROJECT_ROOT/CollectTheGems.uproject"

# Check config files
check_dir "$PROJECT_ROOT/Config"
check_file "$PROJECT_ROOT/Config/DefaultEngine.ini"
check_file "$PROJECT_ROOT/Config/DefaultGame.ini"
check_file "$PROJECT_ROOT/Config/DefaultInput.ini"
check_file "$PROJECT_ROOT/Config/DefaultEditor.ini"

# Check source files
check_dir "$PROJECT_ROOT/Source"
check_file "$PROJECT_ROOT/Source/CollectTheGems.Target.cs"
check_file "$PROJECT_ROOT/Source/CollectTheGemsEditor.Target.cs"
check_file "$PROJECT_ROOT/Source/CollectTheGems/CollectTheGems.Build.cs"

# Check C++ source files
check_file "$PROJECT_ROOT/Source/CollectTheGems/CollectTheGems.h"
check_file "$PROJECT_ROOT/Source/CollectTheGems/CollectTheGems.cpp"
check_file "$PROJECT_ROOT/Source/CollectTheGems/Public/CollectTheGemsGameMode.h"
check_file "$PROJECT_ROOT/Source/CollectTheGems/Private/CollectTheGemsGameMode.cpp"
check_file "$PROJECT_ROOT/Source/CollectTheGems/Public/CollectTheGemsCharacter.h"
check_file "$PROJECT_ROOT/Source/CollectTheGems/Private/CollectTheGemsCharacter.cpp"
check_file "$PROJECT_ROOT/Source/CollectTheGems/Public/Collectible.h"
check_file "$PROJECT_ROOT/Source/CollectTheGems/Private/Collectible.cpp"
check_file "$PROJECT_ROOT/Source/CollectTheGems/Public/CollectTheGemsHUD.h"
check_file "$PROJECT_ROOT/Source/CollectTheGems/Private/CollectTheGemsHUD.cpp"

# Check build scripts
echo ""
echo -e "${BLUE}Checking Build Scripts...${NC}"
echo ""

check_file "$PROJECT_ROOT/setup.sh"
check_file "$PROJECT_ROOT/build.sh"
check_file "$PROJECT_ROOT/run.sh"
check_file "$PROJECT_ROOT/package.sh"

# Check if scripts are executable
for script in setup.sh build.sh run.sh package.sh; do
    if [ -x "$PROJECT_ROOT/$script" ]; then
        echo -e "${GREEN}✓${NC} Executable: $script"
    else
        echo -e "${YELLOW}⚠${NC} Not executable: $script (run: chmod +x $script)"
        ((WARNINGS++))
    fi
done

# Check build status
echo ""
echo -e "${BLUE}Checking Build Status...${NC}"
echo ""

if [ -d "$PROJECT_ROOT/Binaries/Linux" ]; then
    echo -e "${GREEN}✓${NC} Binaries directory exists"

    if [ -f "$PROJECT_ROOT/Binaries/Linux/CollectTheGems" ]; then
        echo -e "${GREEN}✓${NC} Game binary compiled"
    else
        echo -e "${YELLOW}⚠${NC} Game binary not found (run: ./build.sh)"
        ((WARNINGS++))
    fi
else
    echo -e "${YELLOW}⚠${NC} Project not built yet (run: ./setup.sh && ./build.sh)"
    ((WARNINGS++))
fi

# Summary
echo ""
echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}Verification Summary${NC}"
echo -e "${BLUE}========================================${NC}"

if [ $ERRORS -eq 0 ] && [ $WARNINGS -eq 0 ]; then
    echo -e "${GREEN}✓ All checks passed!${NC}"
    echo -e "${GREEN}Your project is ready to build and run.${NC}"
    echo ""
    echo -e "Next steps:"
    echo -e "  1. Run ${GREEN}./setup.sh${NC} to generate project files"
    echo -e "  2. Run ${GREEN}./build.sh${NC} to compile the project"
    echo -e "  3. Run ${GREEN}./run.sh${NC} to launch the game"
elif [ $ERRORS -eq 0 ]; then
    echo -e "${YELLOW}⚠ $WARNINGS warning(s) found${NC}"
    echo -e "${YELLOW}The project may work, but some optional components are missing.${NC}"
else
    echo -e "${RED}✗ $ERRORS error(s) found${NC}"
    if [ $WARNINGS -gt 0 ]; then
        echo -e "${YELLOW}⚠ $WARNINGS warning(s) found${NC}"
    fi
    echo -e "${RED}Please fix the errors before proceeding.${NC}"
fi

echo ""

exit $ERRORS
