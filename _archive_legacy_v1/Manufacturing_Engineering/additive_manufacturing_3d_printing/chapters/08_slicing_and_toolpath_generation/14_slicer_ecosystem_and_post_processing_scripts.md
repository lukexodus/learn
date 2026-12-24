## Slicer Ecosystem and Post Processing Scripts


### Overview

A **slicer** converts a 3D model (typically STL, 3MF, or OBJ) into machine instructions, most commonly G-code for FFF/FDM printers. Slicing involves several stages: geometry import and repair, orientation and support planning, layer slicing (intersecting the mesh with horizontal planes), perimeter and infill generation, toolpath ordering, motion planning (speeds, accelerations, retractions), and G-code emission with firmware-specific dialect handling.

A **post-processing script** is an external program that the slicer invokes after G-code generation. It receives the path of the generated G-code file and modifies it in place. Post-processing is the main extension mechanism for features the slicer does not natively support: custom filament changes, firmware-specific macros, metadata injection, print-time estimation fixes, conditional pauses, and G-code sanitization.

**Key Points**

- The slicer is the translation layer between geometry and machine motion; its settings determine surface quality, strength, print time, and material use.
- Most open-source FFF slicers share a common lineage (Slic3r → PrusaSlicer → Bambu Studio/OrcaSlicer/SuperSlicer; Cura is separate).
- Post-processing scripts operate on text G-code, so they are firmware- and slicer-dependent. Behavior varies by slicer version and firmware.
- Scripts should be idempotent, defensive, and tested on a short print before use in production.

### Slicing Pipeline

```mermaid
flowchart TD
    A[Model import: STL / 3MF / OBJ] --> B[Mesh repair and orientation]
    B --> C[Support generation]
    C --> D[Layer slicing: plane-mesh intersection]
    D --> E[Perimeters, top/bottom skins, infill]
    E --> F[Toolpath ordering and seam placement]
    F --> G[Motion planning: speed, retraction, cooling]
    G --> H[G-code emission]
    H --> I[Post-processing scripts]
    I --> J[Final G-code to printer / SD / network]
```

The layer slicing stage computes, for each layer height $z_i$, the closed polygons formed by intersecting the triangle mesh with the plane $z = z_i$. Layer sample height is commonly taken at the layer midpoint:

$$z_i = z_0 + \left(i + \tfrac{1}{2}\right)h$$

where $h$ is the layer height and $z_0$ is the first-layer offset (slicer behavior varies; some sample at the top of the layer).

### The Slicer Ecosystem

#### Major FFF/FDM Slicers

| Slicer | License / Model | Lineage | Notable Strengths |
| --- | --- | --- | --- |
| Cura (UltiMaker) | Open source (LGPL-3.0) | Independent | Large plugin ecosystem, built-in "Post Processing" plugin, wide printer profile library |
| PrusaSlicer | Open source (AGPL-3.0) | Slic3r | Variable layer height, paint-on supports and seams, organic supports, strong profile system, built-in post-processing script setting |
| OrcaSlicer | Open source (AGPL-3.0) | Bambu Studio → PrusaSlicer | Calibration tools (flow, pressure advance, temp towers), broad multi-vendor printer support |
| Bambu Studio | Open source (AGPL-3.0) | PrusaSlicer | Tight integration with Bambu Lab printers, AMS multi-material workflow |
| SuperSlicer | Open source (AGPL-3.0) | PrusaSlicer | Extra tuning options, calibration helpers |
| Slic3r | Open source (AGPL-3.0) | Original | Historical reference implementation |
| Simplify3D | Commercial | Independent | Process-based multi-region settings, custom scripting field |
| KISSlicer | Freemium | Independent | Fast, configurable, historically popular for multi-extruder |
| IdeaMaker | Free, proprietary | Raise3D | Printer-agnostic with Raise3D tuning |
| MatterControl | Open source | MatterHackers | Integrated design and slicing |

Licensing and feature sets change across releases; verify against current project documentation.

#### Non-FFF Slicers

