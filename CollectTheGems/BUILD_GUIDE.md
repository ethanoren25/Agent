# Build System Guide

Comprehensive guide to the CollectTheGems build system and automation scripts.

## Build System Overview

CollectTheGems uses Unreal Engine 4's build system, which consists of:

1. **UnrealBuildTool (UBT)** - Compiles C++ code
2. **UnrealHeaderTool (UHT)** - Generates reflection code
3. **Unreal Automation Tool (UAT)** - Handles cooking and packaging

Our scripts wrap these tools for easy command-line usage.

## Script Reference

### setup.sh

**Purpose:** Generate project files for building

**What it does:**
- Detects UE4 installation
- Validates project structure
- Runs GenerateProjectFiles.sh
- Creates Makefile symlinks

**Usage:**
```bash
./setup.sh
```

**When to run:**
- First time setting up the project
- After cloning the repository
- After modifying .uproject or .Build.cs files
- After adding new C++ classes

**Environment Variables:**
- `UE4_ROOT` - Path to UE4 installation (required)

**Output:**
- Creates Makefile
- Generates IDE project files (.idea, .vscode if configured)
- Validates UE4 installation

### build.sh

**Purpose:** Compile the project

**What it does:**
- Invokes UnrealBuildTool
- Compiles C++ source code
- Links binaries
- Generates reflection code

**Usage:**
```bash
./build.sh [OPTIONS]

Options:
  --config <Config>    Build configuration (Development, Debug, DebugGame, Shipping)
  --debug             Shortcut for --config Debug
  --shipping          Shortcut for --config Shipping
  --clean             Clean build (removes Binaries/ and Intermediate/)
```

**Examples:**
```bash
# Development build (default)
./build.sh

# Clean development build
./build.sh --clean

# Shipping build (optimized, no debug symbols)
./build.sh --shipping

# Debug build (full debug info)
./build.sh --debug

# Specific configuration
./build.sh --config DebugGame
```

**Build Configurations:**

| Configuration | Optimization | Debug Info | Use Case |
|--------------|-------------|------------|----------|
| Debug | None | Full | Deep debugging with breakpoints |
| DebugGame | Minimal | Partial | Game debugging with some optimizations |
| Development | Moderate | Partial | Daily development |
| Shipping | Full | None | Final release builds |

**Output:**
- Binaries: `Binaries/Linux/CollectTheGems`
- Intermediate files: `Intermediate/Build/`
- Compiled modules: `Binaries/Linux/*.so`

**Build Time:**
- First build: 10-30 minutes
- Incremental build: 30 seconds - 5 minutes
- Clean build: 10-30 minutes

### run.sh

**Purpose:** Launch the compiled game

**What it does:**
- Validates binary exists
- Launches game in standalone mode
- Passes command-line arguments to game

**Usage:**
```bash
./run.sh [OPTIONS]

Options:
  --map <MapName>              Load specific map (default: MainLevel)
  --windowed                   Run in windowed mode
  --fullscreen                 Run in fullscreen mode
  --resolution <Width> <Height> Set window resolution
```

**Examples:**
```bash
# Basic launch
./run.sh

# Windowed mode
./run.sh --windowed

# Fullscreen at 1920x1080
./run.sh --fullscreen --resolution 1920 1080

# Load different map
./run.sh --map TestLevel

# With additional UE4 arguments
./run.sh -NoSound -benchmark
```

**Common UE4 Arguments:**
- `-windowed` - Run in window
- `-fullscreen` - Run fullscreen
- `-ResX=1920 -ResY=1080` - Set resolution
- `-NoSound` - Disable audio
- `-NoVSync` - Disable VSync
- `-benchmark` - Benchmark mode
- `-fps` - Show FPS counter
- `-log` - Show log window
- `-debug` - Enable debugging features

### package.sh

**Purpose:** Create distributable game package

**What it does:**
- Compiles code in specified configuration
- Cooks game content
- Stages files
- Packages into standalone application
- Archives to output directory

