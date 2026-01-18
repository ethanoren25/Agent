# CollectTheGems - Setup Checklist

Complete checklist for setting up and running CollectTheGems for the first time.

## Prerequisites Checklist

### Software Requirements

- [ ] **Unreal Engine 4.27 Installed**
  - [ ] Downloaded from Epic Games Launcher, OR
  - [ ] Built from source code
  - [ ] Installation location known (e.g., `$HOME/UnrealEngine`)

- [ ] **C++ Compiler**
  - [ ] Clang 10.0.1 or newer, OR
  - [ ] GCC 9.3 or newer
  - [ ] Verify: `clang --version` or `gcc --version`

- [ ] **Build Tools**
  - [ ] Make installed: `make --version`
  - [ ] CMake installed: `cmake --version`
  - [ ] Mono installed: `mono --version`

- [ ] **System Libraries** (Linux)
  - [ ] Development libraries installed
  - [ ] Run: `sudo apt-get install build-essential clang mono-complete cmake`

### Environment Setup

- [ ] **UE4_ROOT Set**
  ```bash
  export UE4_ROOT="/path/to/UnrealEngine"
  ```
  - [ ] Variable set in current session
  - [ ] Added to `~/.bashrc` or `~/.profile` (optional, for persistence)

- [ ] **Disk Space**
  - [ ] At least 20 GB free space
  - [ ] Check: `df -h`

- [ ] **RAM**
  - [ ] Minimum 16 GB RAM
  - [ ] Check: `free -h`

## Initial Setup Checklist

### Step 1: Get the Project

- [ ] Project files downloaded/cloned
- [ ] Navigate to project directory: `cd CollectTheGems`
- [ ] Verify directory structure exists

### Step 2: Verification

- [ ] Run verification script:
  ```bash
  chmod +x verify.sh
  ./verify.sh
  ```
- [ ] All checks pass (0 errors)
- [ ] Warnings acknowledged (if any)

### Step 3: Generate Project Files

- [ ] Run setup script:
  ```bash
  chmod +x setup.sh
  ./setup.sh
  ```
- [ ] Script completes successfully
- [ ] Makefile created
- [ ] No error messages

### Step 4: Build the Project

- [ ] Make build script executable: `chmod +x build.sh`
- [ ] Run build:
  ```bash
  ./build.sh
  ```
- [ ] Build completes successfully
- [ ] Binary created: `Binaries/Linux/CollectTheGems`
- [ ] No compilation errors

### Step 5: Create a Level (First Time Only)

Since this is a C++ project, you need to create an initial level:

**Option A: Using Editor** (Recommended)

- [ ] Open project in editor:
  ```bash
  $UE4_ROOT/Engine/Binaries/Linux/UE4Editor "$(pwd)/CollectTheGems.uproject"
  ```
- [ ] Create new level: File → New Level → Default
- [ ] Add a floor:
  - [ ] Place → Basic → Cube
  - [ ] Scale: X=100, Y=100, Z=1
  - [ ] Position: Z=-100
- [ ] Add player start:
  - [ ] Place → Basic → Player Start
  - [ ] Position: X=0, Y=0, Z=0
- [ ] Add collectibles:
  - [ ] Place → All Classes → Search "Collectible"
  - [ ] Place 10 Collectible actors around the level
  - [ ] Spread them out at different locations
- [ ] Set game mode:
  - [ ] Window → World Settings
  - [ ] GameMode Override: CollectTheGemsGameMode
- [ ] Save level:
  - [ ] File → Save Current As
  - [ ] Location: `Content/Maps/MainLevel`
  - [ ] Name: `MainLevel`
- [ ] Close editor

**Option B: Use Pre-made Level** (If available)

- [ ] Copy provided level to `Content/Maps/MainLevel.umap`
- [ ] Verify map name in `Config/DefaultEngine.ini`

### Step 6: Run the Game

- [ ] Make run script executable: `chmod +x run.sh`
- [ ] Launch game:
  ```bash
  ./run.sh --windowed
  ```
- [ ] Game launches successfully
- [ ] Character is visible
- [ ] Can move with WASD
- [ ] Can look with mouse
- [ ] Can jump with Space
- [ ] HUD shows "Gems: 0 / 10" (or your collectible count)

### Step 7: Test Gameplay

