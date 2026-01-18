# CollectTheGems - Quick Start Guide

Get up and running with CollectTheGems in 5 minutes!

## Prerequisites

Before you begin, ensure you have:

1. **Unreal Engine 4.27** installed
2. **C++ compiler** (clang or gcc)
3. **Build tools** (make, cmake)
4. **Mono** (for UnrealBuildTool)

### Quick Install (Ubuntu/Debian)

```bash
sudo apt-get update
sudo apt-get install build-essential clang mono-complete cmake
```

## Step-by-Step Setup

### 1. Set UE4 Path

Set the environment variable pointing to your UE4 installation:

```bash
# Find your UE4 installation (common locations):
# - $HOME/UnrealEngine
# - /opt/UnrealEngine
# - $HOME/UE_4.27

export UE4_ROOT="$HOME/UnrealEngine"  # Adjust this path!

# Make it permanent (optional):
echo 'export UE4_ROOT="$HOME/UnrealEngine"' >> ~/.bashrc
```

### 2. Verify Setup

Run the verification script to check everything is in place:

```bash
cd CollectTheGems
chmod +x verify.sh
./verify.sh
```

If you see errors, fix them before continuing.

### 3. Generate Project Files

```bash
./setup.sh
```

This will generate Makefiles and IDE project files.

### 4. Build the Project

```bash
./build.sh
```

First build may take 10-30 minutes depending on your system.

### 5. Run the Game

```bash
./run.sh --windowed
```

## First Time Running

Since this is a code-only project, you'll need to create a basic level:

### Option A: Using the Editor (Recommended for First Run)

```bash
# Open in UE4 Editor
$UE4_ROOT/Engine/Binaries/Linux/UE4Editor "$(pwd)/CollectTheGems.uproject"
```

Then in the editor:

1. **Create a new level:**
   - File → New Level → Default
   - Save as: `Content/Maps/MainLevel`

2. **Add a floor:**
   - Place → Basic → Cube
   - Scale: X=100, Y=100, Z=1
   - Position: Z=-100

3. **Add collectibles:**
   - Place → All Classes → Search "Collectible"
   - Add 10 Collectible actors around the level
   - Position them at different heights and locations

4. **Set Game Mode:**
   - Window → World Settings
   - Game Mode Override: CollectTheGemsGameMode

5. **Save the level** (Ctrl+S)

6. **Close the editor** and run from command line:
   ```bash
   ./run.sh --windowed
   ```

### Option B: Command-Line Only (Advanced)

Create a minimal level using Python automation (requires UE4 Python API).

## Controls

- **W/A/S/D** - Move character
- **Mouse** - Look around
- **Space** - Jump
- **E** - Interact with collectibles (manual collection)
- **Esc** - Exit game

## Building for Distribution

Once you've tested and created your level:

```bash
./package.sh --shipping --output ~/GameBuilds/CollectTheGems
```

The packaged game will be standalone and ready to distribute!

## Troubleshooting

### "UE4_ROOT not set"

```bash
export UE4_ROOT="/path/to/your/UnrealEngine"
```

### "Permission denied" when running scripts

```bash
chmod +x *.sh
```

### Build fails with "compiler not found"

```bash
# Install clang
sudo apt-get install clang

# Or use system default compiler
./build.sh --config Development
```

### Game won't start

```bash
# Check if binary exists
ls -la Binaries/Linux/CollectTheGems

# Make it executable
chmod +x Binaries/Linux/CollectTheGems

# Try running with verbose logging
./run.sh -log -verbose
```

### "Cannot find map MainLevel"

You need to create the level first. See "Option A: Using the Editor" above.

## Next Steps

- Read the full [README.md](README.md) for detailed documentation
- Explore the C++ source code in `Source/CollectTheGems/`
- Modify game settings in `Config/` files
- Extend the game with new features!

## Common Workflows

### Make Code Changes

1. Edit C++ files in `Source/CollectTheGems/`
2. Rebuild: `./build.sh`
3. Run: `./run.sh`

### Create New Level

1. Open editor: `$UE4_ROOT/Engine/Binaries/Linux/UE4Editor CollectTheGems.uproject`
2. Create and save level in `Content/Maps/`
3. Update `Config/DefaultEngine.ini` if needed
4. Close editor and run from CLI

### Package for Release

```bash
# Build shipping configuration
./build.sh --shipping

# Package the game
./package.sh --shipping

# Your game is now in Package/ directory
```

## Performance Tips

- Use `--shipping` flag for final builds
- Run windowed mode for better performance during development
- Close other applications to free up RAM during building

## Getting Help

- Check logs: `tail -f Saved/Logs/CollectTheGems.log`
- Run verification: `./verify.sh`
- Consult [UE4 Documentation](https://docs.unrealengine.com/4.27)

Enjoy building with CollectTheGems!