| Technology | Representative Tools | Output |
| --- | --- | --- |
| Resin (MSLA/DLP) | ChiTuBox, Lychee Slicer, PrusaSlicer (SLA mode), UVtools | Vendor-specific layer-image archives (e.g., `.ctb`, `.photon`, `.sl1`) |
| SLS/MJF | Vendor software (e.g., Materialise Magics, Formlabs PreForm for SLS) | Nesting and build files |
| Metal PBF | Vendor-specific (e.g., Materialise Magics, Autodesk Netfabb) | Scan-strategy and build files |
| Large-format / robotic | Custom Python/C++ slicers, Grasshopper-based tools | Robot or CNC-style G-code |

Resin slicers do not emit G-code in the usual sense; they produce layer bitmaps plus exposure parameters. Post-processing for resin is usually done in tools such as UVtools rather than via text scripts.

#### Slicer Engines and Libraries

- **CuraEngine**: The C++ backend of Cura, invoked as a command-line tool with JSON settings definitions.
- **libslic3r**: The core C++ library used by Slic3r and its derivatives.
- **Programmatic and research slicers**: Libraries and frameworks that expose slicing to code (for example, Python-based toolpath generators, Grasshopper plugins, and non-planar slicing research tools). Maturity and maintenance status vary widely.

#### Firmware Dialects and Their Impact

Slicers must emit G-code compatible with the target firmware. Key dialect differences:

| Firmware | Typical Characteristics |
| --- | --- |
| Marlin | Widely used; supports `M600` filament change, `M117` LCD messages, linear advance via `M900` |
| Klipper | Macro-based (`gcode_macro`), uses `SET_PRESSURE_ADVANCE`, `START_PRINT`/`END_PRINT` macros called from slicer start/end G-code |
| RepRapFirmware | Uses `M572` for pressure advance, `M98` for macro calls, config via `config.g` |
| Bambu firmware | Closed ecosystem; relies on slicer-emitted headers and special comments; G-code partially proprietary |

Using the wrong flavor setting in the slicer (for example, Marlin vs. Klipper) can produce incorrect temperature or extrusion commands. Always confirm the G-code flavor option in printer settings.

### G-code Structure and Anchors for Scripts

A typical slicer-generated G-code file contains a header, start G-code, per-layer content, and end G-code. Post-processing scripts rely on **anchors**: layer-change comments, feature-type comments, and metadata lines.

```gcode
; generated by PrusaSlicer 2.x
; layer_height = 0.2
M104 S215          ; set nozzle temp
M140 S60           ; set bed temp
G28                ; home
;LAYER_CHANGE
;Z:0.2
;HEIGHT:0.2
G1 Z0.2 F1200
;TYPE:Perimeter
G1 X50 Y50 E0.5 F1800
```

Common anchors:

- `;LAYER_CHANGE`, `;Z:<value>`, `;HEIGHT:<value>` (PrusaSlicer-family)
- `;LAYER:<n>` (Cura)
- `;TYPE:<feature>` or `;FEATURE:<feature>` (feature type markers; naming differs per slicer)
- `; filament used [mm] = ...` and `; estimated printing time = ...` (statistics; formats differ per slicer)

Anchor naming and format are not standardized and can change between versions. [Inference] Scripts that rely on exact comment strings will need maintenance when the slicer updates.

### Post-Processing Mechanisms by Slicer

#### PrusaSlicer, OrcaSlicer, SuperSlicer, Bambu Studio

These slicers provide a **Post-processing scripts** field (under Print Settings → Output options). Each line is a command that is executed after G-code export. The slicer appends the path to the temporary G-code file as the final argument and passes slicer settings through environment variables.

- Environment variables use the prefix `SLIC3R_` followed by the setting key in upper case (for example, `SLIC3R_LAYER_HEIGHT`, `SLIC3R_NOZZLE_DIAMETER`).
- The script must modify the file in place (or write over the path it was given).
- The original G-code location can be retrieved from `SLIC3R_PP_OUTPUT_NAME`, and the host type from `SLIC3R_PP_HOST` (variable availability varies by version).
- A nonzero exit code is treated as a failure and surfaces an error to the user.

