# Agent Project Repository

This repository contains Unreal Engine projects with command-line automation capabilities.

## Projects

### CollectTheGems

A complete Unreal Engine 4.27 C++ third-person collection game with full command-line build automation.

**Location:** `CollectTheGems/`

**Quick Start:**
```bash
cd CollectTheGems
./setup.sh
./build.sh
./run.sh --windowed
```

**Documentation:**
- [README](CollectTheGems/README.md) - Main documentation
- [QUICKSTART](CollectTheGems/QUICKSTART.md) - Quick start guide
- [BUILD_GUIDE](CollectTheGems/BUILD_GUIDE.md) - Build system documentation
- [API_REFERENCE](CollectTheGems/API_REFERENCE.md) - C++ API documentation

**Features:**
- Third-person character controller
- Collectible system with 10 gems
- HUD with score tracking
- Win condition and level restart
- Complete command-line automation
- Build, run, and package scripts

---

## Repository Structure

```
Agent/
├── README.md                    # This file
└── CollectTheGems/              # UE4 Third-Person Collection Game
    ├── Config/                  # Configuration files
    ├── Content/                 # Game content
    ├── Source/                  # C++ source code
    ├── *.sh                     # Build automation scripts
    └── *.md                     # Documentation
```

## Getting Started

### Prerequisites

1. **Unreal Engine 4.27**
2. **C++ Compiler** (clang or gcc)
3. **Build Tools** (make, cmake, mono)

### Quick Setup

```bash
# Set UE4 path
export UE4_ROOT="$HOME/UnrealEngine"

# Navigate to project
cd CollectTheGems

# Verify setup
./verify.sh

# Build and run
./setup.sh
./build.sh
./run.sh
```

## Documentation

Each project contains comprehensive documentation:
- Setup and installation instructions
- Build system guides
- API references
- Troubleshooting guides

## License

Copyright 2026, All Rights Reserved.

## Contributing

This is a demonstration project for UE4 command-line automation and C++ game development.
