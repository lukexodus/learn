## G Code Dialects and Machine Control Languages


### Overview

**G-code** is the de facto programming language for numerically controlled machines. A G-code program is a sequence of text **blocks** (lines), each containing **words** made of a letter address and a numeric value (for example `G1`, `X10.5`, `F1200`). The controller interprets these words as motion commands, machine state changes or auxiliary actions.

G-code is standardized only loosely. The original reference is **RS-274** (EIA RS-274-D, later RS-274-NGC), and ISO 6983 defines a similar basic word format. In practice, every controller firmware implements its own **dialect**: the same word may behave differently, require different parameters or not exist at all. In additive manufacturing (AM), this matters because a slicer must emit code matched to the target firmware's dialect, and many AM processes (powder bed fusion, vat photopolymerization, material jetting) do not use G-code at all, relying on proprietary layer-based build files instead.

Two refreshers before going further:

- **Slicer:** software that converts a 3D model (typically a mesh) into layers and toolpaths, then serializes those toolpaths into machine instructions.
- **Firmware:** the embedded software on the printer's controller board that parses instructions, plans motion and drives motors, heaters and other actuators.

**Key Points**

- G-code is a family of dialects, not one language. Always verify behavior against the target firmware's documentation [version-dependent].
- In AM, **G-codes** (prefix `G`) mostly command motion and coordinate modes, while **M-codes** (prefix `M`) command machine functions such as heaters, fans and spindles. Firmware-specific extensions are common.
- Motion in FFF/FDM is Cartesian coordinates plus an extruder axis `E`, and the slicer typically computes extrusion amounts, so the correct interpretation of `E` (absolute or relative) is critical.
- Non-G-code control languages exist for AM: laser scan-vector formats, layer image stacks, and vendor-specific binary build files.
- G-code carries no geometry guarantees: it is a low-level, machine-specific instruction stream with no units checking, no collision detection and no semantic information about the original design.

### Anatomy of a G-code Program

#### Block and Word Syntax

```plaintext
N10 G1 X50.000 Y25.500 E1.2345 F1800 ; comment text
```

| Element | Meaning |
| --- | --- |
| `N10` | Optional line (sequence) number |
| `G1` | Preparatory word: linear move |
| `X50.000 Y25.500` | Target coordinates |
| `E1.2345` | Extruder axis position or increment |
| `F1800` | Feedrate (typically mm/min in most AM firmware) |
| `; comment text` | Comment to end of line (semicolon style) |

Comment syntax varies by dialect: semicolons are common in AM firmware, while parentheses `( ... )` are standard in RS-274 and LinuxCNC.

Optional features that vary across firmware:

- **Line numbers and checksums:** Marlin-style streaming protocols can append `*checksum` after a line number for serial error detection.
- **Modal behavior:** many words are **modal**, meaning they stay in effect until changed. For example, after `G90` (absolute positioning), all later coordinates are absolute until `G91` is issued.
- **Case and spacing:** most firmware accepts uppercase only or is case-insensitive; spacing rules differ.

#### Common Core Words

| Word | Function | Notes |
| --- | --- | --- |
| `G0` | Rapid (non-extruding) move | Often treated identically to `G1` in AM firmware |
| `G1` | Controlled linear move | Can include `E` for extrusion |
| `G2` / `G3` | Clockwise / counterclockwise arc | Parameters `I`, `J` (center offsets) or `R` (radius); support varies [version-dependent] |
| `G4` | Dwell | `P` is typically milliseconds, `S` seconds in many firmwares; units differ by dialect |
| `G20` / `G21` | Inches / millimeters | AM is almost always `G21` |
| `G28` | Home axes | Some dialects use different homing codes |
| `G90` / `G91` | Absolute / relative positioning | Whether `G90`/`G91` also affect `E` varies by firmware |
| `G92` | Set current position | Frequently used as `G92 E0` to reset the extruder counter |
| `M82` / `M83` | Extruder absolute / relative mode | Marlin-family convention |

