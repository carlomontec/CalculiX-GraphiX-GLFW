# CalculiX GraphiX (GLFW Edition)

[![License: GPL v2](https://img.shields.io/badge/License-GPL%20v2-blue.svg)](LICENSE)
[![Platform: Linux (x86_64, ARM64) | macOS | Windows](https://img.shields.io/badge/Platform-Linux%20x86__64%20%2F%20ARM64%20%7C%20macOS%20%7C%20Windows-brightgreen.svg)](#quick-install)
[![Graphics: GLFW3 + OpenGL](https://img.shields.io/badge/Graphics-GLFW3%20%2B%20OpenGL-orange.svg)](#highlights)
[![Export: ParaView VTU/PVD](https://img.shields.io/badge/Export-ParaView%20VTU%2FPVD-purple.svg)](USAGE.md#paraview-export)

[CalculiX GraphiX (CGX)](https://www.dhondt.de/) is the open-source three-dimensional pre- and post-processor for finite-element analysis written by Klaus Wittig. This edition replaces the legacy X11, GLX, and GLUT stack with native GLFW3 and OpenGL so CGX builds and runs from a single codebase on Linux, macOS, and Windows while keeping full compatibility with upstream geometry, meshing (`libSNL`), macros (`.fbl`), and solver files (`.frd`, `.inp`, `.stl`, `.step`).

![CalculiX GraphiX GLFW Edition](img/cgx_glfw.png)

## Quick install

### Desktop installers (macOS & Windows)

- **macOS (`arm64`):** Download [`CalculiX-GraphiX-GLFW-macOS-arm64.dmg`](https://github.com/carlomontec/CalculiX-GraphiX-GLFW/releases/latest/download/CalculiX-GraphiX-GLFW-macOS-arm64.dmg), drag `CalculiX GraphiX GLFW.app` to `Applications`, and run `Install CLI Tool.command` to add `cgx` / `cgx_glfw` symlinks. *Browser downloads are unsigned and require clearing Gatekeeper quarantine once — see [INSTALL.md](INSTALL.md#security-notice-unsigned-binaries) (the 1-liner below clears it automatically).*
- **Windows (`x86_64`):** Download [`CalculiX-GraphiX-GLFW-Setup-windows-x86_64.exe`](https://github.com/carlomontec/CalculiX-GraphiX-GLFW/releases/latest/download/CalculiX-GraphiX-GLFW-Setup-windows-x86_64.exe) for the Start Menu app, `.frd`/`.fbl`/`.fbd`/`.inp` file associations, and `PATH` setup *(click **More info → Run anyway** if SmartScreen prompts; see [INSTALL.md](INSTALL.md#security-notice-unsigned-binaries))*.

### One-line installers (macOS, Linux, Windows)

**Linux & macOS** (on macOS `arm64`, defaults to installing the `.app` bundle + CLI symlinks without `sudo`):
```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/carlomontec/CalculiX-GraphiX-GLFW/main/install.sh)"
```

**Windows PowerShell** (offers the Setup Wizard, standalone CLI binary, or MSYS2 build):
```powershell
irm https://raw.githubusercontent.com/carlomontec/CalculiX-GraphiX-GLFW/main/install.ps1 | iex
```

Run from any terminal once installed:
```bash
cgx model.frd
cgx model.frd model.inp    # Load results together with .inp sets & materials
```

For standalone binaries, Linux desktop bundles, CMake/Makefile builds, SHA-256 verification, and uninstallation, see [INSTALL.md](INSTALL.md).

## Highlights

- **Cross-platform builds & installers:** Single `CMakeLists.txt` plus pre-built installers and standalone binaries for macOS (`arm64`), Linux (`x86_64`, `arm64`), and Windows (`x86_64`).
- **Modern native graphics:** GLFW3 windowing with VBO/GLSL OpenGL rendering, dark slate default theme (`#0D121A`), 3D perspective, and `cubehelix (reversed)` colormap.
- **Interactive viewport & HUD:** Bottom command bar with history and typo suggestions, right-click context menu, and optional HUD tools, orientation axes, and model/results tree.
- **2D plotting & media capture:** High-DPI Gnuplot plots (PNG/SVG/PDF) with companion Python scripts, plus native PNG screenshots, GIFs, and MP4 recordings (via `ffmpeg`).
- **Meshing & ParaView export:** Integrated TetGen tetrahedral meshing alongside `libSNL`, plus native `.vtu`/`.pvd` export (`send all vtu all`).
- **Automated verification:** 24-test headless integration suite (`tests/run_tests.py` / CTest) running in CI across all four targets.

See [USAGE.md](USAGE.md) for controls, common commands, and the detailed comparison with upstream CGX 2.23.

## Documentation

| Document | Content |
|:---|:---|
| [INSTALL.md](INSTALL.md) | Installers, pre-built binaries, CMake/Makefile builds, Gatekeeper/SmartScreen, uninstall |
| [USAGE.md](USAGE.md) | Mouse/keyboard controls, interactive commands, ParaView export, upstream comparison, tests |
| [`cgx_2.23/doc/cgx.pdf`](cgx_2.23/doc/cgx.pdf) | Upstream CalculiX GraphiX user manual |
| [NOTICE.md](NOTICE.md) | Origin of this edition, copyright and summary of modifications |
| [CONTRIBUTING.md](CONTRIBUTING.md) | How to build, test and submit changes |
| [THIRD_PARTY_LICENSES.md](THIRD_PARTY_LICENSES.md) | Licenses for bundled third-party libraries, headers and fonts |

## Companion project: CalculiX CrunchiX Multi-Solver Edition

For the finite-element solver side, see [CalculiX CrunchiX Multi-Solver Edition](https://github.com/carlomontec/CalculiX-CrunchiX-MultiSolver), which provides a single CMake build, one-line installers, and MUMPS / Apple Accelerate / Intel oneMKL PARDISO / SPOOLES solver backends across Linux, macOS, and Windows.

## About this project

The goal is a CalculiX GraphiX that is straightforward to install and run on modern macOS, Linux, and Windows systems while preserving Klaus Wittig's finite-element pre- and post-processing engine. AI coding tools were used for much of the GLFW windowing layer, OpenGL refactoring, CMake packaging, and test automation, with changes verified against the automated test suite.

## Attribution and license

CalculiX GraphiX was created by **Klaus Wittig** (Copyright (C) 1996 Klaus Wittig), and CalculiX CrunchiX is written and maintained by **Dr. Guido Dhondt**. This edition is a modified version of CalculiX GraphiX 2.23, maintained by **Dr. Carlo Monjaraz-Tec** ([@carlomontec](https://github.com/carlomontec)). The original copyright notices are kept in all source files.

CalculiX GraphiX and this modified version are free software distributed under the GNU General Public License version 2 ([LICENSE](LICENSE), identical to [`cgx_2.23/COPYING`](cgx_2.23/COPYING)). See [NOTICE.md](NOTICE.md) for the origin of this edition and a summary of the modifications.

- CalculiX: [calculix.de](https://www.calculix.de) and [dhondt.de](https://www.dhondt.de)
- Community: [CalculiX Discourse](https://calculix.discourse.group)

Bundled third-party components (GLFW3, TetGen, `stb_truetype.h`, `stb_image_write.h`, `msf_gif.h`, `libSNL`, the Iosevka font) keep their own licenses; see [THIRD_PARTY_LICENSES.md](THIRD_PARTY_LICENSES.md). Contributions are welcome; see [CONTRIBUTING.md](CONTRIBUTING.md).