**Usage:**
```bash
./package.sh [OPTIONS]

Options:
  --config <Config>    Package configuration (Development, Shipping)
  --shipping          Shortcut for --config Shipping
  --output <Path>     Output directory (default: ./Package)
```

**Examples:**
```bash
# Development package
./package.sh

# Shipping package (recommended for distribution)
./package.sh --shipping

# Custom output directory
./package.sh --output ~/Releases/v1.0

# Shipping build to custom location
./package.sh --shipping --output /mnt/builds/CollectTheGems
```

**Packaging Process:**
1. **Build** - Compiles source code
2. **Cook** - Processes content for target platform
3. **Stage** - Organizes files for packaging
4. **Package** - Creates standalone application
5. **Archive** - Copies to output directory

**Package Contents:**
```
Package/
└── LinuxNoEditor/
    ├── CollectTheGems/
    │   ├── Binaries/
    │   │   └── Linux/
    │   │       └── CollectTheGems (executable)
    │   ├── Content/
    │   │   └── Paks/
    │   │       └── CollectTheGems-LinuxNoEditor.pak
    │   └── Engine/
    └── Manifest_NonUFSFiles_Linux.txt
```

**Package Size:**
- Development: 500MB - 2GB
- Shipping: 200MB - 800MB

**Time Required:**
- First package: 30-60 minutes
- Subsequent packages: 15-30 minutes

### verify.sh

**Purpose:** Verify project setup and prerequisites

**What it does:**
- Checks UE4 installation
- Validates project files
- Verifies system dependencies
- Reports build status

**Usage:**
```bash
./verify.sh
```

**Checks Performed:**
- ✓ UE4_ROOT environment variable
- ✓ UE4 installation validity
- ✓ System tools (clang, mono, cmake)
- ✓ Project structure
- ✓ C++ source files
- ✓ Configuration files
- ✓ Build scripts
- ✓ Binary compilation status

**Exit Codes:**
- `0` - All checks passed
- `>0` - Number of errors found

## Build Workflow

### Daily Development Workflow

```bash
# 1. Pull latest changes
git pull

# 2. Regenerate project files (if .uproject changed)
./setup.sh

# 3. Build
./build.sh

# 4. Run
./run.sh --windowed

# 5. Make changes to C++ code

# 6. Rebuild (incremental)
./build.sh

# 7. Test
./run.sh --windowed
```

### Release Build Workflow

```bash
# 1. Ensure clean state
git status

# 2. Clean build
./build.sh --clean --shipping

# 3. Test shipping build
./run.sh --fullscreen

# 4. Package for distribution
./package.sh --shipping --output ~/Releases/CollectTheGems_v1.0

# 5. Test packaged build
cd ~/Releases/CollectTheGems_v1.0/LinuxNoEditor/CollectTheGems/Binaries/Linux
./CollectTheGems

# 6. Create distribution archive
cd ~/Releases
tar -czf CollectTheGems_v1.0_Linux.tar.gz CollectTheGems_v1.0/
```

## Continuous Integration

### GitHub Actions Example

```yaml
name: Build CollectTheGems

on: [push, pull_request]

jobs:
  build:
    runs-on: ubuntu-latest

    steps:
    - uses: actions/checkout@v2

    - name: Setup UE4
      run: |
        # Download and setup UE4
        # (Implementation depends on your UE4 hosting)

    - name: Verify Setup
      run: ./verify.sh

    - name: Generate Project Files
      run: ./setup.sh

    - name: Build
      run: ./build.sh --shipping

    - name: Package
      run: ./package.sh --shipping

    - name: Upload Artifacts
      uses: actions/upload-artifact@v2
      with:
        name: CollectTheGems-Linux
        path: Package/
```

## Troubleshooting

### Build Fails: "Compiler Error"

**Problem:** C++ compilation errors