### Dialect Landscape in AM

#### Major Firmware Families

| Dialect / Firmware | Typical Use | Distinguishing Traits |
| --- | --- | --- |
| **Marlin** | Widely used open-source FFF firmware | Large M-code set; linear advance (`M900`, version-dependent), bed leveling (`G29`), `M104`/`M109` temperature control |
| **Klipper** | Host-driven FFF firmware | Accepts standard G-codes plus **extended commands** (named macros such as `START_PRINT`), configured through Jinja2-templated macros |
| **RepRapFirmware (Duet)** | Networked controllers | Supports G-code meta commands (conditionals, variables, loops in macros), `M98` macro calls, tool-based configuration |
| **Smoothieware** | 32-bit controller firmware | Marlin-like syntax with configuration-file-driven behavior |
| **Prusa Firmware / PrusaLink** | Prusa printers | Marlin-derived with vendor extensions |
| **LinuxCNC (RS-274/NGC)** | Open-source CNC, sometimes hybrid machines | Parametric programming (`#<var>`), O-word subroutines, canned cycles |
| **Grbl** | Small CNC and laser machines | Streamlined subset, `$` settings commands, common in laser engravers |
| **FANUC / Siemens / Heidenhain** | Industrial CNC and hybrid additive-subtractive | Proprietary extensions, canned cycles, conversational programming |

Which firmware features exist, and under which command names, changes between versions and board builds, so verify against the exact release you are targeting [version-dependent].

#### Example Dialect Differences

The same intent can be expressed differently depending on firmware:

| Intent | Marlin-style | Klipper | RepRapFirmware |
| --- | --- | --- | --- |
| Set hotend temperature, no wait | `M104 S210` | `M104 S210` | `G10 P0 S210` (tool temperature) or `M104` (compatibility) |
| Set hotend temperature, wait | `M109 S210` | `M109 S210` | `M109 S210` or `M116` |
| Set bed temperature, wait | `M190 S60` | `M190 S60` | `M190 S60` |
| Start-of-print routine | Inline G-code in start script | `START_PRINT BED=60 EXTRUDER=210` macro | Macro file (e.g., `0:/sys/start.g`) called with `M98` |
| Pressure/linear advance | `M900 K0.05` (build-dependent) | `SET_PRESSURE_ADVANCE ADVANCE=0.05` | `M572 D0 S0.05` |
| Firmware retraction | `G10` / `G11` (if enabled) | `G10` / `G11` or macro (if configured) | `G10` / `G11` |

Command names in the table reflect common conventions and may differ across versions and configurations [version-dependent].

### Coordinate and Extrusion Modes

#### Absolute vs. Relative Positioning

Under **absolute** mode (`G90`), each coordinate is a position in the work coordinate system. Under **relative** mode (`G91`), each coordinate is an increment from the current position.

For extruders, a common problem is the interaction between the positioning mode for XYZ and the mode for `E`:

- In **Marlin-family** firmware, `M82` / `M83` selects absolute or relative extrusion. `G90` and `G91` historically affect XYZ and, in some versions, also set the extruder mode [version-dependent].
- In **Klipper**, `M82` / `M83` work as in Marlin and `G90` / `G91` have behavior that must be verified in the version used.

A mismatch between the slicer's assumption and the firmware's mode causes extrusion that is wildly over- or under-extruded or a complete stall.

#### Extrusion Calculation

Slicers compute the `E` value from the volume of material that must be deposited over each move. For a segment of length $L$, extrusion line width $w$, layer height $h$ and filament diameter $d_f$, a common approximation with rounded-rectangle cross-section is:

$$A_{\text{line}} \approx h\,(w - h) + \pi \left(\tfrac{h}{2}\right)^2$$

The required filament length is then:

$$E = \frac{A_{\text{line}} \, L \, k}{\pi (d_f/2)^2}$$