- [ ] Walk into a gem
- [ ] Gem is collected (disappears)
- [ ] HUD counter updates
- [ ] Collect all gems
- [ ] Win message appears
- [ ] Level restarts after delay

## Build Configuration Checklist

### Development Build (Default)

- [ ] Build command: `./build.sh`
- [ ] Build completes
- [ ] Binary size: ~50-100 MB
- [ ] Can debug if needed

### Shipping Build (For Distribution)

- [ ] Build command: `./build.sh --shipping`
- [ ] Build completes
- [ ] Binary size: ~30-60 MB
- [ ] Optimized for performance

### Clean Build (If Needed)

- [ ] Clean command: `./build.sh --clean`
- [ ] Old binaries removed
- [ ] Fresh build completes

## Packaging Checklist

### Create Distributable Package

- [ ] Make package script executable: `chmod +x package.sh`
- [ ] Run packaging:
  ```bash
  ./package.sh --shipping
  ```
- [ ] Packaging completes (may take 30-60 minutes)
- [ ] Package directory created: `Package/`
- [ ] No errors in cooking process

### Test Packaged Build

- [ ] Navigate to package:
  ```bash
  cd Package/LinuxNoEditor/CollectTheGems/Binaries/Linux
  ```
- [ ] Make executable:
  ```bash
  chmod +x CollectTheGems
  ```
- [ ] Run packaged game:
  ```bash
  ./CollectTheGems
  ```
- [ ] Game launches standalone
- [ ] All features work

### Create Distribution Archive

- [ ] Create archive:
  ```bash
  cd Package
  tar -czf CollectTheGems_Linux.tar.gz LinuxNoEditor/
  ```
- [ ] Archive created successfully
- [ ] Archive size: ~200-800 MB

## Troubleshooting Checklist

### If Setup Fails

- [ ] UE4_ROOT is set correctly
- [ ] UE4 installation is valid (4.27)
- [ ] All prerequisites installed
- [ ] Run `./verify.sh` to diagnose
- [ ] Check error messages

### If Build Fails

- [ ] Check compiler installation
- [ ] Review build logs in `Saved/Logs/`
- [ ] Try clean build: `./build.sh --clean`
- [ ] Check disk space
- [ ] Check RAM usage

### If Game Won't Launch

- [ ] Binary exists: `ls -la Binaries/Linux/CollectTheGems`
- [ ] Binary is executable: `chmod +x Binaries/Linux/CollectTheGems`
- [ ] Level exists: Check `Content/Maps/MainLevel.umap`
- [ ] Try windowed mode: `./run.sh --windowed`
- [ ] Check logs: `tail -f Saved/Logs/CollectTheGems.log`

### If Packaging Fails

- [ ] Level is saved and cooked
- [ ] Sufficient disk space (10-20 GB)
- [ ] Check cook logs: `Saved/Logs/Cook.txt`
- [ ] Clear cache: `rm -rf DerivedDataCache Saved/Cooked`
- [ ] Retry packaging

## File Structure Verification

### Essential Files Present

- [ ] `CollectTheGems.uproject`
- [ ] `Config/DefaultEngine.ini`
- [ ] `Config/DefaultGame.ini`
- [ ] `Config/DefaultInput.ini`
- [ ] `Source/CollectTheGems.Target.cs`
- [ ] `Source/CollectTheGemsEditor.Target.cs`
- [ ] `Source/CollectTheGems/CollectTheGems.Build.cs`

### C++ Source Files Present

- [ ] `Source/CollectTheGems/CollectTheGems.h`
- [ ] `Source/CollectTheGems/CollectTheGems.cpp`
- [ ] `Source/CollectTheGems/Public/CollectTheGemsGameMode.h`
- [ ] `Source/CollectTheGems/Private/CollectTheGemsGameMode.cpp`
- [ ] `Source/CollectTheGems/Public/CollectTheGemsCharacter.h`
- [ ] `Source/CollectTheGems/Private/CollectTheGemsCharacter.cpp`
- [ ] `Source/CollectTheGems/Public/Collectible.h`
- [ ] `Source/CollectTheGems/Private/Collectible.cpp`
- [ ] `Source/CollectTheGems/Public/CollectTheGemsHUD.h`
- [ ] `Source/CollectTheGems/Private/CollectTheGemsHUD.cpp`

### Build Scripts Present