**Solutions:**
1. Check error message for file/line number
2. Fix the C++ code error
3. Rebuild: `./build.sh`

### Build Fails: "UnrealBuildTool not found"

**Problem:** UE4_ROOT not set or incorrect

**Solutions:**
```bash
# Set UE4_ROOT
export UE4_ROOT="/path/to/UnrealEngine"

# Verify
./verify.sh
```

### Build Fails: "Out of Memory"

**Problem:** Insufficient RAM

**Solutions:**
1. Close other applications
2. Build with single thread: Add `-MaxParallelActions=1` to build command
3. Use swap space
4. Upgrade RAM (recommended: 16GB+)

### Incremental Build Fails

**Problem:** Stale intermediate files

**Solutions:**
```bash
# Clean and rebuild
./build.sh --clean
```

### Package Fails: "Cook Failed"

**Problem:** Content cooking error

**Solutions:**
1. Check `Saved/Logs/Cook.txt` for errors
2. Fix content issues in editor
3. Clear cached data:
   ```bash
   rm -rf Saved/Cooked
   rm -rf DerivedDataCache
   ```
4. Retry packaging

### Package Fails: "Disk Space"

**Problem:** Insufficient disk space

**Solutions:**
1. Free up space (packaging needs 10-20GB)
2. Clean intermediate files:
   ```bash
   rm -rf Intermediate
   rm -rf Saved/Cooked
   ```
3. Use different output directory

## Advanced Build Options

### Parallel Compilation

Control build parallelism:

```bash
# Maximum parallel actions (default: number of CPU cores)
./build.sh -MaxParallelActions=8

# Single-threaded (for low-memory systems)
./build.sh -MaxParallelActions=1
```

### Verbose Logging

Enable detailed build output:

```bash
# Add to build.sh before calling UnrealBuildTool
-verbose -log
```

### Cross-Compilation

Build for different platforms (requires cross-compile toolchain):

```bash
# Modify build.sh PLATFORM variable
PLATFORM="Win64"  # or LinuxAArch64, Android, etc.
```

### Custom Build Targets

Build specific targets:

```bash
# Build editor (for development)
./build.sh --target CollectTheGemsEditor

# Build server (for dedicated servers)
./build.sh --target CollectTheGemsServer
```

## Performance Optimization

### Faster Builds

1. **Use Development config** for daily work
2. **Enable distributed building** (if available)
3. **Use SSD** for project files
4. **Increase RAM** (16GB minimum, 32GB recommended)
5. **Use CCCache** (Linux):
   ```bash
   sudo apt-get install ccache
   export UBT_bAllowXGE=false
   export UBT_bUseUnityBuild=true
   ```

### Smaller Packages

1. **Use Shipping config** - Removes debug symbols
2. **Compress packages** - Enabled by default
3. **Exclude development files** - `bSkipEditorContent=true`
4. **Optimize content** - Compress textures, use LODs

## Build System Files

### Generated Files (Git Ignored)

```
Binaries/           # Compiled executables and libraries
Intermediate/       # Temporary build files
Saved/              # Logs, cached data
DerivedDataCache/   # Cooked content cache
.vs/                # Visual Studio files
.vscode/            # VS Code files
*.sln               # Solution files
Makefile            # Generated Makefile
```

### Source Files (Git Tracked)

```
Source/             # C++ source code
Config/             # Configuration INI files
Content/            # Game assets
*.uproject          # Project file
*.Build.cs          # Build configuration
*.Target.cs         # Build targets
```

## References

- [UnrealBuildTool Documentation](https://docs.unrealengine.com/4.27/en-US/ProductionPipelines/BuildTools/UnrealBuildTool/)
- [Build Configurations](https://docs.unrealengine.com/4.27/en-US/ProductionPipelines/DevelopmentSetup/BuildConfigurations/)
- [Automation Tool](https://docs.unrealengine.com/4.27/en-US/ProductionPipelines/BuildTools/AutomationTool/)