where $k$ is the flow multiplier (extrusion multiplier) accounting for material and calibration.

**Example**

A 40 mm move with $w = 0.45$ mm, $h = 0.2$ mm, $d_f = 1.75$ mm and $k = 1.0$:

$$A_{\text{line}} \approx 0.2(0.45 - 0.2) + \pi(0.1)^2 = 0.05 + 0.0314 = 0.0814\ \text{mm}^2$$



$$E = \frac{0.0814 \times 40 \times 1.0}{\pi (0.875)^2} = \frac{3.256}{2.405} \approx 1.354\ \text{mm}$$

**Output**

```plaintext
G1 X40.000 E1.354 F1800
```

Slicers may use different cross-section models (for example, a plain rectangle $h \cdot w$), so the exact `E` values differ between slicers. The formula above is one common approach, not a universal standard.

### A Complete FFF Program Skeleton

**Example**

```plaintext
; ---- Header (slicer metadata, comment only) ----
; generated by: example-slicer 1.0
; layer_height = 0.2
; filament_diameter = 1.75

; ---- Start script ----
G21                 ; millimeters
G90                 ; absolute XYZ
M82                 ; absolute extrusion
M140 S60            ; set bed temp (no wait)
M104 S210           ; set hotend temp (no wait)
G28                 ; home all axes
M190 S60            ; wait for bed
M109 S210           ; wait for hotend
G92 E0              ; reset extruder position
G1 Z0.3 F600        ; move to first layer height
G1 X10 Y10 F3000
G1 X100 Y10 E10 F1200   ; prime line

; ---- Layer 1 ----
;LAYER:0
G1 Z0.2 F600
G1 X50 Y50 F3000
G1 X80 Y50 E1.5 F1200
G1 X80 Y80 E3.0
G1 X50 Y80 E4.5
G1 X50 Y50 E6.0

; ---- Retraction and travel ----
G1 E4.0 F2400       ; retract
G0 X20 Y20 F6000    ; travel
G1 E6.0 F2400       ; un-retract

; ---- End script ----
M104 S0             ; hotend off
M140 S0             ; bed off
M107                ; fan off
G91                 ; relative
G1 Z10 F600         ; lift
G90                 ; back to absolute
G28 X0 Y0           ; park
M84                 ; disable steppers
```

Specific values and the presence of each command depend on the target firmware and printer.

### M-Code Reference for AM

| Code | Typical Function | Notes |
| --- | --- | --- |
| `M104` / `M109` | Set hotend temperature / set and wait | `S` is the target in °C; `T` selects tool in multi-extruder setups |
| `M140` / `M190` | Set bed temperature / set and wait | Chamber heating often uses `M141` / `M191` [version-dependent] |
| `M106` / `M107` | Fan on (with `S` speed 0-255) / off | Fan index `P` varies |
| `M82` / `M83` | Extruder absolute / relative | See extrusion modes above |
| `M84` | Disable steppers | May accept axis arguments |
| `M114` | Report current position | Useful for debugging |
| `M115` | Report firmware information | Used by host software to detect capabilities |
| `M201` / `M203` / `M204` / `M205` | Max acceleration / max feedrate / acceleration profiles / jerk or junction settings | Semantics change between Marlin versions and Klipper [version-dependent] |
| `M220` / `M221` | Speed factor / flow factor override | Percent |
| `M600` | Filament change | Pause and prompt sequence; behavior is firmware- and configuration-dependent |
| `M900` / `M572` | Linear / pressure advance | Firmware-specific as shown above |

### Control Flow Between Host and Controller

```mermaid
flowchart LR
    A[Slicer] -->|G-code file| B[Host software or storage]
    B -->|Stream lines or file read| C[Firmware parser]
    C --> D[Command queue]
    D --> E[Motion planner]
    E --> F[Stepper driver pulses]
    C --> G[Heater and fan control loops]
    F --> H[Machine axes]
    G --> I[Hotend, bed, fans]
    C -->|ok or error response| B
```