- [ ] `setup.sh` (executable)
- [ ] `build.sh` (executable)
- [ ] `run.sh` (executable)
- [ ] `package.sh` (executable)
- [ ] `verify.sh` (executable)

### Documentation Present

- [ ] `README.md`
- [ ] `QUICKSTART.md`
- [ ] `BUILD_GUIDE.md`
- [ ] `API_REFERENCE.md`
- [ ] `PROJECT_SUMMARY.md`
- [ ] `CHECKLIST.md` (this file)

## Testing Checklist

### Functionality Tests

- [ ] **Movement**
  - [ ] W key moves forward
  - [ ] S key moves backward
  - [ ] A key moves left
  - [ ] D key moves right
  - [ ] Mouse X rotates camera
  - [ ] Mouse Y tilts camera

- [ ] **Jump**
  - [ ] Space bar makes character jump
  - [ ] Jump height is reasonable
  - [ ] Can move while jumping

- [ ] **Collection**
  - [ ] Walking into gem collects it
  - [ ] Gem disappears after collection
  - [ ] HUD counter increases
  - [ ] Can collect all gems

- [ ] **Win Condition**
  - [ ] Collecting all gems shows win message
  - [ ] Player input is disabled
  - [ ] Level restarts after delay

- [ ] **HUD**
  - [ ] Crosshair visible in center
  - [ ] Gem counter visible in top-left
  - [ ] Counter updates on collection
  - [ ] Win message displays correctly

### Performance Tests

- [ ] Game runs at 60+ FPS
- [ ] No stuttering during movement
- [ ] Smooth camera rotation
- [ ] Collectibles animate smoothly

### Build Tests

- [ ] Development build works
- [ ] Shipping build works
- [ ] Clean build works
- [ ] Incremental build works

## Documentation Checklist

### Read Documentation

- [ ] README.md - Main documentation
- [ ] QUICKSTART.md - Quick start guide
- [ ] BUILD_GUIDE.md - Build system guide
- [ ] API_REFERENCE.md - C++ API docs

### Understand Workflow

- [ ] Know how to generate project files
- [ ] Know how to build the project
- [ ] Know how to run the game
- [ ] Know how to package for distribution
- [ ] Know how to troubleshoot issues

## Optional Advanced Steps

### IDE Integration

- [ ] Generate IDE project files (if desired)
- [ ] Configure IDE for UE4 development
- [ ] Set up debugging configuration

### Version Control

- [ ] Initialize git repository
- [ ] Verify .gitignore is working
- [ ] Make initial commit

### Customization

- [ ] Understand C++ class structure
- [ ] Know how to add new collectibles
- [ ] Know how to modify game settings
- [ ] Know how to extend functionality

## Final Verification

### Complete System Check

- [ ] Run verification script one more time:
  ```bash
  ./verify.sh
  ```
- [ ] All checks pass
- [ ] No errors reported

### Full Build & Run Test

- [ ] Clean build:
  ```bash
  ./build.sh --clean
  ```
- [ ] Build succeeds
- [ ] Run game:
  ```bash
  ./run.sh --windowed
  ```
- [ ] Game launches and plays correctly

### Package Test

- [ ] Package game:
  ```bash
  ./package.sh --shipping
  ```
- [ ] Package succeeds
- [ ] Packaged game runs standalone

## Success Criteria

You have successfully set up CollectTheGems when:

✅ All prerequisite software is installed
✅ UE4_ROOT environment variable is set
✅ Project builds without errors
✅ Game launches and runs
✅ Character movement works
✅ Collectibles can be collected
✅ HUD displays correctly
✅ Win condition works
✅ Game can be packaged for distribution

## Next Steps

After completing this checklist:

1. **Experiment** - Try modifying C++ code
2. **Learn** - Read API_REFERENCE.md
3. **Extend** - Add new features
4. **Create** - Design new levels
5. **Share** - Package and distribute

## Support

If you encounter issues:

1. Run `./verify.sh` for diagnostics
2. Check logs in `Saved/Logs/`
3. Review troubleshooting in README.md
4. Consult UE4 documentation
5. Check error messages carefully

## Completion

- [ ] All essential items checked
- [ ] Project builds successfully
- [ ] Game runs correctly
- [ ] Documentation understood
- [ ] Ready to develop!

---

**Date Completed:** _______________

**Notes:** _____________________

---

Congratulations! You've successfully set up CollectTheGems!