On Windows, the interpreter path must be given explicitly (for example, the full path to `python.exe`) because the slicer does not necessarily inherit the user shell environment. Paths with spaces require quoting.

#### Cura

Cura has a built-in **Post Processing** plugin (Extensions → Post Processing → Modify G-Code) that offers a library of scripts (pause at height, insert G-code at layer, filament change, search-and-replace, tweak at Z, and others). Users can also drop custom Python scripts into the `scripts` folder of the Cura configuration directory. Custom scripts subclass `Script` and implement `getSettingDataString()` and `execute(data)`, where `data` is a list of strings, one per layer chunk.

#### Simplify3D

Simplify3D provides an **Additional terminal commands for post processing** field in the Scripts tab, using `{REPLACE "..." "..."}` for regex-style replacement and `[output_filepath]` as the placeholder for the G-code path. Custom scripts can be called with that placeholder.

### Writing a Post-Processing Script

#### Design Principles

- **Operate on text, not geometry.** A script sees only G-code, so it cannot re-slice or recompute collision information.
- **Idempotency.** Running the script twice on the same file should not double-apply changes. Use a marker comment (for example, `; POSTPROCESSED`) and exit early if present.
- **Preserve unknown content.** Only rewrite lines you understand; pass others through unchanged.
- **Atomic writes.** Write to a temporary file and rename it over the original so a crash does not leave a truncated G-code file.
- **Fail loudly.** Exit with a nonzero status and a message on stderr on parse errors.
- **Respect units and modes.** Track `G90/G91` (absolute/relative positioning) and `M82/M83` (absolute/relative extrusion) when modifying coordinates or extrusion values.

#### Example 1: Layer-Triggered Pause (Python)

This script inserts a pause (`M601` or `PAUSE`) before a specified layer for tasks such as embedding magnets or swapping filament manually.

```python
#!/usr/bin/env python3
"""Insert a pause command before a target layer in PrusaSlicer-style G-code."""
import os
import re
import sys
import tempfile

TARGET_LAYER_Z = float(os.environ.get("PAUSE_Z", "5.0"))   # mm
PAUSE_CMD = os.environ.get("PAUSE_CMD", "M601")             # Prusa/Marlin; Klipper often uses PAUSE
MARKER = "; POSTPROCESSED_PAUSE"

z_re = re.compile(r"^;Z:([0-9.]+)")

def main(path: str) -> int:
    with open(path, "r", encoding="utf-8") as f:
        lines = f.readlines()

    if any(MARKER in ln for ln in lines):
        return 0  # already processed

    out, inserted = [], False
    for i, ln in enumerate(lines):
        m = z_re.match(ln)
        if m and not inserted and float(m.group(1)) >= TARGET_LAYER_Z:
            out.append(f"{MARKER}\n")
            out.append(f"M117 Insert hardware\n")
            out.append(f"{PAUSE_CMD}\n")
            inserted = True
        out.append(ln)

    if not inserted:
        sys.stderr.write("Target Z not found; no pause inserted.\n")
        return 1

    fd, tmp = tempfile.mkstemp(dir=os.path.dirname(path))
    with os.fdopen(fd, "w", encoding="utf-8") as f:
        f.writelines(out)
    os.replace(tmp, path)
    return 0

if __name__ == "__main__":
    sys.exit(main(sys.argv[1]))
```

**Output**

After processing, the G-code contains the marker, an LCD message, and the pause command immediately before the first layer whose `;Z:` value reaches the target. Whether the pause command is honored depends on firmware configuration.

#### Example 2: Reading Slicer Settings from Environment Variables

```python
#!/usr/bin/env python3
import os
import sys

path = sys.argv[1]
layer_h = float(os.environ.get("SLIC3R_LAYER_HEIGHT", "0.2"))
nozzle  = float(os.environ.get("SLIC3R_NOZZLE_DIAMETER", "0.4").split(",")[0])

banner = f"; PP: layer_height={layer_h} nozzle={nozzle}\n"

with open(path, "r+", encoding="utf-8") as f:
    content = f.read()
    f.seek(0)
    f.write(banner + content)
    f.truncate()
```

