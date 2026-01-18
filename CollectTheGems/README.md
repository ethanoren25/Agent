# Collect The Gems

A third-person collection game built with Unreal Engine 4.27, designed for complete command-line automation.

## Overview

**Collect The Gems** is a simple but complete UE4 C++ game where players control a third-person character to collect gems scattered throughout the level. The project demonstrates:

- Full UE4 C++ game architecture
- Command-line build automation
- Third-person character controller
- Collectible system with overlap detection
- HUD rendering with game state display
- Win condition and level restart mechanics

## Game Features

- **Third-Person Camera**: Smooth camera following the player character
- **Character Movement**: WASD movement with mouse-look camera control
- **Jump Mechanic**: Space bar to jump
- **Collectible System**: 10 rotating and floating gems to collect
- **Score Tracking**: Real-time HUD showing collected/total gems
- **Win Condition**: Automatic level restart after collecting all gems
- **Auto-Collection**: Walk into gems to collect them automatically

## Prerequisites

### Required Software

1. **Unreal Engine 4.27**
   - Download from: [Epic Games Launcher](https://www.epicgames.com/store/en-US/download)
   - Or build from source: [UE4 GitHub](https://github.com/EpicGames/UnrealEngine) (requires Epic Games account)

2. **C++ Compiler** (Linux)
   - Clang 10.0.1 or newer (recommended)
   - GCC 9.3 or newer (alternative)
   ```bash
   sudo apt-get install build-essential clang
   ```

3. **Development Libraries** (Linux)
   - Install required dependencies:
   ```bash
   sudo apt-get install mono-complete mono-devel mono-xbuild \
       libmono-system-data-datasetextensions4.0-cil \
       libmono-system-web-extensions4.0-cil \
       libmono-system-management4.0-cil \
       libmono-system-xml-linq4.0-cil \
       cmake dos2unix clang xdg-user-dirs
   ```

### Environment Setup

Set the `UE4_ROOT` environment variable to your UE4 installation path:

```bash
# For compiled UE4 from source
export UE4_ROOT="$HOME/UnrealEngine"

# For Epic Games Launcher installation (adjust version as needed)
export UE4_ROOT="$HOME/UE_4.27"

# Or system-wide installation
export UE4_ROOT="/opt/UnrealEngine"
```

Add this to your `~/.bashrc` or `~/.profile` to make it permanent.

## Project Structure

```
CollectTheGems/
├── Config/                          # Configuration files
│   ├── DefaultEngine.ini            # Engine settings
│   ├── DefaultGame.ini              # Game settings
│   ├── DefaultInput.ini             # Input bindings
│   └── DefaultEditor.ini            # Editor settings
├── Content/                         # Game content (assets, maps, blueprints)
│   ├── Maps/                        # Level maps
│   ├── Blueprints/                  # Blueprint assets
│   └── UI/                          # UI widgets
├── Source/                          # C++ source code
│   ├── CollectTheGems/              # Main game module
│   │   ├── Public/                  # Public headers
│   │   │   ├── CollectTheGemsGameMode.h
│   │   │   ├── CollectTheGemsCharacter.h
│   │   │   ├── Collectible.h
│   │   │   └── CollectTheGemsHUD.h
│   │   ├── Private/                 # Implementation files
│   │   │   ├── CollectTheGemsGameMode.cpp
│   │   │   ├── CollectTheGemsCharacter.cpp
│   │   │   ├── Collectible.cpp
│   │   │   └── CollectTheGemsHUD.cpp
│   │   ├── CollectTheGems.h         # Module header
│   │   ├── CollectTheGems.cpp       # Module implementation
│   │   └── CollectTheGems.Build.cs  # Build configuration
│   ├── CollectTheGems.Target.cs     # Game build target
│   └── CollectTheGemsEditor.Target.cs # Editor build target
├── CollectTheGems.uproject          # Project file
├── setup.sh                         # Initial setup script
├── build.sh                         # Build script
├── run.sh                           # Run script
├── package.sh                       # Package script
└── README.md                        # This file
```

## Building the Project

### Step 1: Initial Setup

Run the setup script to generate project files:

```bash
cd CollectTheGems
./setup.sh
```

This script will:
- Detect your UE4 installation
- Generate project files (Makefiles, IDE projects)
- Create necessary symlinks

### Step 2: Build

Compile the project using the build script:

```bash
./build.sh
```

**Build Options:**

```bash
# Development build (default)
./build.sh

# Shipping build (optimized, no debug symbols)
./build.sh --shipping

# Debug build (full debug symbols)
./build.sh --debug

# Clean build (removes previous build artifacts)
./build.sh --clean

# Custom configuration
./build.sh --config DebugGame
```

The compiled binary will be located at: `Binaries/Linux/CollectTheGems`

### Step 3: Run

Launch the game:

```bash
./run.sh
```

**Run Options:**

```bash
# Windowed mode
./run.sh --windowed

# Fullscreen mode
./run.sh --fullscreen

# Custom resolution
./run.sh --resolution 1920 1080

# Load a specific map
./run.sh --map MainLevel
```

## Packaging for Distribution

To create a distributable package:

```bash
./package.sh
```

**Package Options:**

```bash
# Development package (default)
./package.sh

# Shipping package (optimized for distribution)
./package.sh --shipping

# Custom output directory
./package.sh --output /path/to/output

# Combined example
./package.sh --shipping --output ~/GameBuilds
```

The packaged game will be in the `Package/` directory (or your specified output directory).

## Command-Line Workflow

Complete workflow from scratch:

```bash
# 1. Clone/navigate to project
cd CollectTheGems

# 2. Set UE4 path (if not in environment)
export UE4_ROOT="$HOME/UnrealEngine"

# 3. Generate project files
./setup.sh

# 4. Build the project
./build.sh

# 5. Run the game
./run.sh --windowed

# 6. (Optional) Package for distribution
./package.sh --shipping
```

## C++ Classes Overview

### ACollectTheGemsGameMode

**Location:** `Source/CollectTheGems/Public/CollectTheGemsGameMode.h`

The main game mode class that manages:
- Tracking collected gems vs total gems
- Win condition detection
- Level restart after winning
- Game state management

**Key Methods:**
- `OnCollectibleCollected()` - Called when a gem is collected
- `GetCollectedCount()` - Returns number of collected gems
- `GetTotalCollectibles()` - Returns total gems in level
- `HasWon()` - Checks if all gems are collected

### ACollectTheGemsCharacter

**Location:** `Source/CollectTheGems/Public/CollectTheGemsCharacter.h`

The player-controlled character with:
- Third-person camera system
- Movement and jumping
- Collection sphere for detecting nearby collectibles
- Input handling

**Key Features:**
- Camera boom with spring arm
- WASD movement
- Mouse look controls
- Automatic and manual collection

### ACollectible

**Location:** `Source/CollectTheGems/Public/Collectible.h`

Collectible gem actors that:
- Rotate continuously
- Float up and down
- Detect player overlap
- Play effects on collection
- Notify game mode when collected

**Key Features:**
- Customizable rotation speed
- Float animation
- Collision detection
- Auto-destruction on collection

### ACollectTheGemsHUD

**Location:** `Source/CollectTheGems/Public/CollectTheGemsHUD.h`

HUD class that renders:
- Gem counter (collected/total)
- Crosshair
- Win message
- Restart notification

**Key Features:**
- Canvas-based rendering
- Real-time score display
- Win condition overlay

## Input Bindings

### Keyboard & Mouse

- **W** - Move Forward
- **A** - Move Left
- **S** - Move Backward
- **D** - Move Right
- **Mouse** - Look Around
- **Space** - Jump
- **E** - Interact (manual collection)

### Gamepad

- **Left Stick** - Movement
- **Right Stick** - Camera
- **A Button** - Jump
- **X Button** - Interact

## Configuration Files

### DefaultEngine.ini

Contains:
- Rendering settings
- Physics configuration
- Collision profiles
- Game mode assignment

### DefaultInput.ini

Defines:
- Action mappings (Jump, Interact)
- Axis mappings (Movement, Camera)
- Input sensitivity

### DefaultGame.ini

Specifies:
- Project metadata
- Packaging settings
- Localization options

## Development Tips

### Using the Editor (Optional)

While this project is designed for command-line use, you can still open it in the UE4 Editor:

```bash
# Generate IDE project files for Qt Creator, VS Code, etc.
./setup.sh

# Launch UE4 Editor
$UE4_ROOT/Engine/Binaries/Linux/UE4Editor "$PWD/CollectTheGems.uproject"
```

### Creating Levels

To create a level with collectibles:

1. Open the editor or create a level blueprint
2. Add `ACollectible` actors to the level
3. Position them around the playable area
4. The game mode automatically counts them at runtime

### Debugging

```bash
# Build in Debug configuration
./build.sh --debug

# Run with debug output
./run.sh -debug -log

# View logs
tail -f Saved/Logs/CollectTheGems.log
```

### Hot Reload

After modifying C++ code:

```bash
# Rebuild only changed files
./build.sh

# The game will load the new binary on next launch
./run.sh
```

## Troubleshooting

### "UE4_ROOT not set" Error

**Solution:** Set the environment variable:
```bash
export UE4_ROOT="/path/to/your/UnrealEngine"
```

### "UnrealBuildTool not found" Error

**Causes:**
- UE4 not properly installed
- Incorrect UE4_ROOT path

**Solution:** Verify your UE4 installation:
```bash
ls -la $UE4_ROOT/Engine/Binaries/Linux/UnrealBuildTool
```

### Build Fails with Compiler Errors

**Solution:** Ensure you have the correct compiler:
```bash
# Check clang version (should be 10.0.1+)
clang --version

# Or use GCC
./build.sh --config Development
```

### Game Won't Launch

**Causes:**
- Binary not built
- Missing dependencies

**Solutions:**
```bash
# Verify binary exists
ls -la Binaries/Linux/CollectTheGems

# Make it executable
chmod +x Binaries/Linux/CollectTheGems

# Check for missing libraries
ldd Binaries/Linux/CollectTheGems
```

### "Cannot find map" Error

**Cause:** Map file doesn't exist or wrong name

**Solution:** The map should be created in the Content/Maps/ directory. For command-line-only builds, you may need to create a basic level using the editor first.

### Packaging Fails

**Common Issues:**
1. **Insufficient disk space** - Packaging requires several GB
2. **Missing content** - Ensure all assets are present
3. **Cook errors** - Check cooking logs in `Saved/Logs/`

**Solution:**
```bash
# Clear intermediate files
rm -rf Intermediate/ Saved/Cooked/

# Retry packaging
./package.sh
```

## Performance Optimization

For better performance in packaged builds:

1. Use Shipping configuration:
   ```bash
   ./build.sh --shipping
   ./package.sh --shipping
   ```

2. Optimize C++ code:
   - Enable compiler optimizations in .Build.cs
   - Use FORCEINLINE for frequently called functions
   - Profile with Unreal Insights

3. Content optimization:
   - Compress textures
   - Use LODs for meshes
   - Minimize draw calls

## Extending the Game

### Adding New Collectible Types

1. Create a derived class from `ACollectible`
2. Override `Collect()` method for custom behavior
3. Modify `CollectTheGemsGameMode` to track different types

### Adding Power-Ups

1. Create new actor class similar to `ACollectible`
2. Add overlap detection
3. Apply effects to character in `OnOverlapBegin`

### Adding Enemies

1. Create new Character-derived class
2. Implement AI controller
3. Add damage system to player character

## License

Copyright 2026, All Rights Reserved.

This project is provided as-is for educational and development purposes.

## Credits

Built with Unreal Engine 4.27
- Epic Games for Unreal Engine
- Community for tutorials and documentation

## Support

For issues related to:
- **Unreal Engine**: [UE4 Documentation](https://docs.unrealengine.com/4.27)
- **Linux Development**: [UE4 Linux QuickStart](https://docs.unrealengine.com/4.27/en-US/SharingAndReleasing/Linux/BeginnerLinuxDeveloper/SettingUpAnUnrealWorkflow/)

## Version History

### 1.0.0 (2026)
- Initial release
- Third-person character controller
- Collectible system
- HUD implementation
- Command-line build automation
- Full Linux support
