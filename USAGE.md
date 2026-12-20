# CalculiX GraphiX (GLFW Edition) — Usage & Reference

Run `cgx --help` (or `cgx_glfw --help`) for CLI flags, and see [`cgx_2.23/doc/cgx.pdf`](cgx_2.23/doc/cgx.pdf) for the full upstream CalculiX GraphiX manual.

## Mouse and keyboard gestures

| Gesture / Shortcut | Action |
|:---|:---|
| **Left Click + Drag** | Orbit / rotate 3D model around model center |
| **Shift + Left Drag** or **Ctrl/Cmd + Drag** | Pan / translate model horizontally and vertically |
| **Alt / Option + Left Drag** | Smooth continuous zoom |
| **Scroll Wheel** or **Trackpad Pinch** | Step zoom |
| **Right Click + Drag** | Pan (drag threshold ≥ 4 px) |
| **Right Click** (tap & release) | Open multi-level cascading context menu |
| **`F2`** | Toggle collapsible HUD Tools bar |
| **`F3`** | Toggle interactive orientation Axes |
| **`F4`** | Toggle collapsible Model & Results Tree |

## Common interactive commands

Type commands in the bottom command bar:

| Command | Action |
|:---|:---|
| `frame` | Fit and center the model in the viewport |
| `rot iso` / `rot dim` / `rot tri` | Isometric, dimetric, or trimetric orientation |
| `rot auto [deg/s\|on\|off]` | Start, set speed, or stop turntable auto-rotation |
| `view persp` / `view ortho` | Switch between 3D perspective and orthographic projection |
| `view dark` / `view light` | Switch between Dark Mode (`#0D121A`) and Light Mode |
| `view hud [on\|off]` / `view axes [on\|off]` / `view tree [on\|off]` | Toggle HUD Tools bar, interactive Axes, or Model & Results Tree |
| `ds <step> e <comp>` | Load and display result dataset (e.g., `ds 4 e 4`) |
| `plot fv all` / `plot f all` / `plot e all` | Plot filled contours, filled surfaces, or element wireframe |
| `cmap <palette>` | Switch colormap (`cubehelix`, `coolwarm`, `turbo`, `viridis`, `inferno`, `jet`, `classic`) |
| `anim real` | Start real-time modal or transient animation |
| `hcpy [name]` | Save viewport screenshot directly to PNG (`hcpy_1.png` or `<name>.png`) |
| `movie cycle [name.mp4\|name.gif]` | Record one full cycle to MP4 (via `ffmpeg`) or GIF |
| `movie turntable [name.mp4\|name.gif] [frames]` | Record a 360° turntable MP4 or GIF |
| `graph <set> l +` | Plot path values along a node sequence |
| `graph <set> f <comp>` | Plot response vs. frequency or time across steps |
| `send all vtu all` | Export model and all time-steps to ParaView `.vtu` and `.pvd` |

## ParaView export

For external 3D post-processing, `send all vtu all` writes native XML VTK unstructured grid files (`.vtu`) and a ParaView collection index (`.pvd`) directly from CGX without intermediate converters.

## Compared with upstream CalculiX GraphiX 2.23

This repository is a modified version of CalculiX GraphiX 2.23 (`cgx_2.23`). It is not an official CalculiX release and is not affiliated with or endorsed by the CalculiX authors; please report problems with this edition here. Upstream geometry, meshing (`libSNL`), batch execution, `.fbl` macro syntax, and solver file interfaces are kept compatible so existing CalculiX workflows run unmodified.

| | Upstream CGX 2.23 | This edition |
|:---|:---|:---|
| **Windowing & Graphics** | X11 / GLX / GLUT | GLFW3 + OpenGL (VBOs, GLSL shaders, metallic lighting, isolated 2D HUD) |
| **Typography** | X11 / GLUT bitmap fonts | `stb_truetype` vector fonts with 3-tier UI scaling (`14pt` / `20pt` / `32pt`) |
| **Build & Platforms** | Platform-specific Makefiles (primarily Linux/Unix) | Single `CMakeLists.txt` for Linux (`x86_64`, `ARM64`), macOS, and Windows, plus installers and release binaries |
| **Defaults** | White background, orthographic projection, classic colormap | Dark slate (`#0D121A`), 3D perspective, shaded results, `cubehelix (reversed)` |
| **Interactive HUD & Tree** | Keyboard commands and right-click menu | Optional viewport-anchored Tools bar (`F2`), clickable Axes (`F3`), Model/Results Tree (`F4`), turntable spin & recording |
| **2D Plotting** | PostScript / `gv` | High-DPI PNG (`pngcairo`), SVG, PDF via Gnuplot + generated `graph_<Nr>.py` Matplotlib scripts |
| **Screenshots & Video** | External ImageMagick (`import`) | Native PNG (`hcpy`), GIF, and MP4 (via `ffmpeg`) |
| **ParaView Export** | External converters or `.frd` readers | Native `send all vtu all` (`.vtu` / `.pvd`) |
| **Verification** | Manual inspection | 24 automated headless tests (`tests/run_tests.py` / CTest) on 4 CI platforms |

## Verification

An automated headless test suite in [`tests/run_tests.py`](tests/run_tests.py) runs 24 integration tests covering geometry scripting, hexahedral/wedge sweeping, TetGen tetrahedral meshing, `.inp`/`.vtu` export, and post-processing:

```bash
# Run via Python test runner
python3 tests/run_tests.py

# Or via CTest
ctest --test-dir build --output-on-failure
```

Every push and pull request to `main` is built and tested in GitHub Actions across four targets: macOS (`arm64`), Linux (`x86_64`), Linux (`arm64`), and Windows (`x86_64` MinGW-w64).