Multi-extruder settings are provided as comma-separated lists, so values must be split and indexed.

#### Example 3: Cura Custom Post-Processing Script

```python
from ..Script import Script

class AddLayerComment(Script):
    def getSettingDataString(self):
        return """{
            "name": "Add Layer Comment",
            "key": "AddLayerComment",
            "metadata": {},
            "version": 2,
            "settings": {
                "text": {
                    "label": "Comment text",
                    "type": "str",
                    "default_value": "CHECKPOINT"
                }
            }
        }"""

    def execute(self, data):
        text = self.getSettingValueByKey("text")
        for i, layer in enumerate(data):
            if ";LAYER:" in layer:
                data[i] = layer + f"; {text}\n"
        return data
```

The Cura scripting API has changed across major versions, so verify against the installed version's bundled scripts.

#### Example 4: Regex Search-and-Replace for Firmware Macros

Replace a slicer-emitted `M600` with a Klipper macro call:

```python
import re, sys

path = sys.argv[1]
with open(path, "r", encoding="utf-8") as f:
    text = f.read()

text = re.sub(r"(?m)^M600.*$", "FILAMENT_CHANGE", text)

with open(path, "w", encoding="utf-8") as f:
    f.write(text)
```

### Common Post-Processing Use Cases

| Use Case | Technique | Risk |
| --- | --- | --- |
| Pause or filament change at layer | Insert `M600`/`M601`/`PAUSE` at `;Z:` or `;LAYER:` anchor | Wrong anchor or off-by-one layer |
| Firmware macro translation | Regex replace of start/end blocks or commands | Missed command variants |
| Metadata injection | Write comments for OctoPrint/Moonraker/Mainsail thumbnails and print statistics | Parsers expect exact formats |
| Time and filament estimation correction | Recompute totals with measured acceleration profiles | Estimates remain approximate |
| Temperature or fan tweaks by height | Insert `M104`/`M106` at specific Z | Interaction with firmware PID and cooling |
| Z-hop or retraction rewriting | Rewrite `G1 E-` and `G1 Z` sequences | Can break relative-extrusion state |
| Arc fitting (`G2`/`G3`) | Convert short linear segments to arcs to reduce G-code size | Firmware must support arcs |
| Bed-mesh or adaptive purge | Compute bounding box of print and pass to start macro | Requires correct parsing of all moves |
| Multi-material purge optimization | Reduce purge volumes based on color pair | Color bleed if over-reduced |
| Non-planar or spiral variants | Modify Z per move for ironing or non-planar finishing | High collision risk; [Speculation] experimental and printer-specific |
| Input shaping or calibration injection | Insert test commands at layers | Firmware-dependent |

### Bounding Box Extraction Example

Computing the print bounding box from G-code lets a script pass print extents to a Klipper adaptive-mesh macro.

```python
import re, sys

xs, ys = [], []
x_re = re.compile(r"X([-+]?\d*\.?\d+)")
y_re = re.compile(r"Y([-+]?\d*\.?\d+)")

with open(sys.argv[1]) as f:
    for line in f:
        if line.startswith(("G0", "G1")) and "E" in line:  # extruding moves only
            mx, my = x_re.search(line), y_re.search(line)
            if mx: xs.append(float(mx.group(1)))
            if my: ys.append(float(my.group(1)))

print(f"min=({min(xs)}, {min(ys)}) max=({max(xs)}, {max(ys)})")
```

This approach assumes absolute positioning and that each extruding move carries explicit coordinates; modal G-code (where an axis word is omitted because it is unchanged) requires tracking the current position.

### Extrusion Accounting

When scripts modify extrusion, the filament length for a move must remain consistent with line width $w$, layer height $h$, and segment length $L$. The extruded filament length is approximately:

$$E = \frac{w \cdot h \cdot L}{\pi (d_f / 2)^2} \cdot k$$