The motion planner applies acceleration limits, junction (cornering) rules and lookahead across multiple queued blocks. These planner parameters mean the actual motion differs from a naive reading of the programmed feedrates, which is why the same G-code can produce different print times and quality on different firmware.

### Illustration: Dialect Positioning

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 260" width="760" height="260" font-family="sans-serif" font-size="12">
<title>G-code dialect landscape (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-size="14" font-weight="bold">G-code Dialect Landscape (svg_diagram)</text>
<rect x="250" y="40" width="260" height="50" rx="6" fill="#e8f0fe" stroke="#335" />
<text x="380" y="62" text-anchor="middle">RS-274 / ISO 6983</text>
<text x="380" y="78" text-anchor="middle">common ancestry</text>
<line x1="320" y1="90" x2="130" y2="140" stroke="#444" stroke-width="1.5" />
<line x1="380" y1="90" x2="380" y2="140" stroke="#444" stroke-width="1.5" />
<line x1="440" y1="90" x2="630" y2="140" stroke="#444" stroke-width="1.5" />
<rect x="30" y="140" width="200" height="60" rx="6" fill="#e6f4ea" stroke="#353" />
<text x="130" y="165" text-anchor="middle">Open-source AM firmware</text>
<text x="130" y="183" text-anchor="middle">Marlin, Klipper, RRF</text>
<rect x="280" y="140" width="200" height="60" rx="6" fill="#fff4e5" stroke="#653" />
<text x="380" y="165" text-anchor="middle">Open CNC controllers</text>
<text x="380" y="183" text-anchor="middle">LinuxCNC, Grbl</text>
<rect x="530" y="140" width="200" height="60" rx="6" fill="#fce8e6" stroke="#533" />
<text x="630" y="165" text-anchor="middle">Industrial CNC</text>
<text x="630" y="183" text-anchor="middle">FANUC, Siemens, Heidenhain</text>
<text x="380" y="235" text-anchor="middle" fill="#555">Each branch adds its own commands, macros and parameter conventions</text>
</svg>

### Post-Processing and Dialect Translation

A **post-processor** converts a neutral toolpath representation into the exact text a specific controller expects. In AM there are three common approaches:

1. **Slicer printer profiles:** the slicer exposes a firmware flavor setting (for example Marlin, Klipper, RepRap) that changes output syntax such as extrusion modes, retraction commands and temperature commands.
2. **Start and end scripts:** user-editable G-code snippets inserted before and after the toolpath, often with placeholders (variables) substituted by the slicer.
3. **Custom post-processing scripts:** scripts executed on the finished G-code file to rewrite commands, insert pauses, convert arcs or adjust units.

**Example**

A short Python post-processor that converts absolute extrusion to relative extrusion. It illustrates the logic; it handles only simple `G0`/`G1` lines and does not account for `G92 E` resets inside the file other than the basic case shown.

```python
import re
import sys

E_RE = re.compile(r"\bE(-?\d+\.?\d*)")

def to_relative_extrusion(lines):
    out = ["M83 ; relative extrusion"]
    last_e = 0.0
    for line in lines:
        body = line.split(";", 1)[0].strip()
        if body.startswith("M82"):
            continue
        if body.startswith("G92") and "E" in body:
            m = E_RE.search(body)
            last_e = float(m.group(1)) if m else 0.0
            out.append(line.rstrip("\n"))
            continue
        if body.startswith(("G0", "G1")):
            m = E_RE.search(body)
            if m:
                new_e = float(m.group(1))
                delta = new_e - last_e
                last_e = new_e
                line = E_RE.sub(f"E{delta:.5f}", line, count=1)
        out.append(line.rstrip("\n"))
    return out

if __name__ == "__main__":
    with open(sys.argv[1]) as f:
        result = to_relative_extrusion(f.readlines())
    with open(sys.argv[2], "w") as f:
        f.write("\n".join(result) + "\n")
```

A production post-processor also needs to track modal state such as `G90`/`G91`, unit changes, and firmware-specific retraction commands.

### Arc Commands and Compression

`G2` / `G3` arcs replace many short line segments with one command, reducing file size and controller load. An arc in the XY plane is defined by endpoint $(X, Y)$ and either center offsets $(I, J)$ measured from the start point, or a radius $R$.

For a start point $(x_0, y_0)$ and center offsets $(I, J)$, the arc center is $(x_0 + I, y_0 + J)$ and the radius is:

$$r = \sqrt{I^2 + J^2}$$

**Example**

```plaintext
G1 X10 Y0
G3 X0 Y10 I-10 J0 E5.0 F1800   ; counterclockwise quarter arc, center at (0, 0)
```

Here the center is $(10 - 10, 0 + 0) = (0, 0)$ and $r = 10$ mm. The endpoint $(0, 10)$ lies on the same circle, so the arc is valid. Controllers typically reject an arc if the start and end radii differ by more than a tolerance. Arc support, the plane-selection words (`G17`/`G18`/`G19`) and whether `E` is interpolated along the arc depend on firmware and version [version-dependent].

Arc fitting (converting runs of short segments into arcs) is performed by some slicers or post-processing tools. It reduces serial and parser load, but its benefits depend on the firmware's arc implementation and segmenting behavior [Unverified for any specific machine].

### Streaming and Transport

| Method | Description | Considerations |
| --- | --- | --- |
| SD card / internal storage | Controller reads file locally | No host dependency during print; limited ability to reconfigure mid-print |
| USB serial streaming | Host sends one line at a time and waits for `ok` | Line throughput can limit very dense toolpaths |
| Network (HTTP, WebSocket, vendor API) | Upload a file; controller runs it | Authentication and transport differ per firmware |
| Binary G-code (e.g., compact binary containers) | Compressed, checksummed representation of the same commands | Reduces size and parse load; requires compatible firmware and slicer [version-dependent] |

### Non-G-code Machine Control Languages in AM

Many industrial AM processes bypass G-code entirely, because layer-wise scanning or imaging is a different control problem from continuous path motion.

| Process Family | Typical Control Data | Description |
| --- | --- | --- |
| **Powder bed fusion (laser)** | Scan vector files (vendor-specific; formats such as CLI/SLI, and proprietary containers) | Layer-by-layer sets of polylines (contours and hatches) with per-vector laser parameters |
| **Electron beam melting** | Proprietary build files | Beam path and power settings per layer |
| **Vat photopolymerization (DLP/LCD/mask-based)** | Image stacks or proprietary packages (e.g., zipped layer images plus a settings file) | Each layer is a raster image; exposure time and lift motion are stored as parameters |
| **Vat photopolymerization (laser SLA)** | Scan vector or proprietary build files | Similar to laser PBF vector formats |
| **Material jetting / binder jetting** | Raster slices with per-nozzle or per-pixel data | Controlled by print head firmware and vendor RIP software |
| **Directed energy deposition (DED) and hybrid machines** | G-code on industrial CNC dialects, sometimes with CAM-generated 5-axis code | Uses canned cycles, tool-center-point control and kinematic transformations |
| **Robotic AM** | Robot programming languages (e.g., KRL, RAPID) or ROS-based interfaces | Vendor-specific; toolpaths are converted to joint or Cartesian robot instructions |

The **Common Layer Interface (CLI)** is an older, widely recognized format for layer-based vector data in laser-based systems, and variants extend it with additional parameters. Formats and extensions differ by machine manufacturer, so the machine vendor's documentation is authoritative [version-dependent].

### Safety and Validation

G-code executes motion and heat with no built-in checking of intent. Common hazards and verification practices:

| Risk | Cause | Mitigation |
| --- | --- | --- |
| Crash into bed or fixture | Wrong Z offset, wrong units, missing homing | Dry-run with the heater off, review the first layers in a simulator |
| Thermal runaway or overheating | Wrong temperature words or missing safety configuration | Rely on firmware thermal protection; do not disable it; verify `S` values before running |
| Over- or under-extrusion | Wrong extruder mode (`M82`/`M83`), flow multiplier or filament diameter | Inspect the start of the file; print a calibration shape |
| Out-of-bounds moves | Wrong bed size or origin in the slicer profile | Check the bounding box of toolpath coordinates against machine limits |
| Dialect mismatch | Slicer firmware flavor different from controller | Match the flavor setting to the firmware and its version |
| Unsafe macros | Third-party macros with side effects | Read macros before running; test with heaters off |

Behavior in all of these cases depends on the specific machine, firmware version and configuration, and no software check substitutes for supervised first runs on a new machine or profile.

**Example**

A small bounds check in Python for a rectangular build volume. It reads only `G0`/`G1` coordinates and assumes absolute positioning, so it will misjudge files that switch to relative mode.

```python
import re

AXIS = re.compile(r"\b([XYZ])(-?\d+\.?\d*)")

def check_bounds(path, x_max=220, y_max=220, z_max=250):
    violations = []
    pos = {"X": 0.0, "Y": 0.0, "Z": 0.0}
    limits = {"X": x_max, "Y": y_max, "Z": z_max}
    with open(path) as f:
        for n, line in enumerate(f, 1):
            body = line.split(";", 1)[0]
            if not body.strip().startswith(("G0", "G1")):
                continue
            for axis, val in AXIS.findall(body):
                pos[axis] = float(val)
                if pos[axis] < 0 or pos[axis] > limits[axis]:
                    violations.append((n, axis, pos[axis]))
    return violations

for n, axis, value in check_bounds("job.gcode"):
    print(f"Line {n}: {axis}={value} outside build volume")
```

### Best Practices

- **Match the slicer's firmware flavor and version** to the target controller, and keep a record of both with each job.
- **Read the start and end scripts** of every profile before first use, especially when importing profiles from third parties.
- **Make units, positioning mode and extrusion mode explicit** at the top of every program (`G21`, `G90`, `M82` or `M83`) rather than trusting power-on defaults.
- **Use firmware-native macros** (such as Klipper macros or RRF macro files) for start and end sequences, which keeps machine-specific logic out of the slicer.
- **Simulate or preview** the G-code in a toolpath viewer, and compare the previewed bounding box and layer count with the intended part.
- **Keep the firmware's safety features enabled**, including thermal protection and min/max endstops or software limits.
- **For layer-based and vector processes,** treat the vendor's build preparation software as the source of truth, and archive the build file together with the parameter set used.

### Conclusion

G-code is a shared ancestry rather than a single standard, and each firmware implements its own commands, modal behavior and extensions. Successful additive manufacturing depends on matching the slicer output to the controller dialect, being explicit about units and positioning and extrusion modes, and validating toolpaths before running them. Beyond FFF, many AM processes use scan-vector files, raster layer stacks or robot programs that sit outside the G-code family, so the control language is always determined by the machine and process.

**Related Topics**

- Slicer algorithms: toolpath generation, perimeters, infill and seam placement
- Motion planning: acceleration, jerk, junction deviation and lookahead
- Pressure advance and linear advance models
- Firmware configuration: Marlin `Configuration.h`, Klipper `printer.cfg`, RepRapFirmware `config.g`
- Klipper and RepRapFirmware macro programming and conditional G-code
- Binary G-code and streaming protocols
- CLI and scan-vector formats for laser powder bed fusion
- Multi-axis and non-planar toolpaths for DED and robotic AM
- G-code simulation, verification and visualization tools
- Machine safety systems: thermal runaway protection, interlocks and enclosure monitoring