where $d_f$ is the filament diameter (commonly 1.75 mm) and $k$ is the extrusion multiplier (flow ratio). Slicers differ in the cross-section model for the extruded bead (for example, a rectangle with rounded ends rather than a plain rectangle), so this expression is a first-order estimate and not an exact reproduction of any specific slicer's output.

If a script splits a segment into $n$ pieces, each piece should receive $E/n$ proportionally to its length to preserve total flow.

### Toolchain Integration

#### Print Farm and Host Software

- **OctoPrint**: Plugins can run scripts on upload; its G-code script hooks (before/after print, pause/resume) are separate from slicer-side post-processing.
- **Moonraker/Klipper**: Supports metadata extraction from slicer comments, and macros called from G-code replace many post-processing needs.
- **Version control and CI**: Store profiles (`.ini`, `.json`, `.3mf` project files) and scripts in Git; run headless slicing in CI for reproducibility.

#### Headless and Command-Line Slicing

Most slicers can run without a GUI, enabling automation:

```bash
# PrusaSlicer example (flags may vary by version)
prusa-slicer --export-gcode --load config.ini --output out.gcode part.stl

# CuraEngine example (requires definition JSON files)
CuraEngine slice -j printer.def.json -l part.stl -o out.gcode
```

Command-line arguments differ across releases and builds; consult the installed version's `--help` output.

### Pitfalls and Best Practices

**Key Points**

- Always test scripts on a short, low-risk print or in a G-code viewer before using them on a long job.
- Keep scripts version-pinned alongside slicer profiles, since anchor strings and G-code formatting can change between slicer versions.
- Track positioning mode and extrusion mode when inserting moves. Inserting an absolute move inside a relative-mode section can crash the nozzle into the part.
- Never rely on line numbers; use anchors or state tracking.
- Do not strip comments blindly; hosts and thumbnails may require them.
- Validate output with a G-code simulator or a visualizer such as a layer-preview tool.
- Make scripts configurable by environment variables or command-line flags instead of hard-coded constants.
- Respect machine safety limits. A script that raises temperature, speed, or acceleration beyond firmware limits can cause printer damage; behavior varies by firmware configuration.

**Common Failure Modes**

| Symptom | Likely Cause |
| --- | --- |
| Script runs but file unchanged | Script wrote to a different path than the one the slicer passed |
| Slicer reports post-processing error | Nonzero exit, missing interpreter, or unquoted path with spaces |
| Print stops at wrong height | Anchor matched earlier layer, or first layer height offset not accounted for |
| Over- or under-extrusion after processing | Extrusion mode (`M82`/`M83`) not tracked during rewrites |
| Thumbnails or stats missing in host UI | Script removed or reordered required metadata comments |
| Crash at start of print | Start G-code modified so required homing or leveling was skipped |

### Practical Workflow

1. Slice the part and inspect the generated G-code to identify the available anchors.
2. Prototype the script against a saved G-code file from the command line.
3. Add idempotency markers and error handling.
4. Wire it into the slicer's post-processing field using absolute interpreter and script paths.
5. Slice again and verify the diff between pre- and post-processed output.
6. Preview in a G-code visualizer, then run a short test print.
7. Archive the script and slicer profile together for reproducibility.

**Conclusion**

The slicer ecosystem spans open-source and commercial tools whose differing G-code dialects, comment conventions, and configuration systems shape what automation is possible. Post-processing scripts extend slicer functionality by transforming the emitted G-code, but they inherit the fragility of text-based anchors and firmware assumptions. Reliable scripts track machine state, remain idempotent, write atomically, and are version-controlled with their slicer profiles.

**Related Topics**

- G-code dialects and firmware command references (Marlin, Klipper, RepRapFirmware)
- Klipper macros and Jinja templating for start/end G-code
- Pressure advance and linear advance calibration
- Variable layer height and adaptive slicing
- Arc fitting and G-code compression
- Non-planar and multi-axis toolpath generation
- Multi-material purge tower and wipe-tower optimization
- G-code visualization and simulation tools
- Headless slicing and CI-driven print preparation
- Resin slicer post-processing with layer-bitmap tools