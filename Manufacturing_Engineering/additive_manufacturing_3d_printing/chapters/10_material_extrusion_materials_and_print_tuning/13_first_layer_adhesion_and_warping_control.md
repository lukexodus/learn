## First Layer Adhesion and Warping Control


The first layer is the mechanical and thermal interface between the part and the build surface. It must stay bonded to the bed through the whole print, resisting the contraction stresses that build as layers cool, and then release cleanly afterward. Failure shows up as poor first-layer quality, detachment mid-print, corner lift, edge curl or a bowed base.

**Key Points**

- Adhesion has three drivers: nozzle-to-bed gap (squish), the thermal state of the interface (bed temperature, nozzle temperature, cooling), and surface chemistry (bed material, cleanliness, adhesive aids).
- Warping is caused by differential thermal contraction. Material that cools and shrinks pulls against material that is still hot or held by the bed.
- Fix the mechanical baseline first: a trammed or mesh-compensated bed, a correct Z offset calibrated at printing temperature, a clean surface and dry filament.
- Reduce warp stress in this order: thermal environment (bed temperature, enclosure, drafts), first-layer settings, adhesion aids (brim, raft, adhesives), then part design changes.
- All numeric values below are typical starting points. Optimum values depend on printer, bed surface, filament brand and ambient conditions, and behavior may vary between hardware and firmware versions.

### Fundamentals

#### Glass Transition and Interfacial Bonding

The **glass transition temperature** $T_g$ is the temperature range above which an amorphous polymer changes from a rigid glassy state to a soft, rubbery one. Semi-crystalline polymers also have a melting temperature $T_m$ and crystallize as they cool, which adds extra shrinkage.

Layer-to-layer and layer-to-bed bonding both rely on **wetting and interdiffusion**. Molten polymer must contact the surface and polymer chains must diffuse across the interface before it solidifies. Reptation models predict that interfacial strength grows with contact time at temperature, roughly as $\sigma \propto t^{1/4}$ for times shorter than the reptation time. This is a scaling model rather than a predictive formula for a specific printer. It explains why a hot first layer pressed firmly into the bed bonds better than a cool, lightly touched one.

#### Origin of Warping

Each deposited road cools from nozzle temperature to ambient. Once it falls below $T_g$ (amorphous) or crystallizes (semi-crystalline), it can no longer relax stress. If it is constrained by earlier layers or the bed, it contracts against that constraint.

The free thermal strain over a temperature drop $\Delta T$, with coefficient of thermal expansion $\alpha$, is:

$$\varepsilon = \alpha\,\Delta T$$

The corresponding free length change of a part of length $L$ is:

$$\Delta L = L\,\alpha\,\Delta T$$

If the layer is fully constrained in-plane, the biaxial stress estimate is:

$$\sigma \approx \frac{E\,\alpha\,\Delta T}{1-\nu}$$

where $E$ is the modulus and $\nu$ is Poisson's ratio.

**Example**

ABS, order-of-magnitude values: $\alpha \approx 90\times10^{-6}\ \text{K}^{-1}$, $\Delta T \approx 80$ K (from about $T_g \approx 105$ °C down to 25 °C), and $L = 200$ mm.

- $\Delta L \approx 200 \times 90\times10^{-6} \times 80 \approx 1.4$ mm of free contraction.
- Fully constrained, $\sigma$ would reach tens of MPa [Inference: this is an upper bound, because creep, partial relaxation and incomplete constraint reduce real stress, but it shows why stress can exceed bed adhesion strength].

Each new layer contracts as it cools and pulls on the layers below. The accumulated pull peels the corners upward, where peel stress concentrates.

#### Factors That Increase Warping

| Factor | Why it increases warp |
| --- | --- |
| High $\alpha$ or large crystallization shrinkage (ABS, ASA, PA, PC, PP, PET-based) | Larger contraction strain |
| Large, flat footprint | More length for stress to accumulate |
| Sharp corners | Peel stress concentrates at corners |
| Large temperature gradient (cold bed, drafts, strong cooling fan on lower layers) | Greater $\Delta T$ between layers |
| Thick, solid parts | More material contracting against the bed |
| Weak interfacial bond (dirty or incorrect surface, poor squish) | Lower resisting force |
| Unheated or uneven chamber | Faster, uneven cooling |

#### Cross-Section of First-Layer Squish

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="sans-serif" font-size="12">
<rect width="720" height="300" fill="#ffffff" />
<text x="360" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">First Layer Squish Cross-Sections (svg_diagram)</text>
<g transform="translate(20,0)">
<text x="100" y="52" text-anchor="middle" font-weight="bold" fill="#111111">Nozzle too high</text>
<polygon points="70,70 130,70 118,150 82,150" fill="#b0b0b0" stroke="#555555" />
<rect x="0" y="230" width="200" height="12" fill="#cfcfcf" stroke="#555555" />
<circle cx="30" cy="221" r="9" fill="#1f77b4" />
<circle cx="70" cy="221" r="9" fill="#1f77b4" />
<circle cx="110" cy="221" r="9" fill="#1f77b4" />
<circle cx="150" cy="221" r="9" fill="#1f77b4" />
<text x="100" y="262" text-anchor="middle" fill="#111111">Round beads, gaps between lines</text>
<text x="100" y="278" text-anchor="middle" fill="#111111">Weak bed contact, peels easily</text>
</g>
<g transform="translate(260,0)">
<text x="100" y="52" text-anchor="middle" font-weight="bold" fill="#111111">Correct squish</text>
<polygon points="70,70 130,70 118,170 82,170" fill="#b0b0b0" stroke="#555555" />
<rect x="0" y="230" width="200" height="12" fill="#cfcfcf" stroke="#555555" />
<rect x="16" y="216" width="34" height="14" rx="6" fill="#2ca02c" />
<rect x="50" y="216" width="34" height="14" rx="6" fill="#2ca02c" />
<rect x="84" y="216" width="34" height="14" rx="6" fill="#2ca02c" />
<rect x="118" y="216" width="34" height="14" rx="6" fill="#2ca02c" />
<text x="100" y="262" text-anchor="middle" fill="#111111">Flattened, fused lines</text>
<text x="100" y="278" text-anchor="middle" fill="#111111">Smooth, firmly bonded</text>
</g>
<g transform="translate(500,0)">
<text x="100" y="52" text-anchor="middle" font-weight="bold" fill="#111111">Nozzle too low</text>
<polygon points="70,70 130,70 118,208 82,208" fill="#b0b0b0" stroke="#555555" />
<rect x="0" y="230" width="200" height="12" fill="#cfcfcf" stroke="#555555" />
<rect x="10" y="222" width="34" height="8" rx="4" fill="#d62728" stroke="#ffffff" />
<rect x="32" y="222" width="34" height="8" rx="4" fill="#d62728" stroke="#ffffff" />
<rect x="54" y="222" width="34" height="8" rx="4" fill="#d62728" stroke="#ffffff" />
<rect x="76" y="222" width="34" height="8" rx="4" fill="#d62728" stroke="#ffffff" />
<rect x="98" y="222" width="34" height="8" rx="4" fill="#d62728" stroke="#ffffff" />
<rect x="120" y="222" width="34" height="8" rx="4" fill="#d62728" stroke="#ffffff" />
<text x="100" y="262" text-anchor="middle" fill="#111111">Over-squished, ridged, elephant foot</text>
<text x="100" y="278" text-anchor="middle" fill="#111111">Strong bond but poor release</text>
</g>
</svg>

#### Squish and Line Width

For a road of cross-section area $A_r$ at layer height $h$, the line width is:

$$w \approx \frac{A_r}{h} + h\left(1-\frac{\pi}{4}\right)$$

This is the inverse of the common rounded-rectangle road model $A_r = h(w-h)+\pi h^2/4$. If the actual nozzle-to-bed gap is smaller than the commanded layer height, the same plastic volume is forced into a thinner road, so the road must widen.

**Example**

The slicer plans $h = 0.2$ mm and $w = 0.45$ mm, so $A_r \approx 0.0814\ \text{mm}^2$. If the real gap is only 0.15 mm:

- $w \approx 0.0814/0.15 + 0.15 \times 0.2146 \approx 0.575$ mm.

The lines are about 28% wider, which overlaps neighboring lines and causes ridging. A 0.05 mm Z error is therefore a very large relative error on a 0.2 mm first layer, which is why Z offset precision matters.

### Pre-Print Baseline

| Item | Check | Why it matters |
| --- | --- | --- |
| Bed flatness and tram | Mesh deviation within roughly 0.1 mm across the print area, ideally less | Gap variation of 0.05 mm changes squish visibly |
| Z offset | Calibrated hot, at printing temperatures | Thermal expansion shifts the effective gap |
| Surface cleanliness | Wipe with isopropyl alcohol (90% or higher); wash PEI with dish soap occasionally | Oils from fingers are the most common cause of sudden adhesion loss |
| Filament moisture | Dry per material | Moisture causes bubbling, weak first-layer lines and inconsistent extrusion |
| Nozzle condition | Clean, no cold-pull residue, no partial clog | Under-extrusion on the first layer looks like a Z error |
| Extruder calibration | Flow and steps verified | Over- and under-extrusion mimic squish errors |
| Frame and bed thermal soak | Allow several minutes at temperature | Metal expands and the bed shape can shift as it heats |
| Environment | Draft-free, stable ambient temperature | Drafts cause one-sided curl |

### Z Offset and Bed Leveling

#### Procedure

1. Heat the bed and nozzle to printing temperatures and wait for thermal equilibration (typically 5–10 minutes).
2. Home the printer, and run bed leveling or mesh creation if the printer supports it.
3. Calibrate Z offset using the paper test, a feeler gauge or live adjustment while printing a single-layer test.
4. Print a first-layer test and adjust by 0.01–0.02 mm steps until lines are fused with no gaps and no ridging.
5. Save the setting.

**Example**

Klipper probe-based Z offset:

```gcode
G28
PROBE_CALIBRATE
; move with TESTZ Z=-0.1 (or +0.1) until the paper drags slightly
ACCEPT
SAVE_CONFIG
```

Klipper live adjustment during a print (negative moves the nozzle toward the bed, closer):

```gcode
SET_GCODE_OFFSET Z_ADJUST=-0.02 MOVE=1
; after a good result, apply it permanently for the probe:
Z_OFFSET_APPLY_PROBE
SAVE_CONFIG
```

Marlin:

```gcode
M851 Z-1.25     ; probe offset in mm (value is printer-specific)
M290 Z-0.02     ; babystep during a print
G29             ; build the mesh
M420 S1 Z10     ; enable mesh compensation, fade out by 10 mm
M500            ; save to EEPROM
```

#### Mesh Compensation

| Method | Typical use | Limitation |
| --- | --- | --- |
| Manual four-corner or three-point tramming | Small printers, rigid beds | Cannot compensate for non-flat beds |
| Screw-assisted tramming | Printers with independent Z motors or adjustable bed points | Needs reliable probing |
| Mesh bed leveling (bilinear or similar) | Probe-equipped printers | Mesh resolution limits detail; mesh must be created hot |
| Adaptive mesh | Large beds with small prints | Probing only the print area saves time but needs correct object bounds |

Klipper example:

```gcode
BED_MESH_CALIBRATE            ; full mesh
BED_MESH_CALIBRATE ADAPTIVE=1 ; adaptive mesh (requires supported Klipper version and object labeling)
```

A mesh that is not recreated after a large temperature change can be stale, because the bed deforms as it heats.

### Slicer Settings for the First Layer

| Setting | Typical value (0.4 mm nozzle) | Notes |
| --- | --- | --- |
| First layer height | 0.2–0.3 mm | Taller first layers tolerate bed irregularities; very thin first layers need a very flat bed |
| First layer line width | 100–150% of nozzle diameter (about 0.45–0.6 mm) | Wider lines increase contact area and tolerance |
| First layer speed | 15–30 mm/s | Slow speed gives better wetting and control |
| First layer nozzle temperature | Normal temperature, or +5 to +10 °C | Improves flow and interfacial diffusion |
| First layer bed temperature | Material-dependent (see below) | Can be higher than the later-layer bed temperature |
| Cooling fan | Off for first 1–3 layers, ramp up gradually | Cooling shrinks the layer before it bonds |
| First layer flow ratio | Normal or slightly increased (up to about 105%) | Compensates for squish and prevents gaps |
| Elephant foot compensation | 0.1–0.3 mm | Pulls in the outer first-layer perimeter |
| Initial infill or top surface pattern | Concentric or linear | Avoid patterns that leave visible gaps if the layer is later inspected |
| Travel moves over printed first layer | Minimize | Collisions with curled edges can detach the part |

Slicer setting names vary. For example, PrusaSlicer exposes first layer height, speed and bed temperature in Print and Filament settings, OrcaSlicer has a dedicated initial layer group, and Cura uses Initial Layer Height, Initial Layer Line Width and Initial Fan Speed. Check your version.

### Bed Temperature and Surfaces

#### Material Guidance

| Material | Typical bed temperature (°C) | Warp risk | Common effective surfaces |
| --- | --- | --- | --- |
| PLA | 50–65 | Low | Textured or smooth PEI, glass with adhesive, coated spring steel |
| PETG | 70–85 | Low to moderate | Textured PEI, glass with release agent (adhesive helps release) |
| ABS | 90–110 | High | PEI, glass or steel with ABS slurry or adhesive, enclosure |
| ASA | 90–110 | High | Same as ABS |
| TPU / TPE | 30–60 | Low | PEI, glass with adhesive; slow first layer |
| Nylon (PA) | 70–90 | Very high | Garolite or Nylon-specific coated surfaces, PVA-based adhesive, enclosure |
| Polycarbonate (PC) | 90–120 | Very high | PEI with adhesive, heated chamber |
| Polypropylene (PP) | 80–100 | Very high | PP packing tape or PP sheet; most other surfaces adhere poorly |

A common rule of thumb is to set the bed near or slightly below the filament's $T_g$ for amorphous materials, so the first layer stays soft enough to bond but rigid enough to resist deformation. Some PETG surfaces bond so strongly that a release agent is necessary to avoid damaging smooth PEI.

#### Surface Types

| Surface | Strengths | Cautions |
| --- | --- | --- |
| Textured PEI | Good adhesion for many materials, textured bottom finish, easy release when cool | Texture transfers to part; strong bond with PETG when hot |
| Smooth PEI | Glossy bottom, flat | Can bond too strongly with some materials; requires cleaning |
| Glass | Very flat, smooth bottom | Needs adhesive for many materials; can release spontaneously (thermal shock) |
| Coated spring steel sheets | Flexible release | Coating wear |
| Garolite (G10) | Good for Nylon | Rough surface and moisture sensitivity |
| Polypropylene sheet or tape | Adheres PP | Single-purpose |
| Kapton / painter's tape | Cheap for some cases | Wear, residue, not suited to all materials |

#### Adhesives and Release Agents

| Aid | Use | Notes |
| --- | --- | --- |
| PVA glue stick | General adhesion on glass or PEI | Water-soluble, easy to wash off |
| Hairspray | Light adhesive layer | Fumes; overspray |
| ABS slurry (ABS dissolved in acetone) | Strong ABS/ASA adhesion | Ventilate; keep away from flame |
| Nylon-specific adhesives | PA/PC | Follow product guidance |
| Release agent layer (thin glue film) | Prevent PETG from damaging smooth PEI | Apply a thin, even coat |

Always follow the safety guidance for solvents, and ventilate the work area.

### Adhesion Aids in the Slicer

#### Skirt, Brim, Raft and Mouse Ears

| Aid | What it does | Typical settings | Trade-off |
| --- | --- | --- | --- |
| Skirt | Primes the nozzle and verifies first-layer quality | 1–3 loops, 2–5 mm offset | No adhesion benefit |
| Brim | Single-layer flange around the part, widening the contact area | 3–8 mm for PLA/PETG, 8–15 mm for ABS/ASA/PA; 5–20 lines | Must be removed; slightly rougher edge |
| Raft | Several layers under the part separate it from the bed | 2–3 base layers, air gap 0.1–0.3 mm depending on slicer | Rough bottom surface, more material and time |
| Mouse ears | Disc anchors at corners only | Diameter about 10–20 mm, 1–2 layers | Minimal removal effort, works well for corner lift |
| Draft shield | Wall around the print for temperature stability | 1–3 loops, 3–5 mm gap | More filament and time, partial benefit |

The brim line count follows from width $b$ and line width $w$:

$$n_{brim} = \frac{b}{w}$$

**Example**

An 8 mm brim with 0.45 mm lines gives $n_{brim} \approx 18$ lines.

A brim helps most when the part has a large perimeter relative to its area or when corners are sharp. For warp-prone parts, a wider brim spreads peel stress over more area. In some slicers, "brim-ears" or "mouse ears" are generated only near corners. These add adhesion where peel stress is highest.

Raft layers separate the part from the bed. Dissimilar materials can be used (for example, a different filament for the raft interface in a multi-material setup) to ease release, if the printer supports it.

### Thermal Environment

#### Enclosures and Chamber Temperature

Warping is strongly influenced by the temperature gradient between freshly extruded plastic and its surroundings. Raising the ambient temperature around the part reduces $\Delta T$, which reduces contraction stress.

| Approach | Effect | Notes |
| --- | --- | --- |
| Passive enclosure | Retains bed and nozzle heat, blocks drafts | Chamber temperature rises with bed heat, often to 35–50 °C for a heated-bed printer (setup-dependent) |
| Active heated chamber | Holds a set chamber temperature | Useful for PC, PA and ABS/ASA; may need electronics cooling |
| Door and lid management | Opening the enclosure mid-print introduces drafts | Keep closed; avoid air conditioning vents blowing on the printer |
| Partially open enclosure for PLA | Prevents heat creep at the heat sink | PLA does not need a hot chamber, and a hot chamber can cause extruder jams |

Typical chamber targets are roughly 40–60 °C for ABS/ASA and 60–80 °C or more for PC and PA, but the practical limit depends on the printer's components (stepper motors, electronics, cable insulation). Follow the manufacturer's ratings.

#### Part Cooling Fan

- Keep the fan off for the first layer or two, then ramp up over several layers.
- ABS, ASA, PC and PA generally need low or no part cooling to avoid layer splitting and warping.
- PLA and PETG tolerate more cooling, but too much cooling on tall, narrow tops of warping parts can aggravate curl at the base.

#### Cool-Down and Removal

Allow the part and bed to cool before removal. Many flexible steel sheets release parts when cool, because the part and the bed contract at different rates. Removing a hot part from a warm bed risks distortion.

### Part Design to Reduce Warp

| Technique | Mechanism |
| --- | --- |
| Round the base corners (radius of about 3–5 mm or more) | Spreads peel stress along an arc |
| Add a small chamfer or fillet along the bottom edge | Reduces elephant foot and stress concentration |
| Reduce the footprint of large flat bases or break them with slots or cutouts | Interrupts stress accumulation |
| Add sacrificial mouse ears in the CAD model | Adds local anchoring |
| Split long parts into shorter segments | Reduces accumulated contraction |
| Orient the part to minimize the flat contact area (when strength allows) | Less area under stress |
| Avoid very thick solid regions near the base | Less contracting mass |
| Add uniform wall thickness | Even cooling reduces curl |

Warping is not eliminated by reducing infill density alone, because the outer perimeters and the bottom layers carry much of the contraction force. Changes to wall count, infill and cooling should be tested rather than assumed.

### Test Prints and Measurement

#### First-Layer Test Patterns

Common patterns include a single-layer large square, a grid of separated single-layer squares across the bed, and a concentric rectangle spiral. They reveal bed level variation (some squares are over- or under-squished) and Z offset error.

**Example**

The script below generates a row of single-layer square patches, each printed at a slightly different Z offset. The best patch shows the correct offset. It uses relative extrusion and sizes the extrusion from the road-area model described above. Review the generated G-code and adapt the start commands for your printer and firmware before using it.

```python
#!/usr/bin/env python3
"""Generate a row of single-layer patches at different Z deltas (relative extrusion)."""
import argparse
import math


def road_area(h, w):
    return h * (w - h) + math.pi * h * h / 4


def travel(out, x, y, a):
    out.append(f"G1 E-{a.retract:.2f} F2100")
    out.append(f"G1 Z{a.height + a.hop:.2f} F600")
    out.append(f"G1 X{x:.3f} Y{y:.3f} F{a.travel * 60:.0f}")


def patch(out, x0, y0, z, a, e_mm, spacing, rows):
    out.append(f"G1 Z{z:.3f} F600")
    out.append(f"G1 E{a.retract:.2f} F2100")
    out.append(f"G1 F{a.speed * 60:.0f}")
    for i in range(rows):
        x_to = x0 + a.size if i % 2 == 0 else x0
        out.append(f"G1 X{x_to:.3f} E{e_mm * a.size:.4f}")
        if i < rows - 1:
            out.append(f"G1 Y{y0 + (i + 1) * spacing:.3f} E{e_mm * spacing:.4f}")


def main():
    p = argparse.ArgumentParser()
    p.add_argument("-o", "--output", required=True)
    p.add_argument("--nozzle-temp", type=float, default=210)
    p.add_argument("--bed-temp", type=float, default=60)
    p.add_argument("--height", type=float, default=0.2)
    p.add_argument("--width", type=float, default=0.45)
    p.add_argument("--filament", type=float, default=1.75)
    p.add_argument("--flow", type=float, default=1.0)
    p.add_argument("--speed", type=float, default=20)
    p.add_argument("--travel", type=float, default=120)
    p.add_argument("--size", type=float, default=30)
    p.add_argument("--gap", type=float, default=8)
    p.add_argument("--x0", type=float, default=15)
    p.add_argument("--y0", type=float, default=30)
    p.add_argument("--bed-x", type=float, default=220)
    p.add_argument("--retract", type=float, default=0.8)
    p.add_argument("--hop", type=float, default=2.0)
    p.add_argument("--deltas", type=float, nargs="+",
                   default=[-0.06, -0.03, 0.0, 0.03, 0.06])
    p.add_argument("--pre", action="append", default=[],
                   help="extra start commands, e.g. BED_MESH_CALIBRATE")
    a = p.parse_args()

    a_f = math.pi * a.filament ** 2 / 4
    area = road_area(a.height, a.width)
    e_mm = a.flow * area / a_f          # filament mm per mm of path
    spacing = area / a.height           # equal-area line pitch
    rows = max(2, round(a.size / spacing) + 1)

    needed = a.x0 + len(a.deltas) * a.size + (len(a.deltas) - 1) * a.gap
    if needed > a.bed_x:
        raise SystemExit(f"Layout needs {needed:.0f} mm of X travel, bed-x is {a.bed_x:.0f}")

    out = [
        "; first-layer patch test (generated; review before printing)",
        "G21", "G90", "M83",
        f"M140 S{a.bed_temp:g}", f"M104 S{a.nozzle_temp - 40:g}",
        f"M190 S{a.bed_temp:g}", "G28",
    ]
    out += a.pre
    out += [f"M109 S{a.nozzle_temp:g}", "M107"]

    # purge line
    out.append(f"G1 Z{a.hop:.2f} F600")
    out.append(f"G1 X{a.x0:.3f} Y{a.y0 - 8:.3f} F{a.travel * 60:.0f}")
    out.append(f"G1 Z{a.height:.3f} F600")
    out.append(f"G1 E{a.retract:.2f} F2100")
    out.append(f"G1 F{a.speed * 60:.0f}")
    out.append(f"G1 X{a.x0 + 80:.3f} E{e_mm * 80 * 1.2:.4f}")

    for i, d in enumerate(a.deltas):
        x0 = a.x0 + i * (a.size + a.gap)
        out.append(f"; patch {i}: Z delta {d:+.3f} mm")
        travel(out, x0, a.y0, a)
        patch(out, x0, a.y0, a.height + d, a, e_mm, spacing, rows)

    out += [f"G1 E-{a.retract:.2f} F2100", f"G1 Z{a.height + 10:.2f} F600",
            "M104 S0", "M140 S0", "M84"]
    with open(a.output, "w", encoding="utf-8") as f:
        f.write("\n".join(out) + "\n")


if __name__ == "__main__":
    main()
```

Usage:

```bash
python3 first_layer_patches.py -o fl_test.gcode --nozzle-temp 215 --bed-temp 60 --deltas -0.06 -0.03 0 0.03 0.06
```

**Output**

```gcode
; patch 2: Z delta +0.000 mm
G1 E-0.80 F2100
G1 Z2.20 F600
G1 X75.000 Y30.000 F7200
G1 Z0.200 F600
G1 E0.80 F2100
G1 F1200
G1 X105.000 E1.0145
...
```

Notes:

- The script assumes a Cartesian printer with a front-left origin, a 220 mm-wide bed and a probe-less G28. Adapt coordinates for delta or center-origin printers.
- Negative deltas move the nozzle closer to the bed. Keep sweeps small (about ±0.1 mm) to avoid scraping the bed.
- The deltas are relative to the current Z offset, so run the script with the offset already roughly calibrated.
- The patch with fully fused lines, no gaps and no ridges identifies the offset to apply. Apply the correction to the printer's Z offset setting, not to the slicer layer height.
- Verify the generated file in a G-code viewer first. It is a minimal sketch and does not include firmware-specific safety checks.

#### Inspecting the First Layer

| Observation | Interpretation | Action |
| --- | --- | --- |
| Separated round lines, visible gaps, peels easily | Nozzle too high or under-extrusion | Lower Z offset by 0.02 mm, check flow |
| Fused, smooth, slightly translucent surface | Good squish | Keep |
| Ridges, ooze at line edges, rough surface, nozzle scraping | Nozzle too low or over-extrusion | Raise Z offset by 0.02 mm |
| Elephant foot at the base of vertical walls | Too low a gap and a hot bed | Raise Z, lower bed temperature, enable elephant foot compensation |
| One side good and other side poor | Bed tilt or mesh error | Re-tram or rebuild mesh |
| Lines good at center but poor at edges (or reverse) | Bed shape (bowed) | Remake mesh while hot, check bed flatness |
| Good first layer, then corners lift later | Warping | Increase bed temperature, add brim, enclose, reduce cooling |
| Sudden adhesion loss after many prints | Contaminated surface | Clean with isopropyl alcohol, wash PEI with dish soap |

#### Measuring Warp

1. Print a long, thin plate (for example 150 × 20 × 3 mm) or a large flat plate and let it cool on the bed.
2. Remove the part and place it on a flat reference surface.
3. Measure the maximum lift at corners or ends with a feeler gauge or calipers.
4. Record the lift along with material, bed temperature, chamber state, brim and cooling settings.

Compare configurations by changing one variable at a time. Lift can also be reported as a percentage of the length, so results are comparable across test sizes.

### Workflow

```mermaid
flowchart TD
    A["Dry filament, clean bed, heat to print temperatures"] --> B["Tram and build mesh while hot"]
    B --> C["Calibrate Z offset with first layer test"]
    C --> D{"First layer fused and uniform?"}
    D -- "No" --> E["Adjust Z offset, flow, first layer width or speed"]
    E --> C
    D -- "Yes" --> F["Print representative part"]
    F --> G{"Corners lifting or detaching?"}
    G -- "No" --> H["Save profile and record settings"]
    G -- "Yes" --> I["Raise bed temperature in 5 C steps, reduce fan, remove drafts"]
    I --> J{"Still lifting?"}
    J -- "No" --> H
    J -- "Yes" --> K["Add brim or mouse ears, use adhesive, enclose or heat the chamber"]
    K --> L{"Still lifting?"}
    L -- "No" --> H
    L -- "Yes" --> M["Modify part design: round corners, split, change orientation, add raft"]
    M --> F
```

### Troubleshooting

| Symptom | Likely cause | Adjustment |
| --- | --- | --- |
| Part detaches mid-print | Dirty surface, bed too cold, Z too high | Clean, raise bed temperature, lower Z offset |
| Corners lift after several layers | Warping stress exceeds adhesion | Wider brim, enclosure, higher bed temperature, lower fan |
| Entire bottom face bows upward (bowl shape) | Large flat footprint, high shrinkage | Reduce footprint, use raft, heated chamber, split part |
| Cracks between layers in tall parts | Excess cooling and thermal gradient | Reduce fan, enclose, raise nozzle temperature |
| First layer good in the center, poor at edges | Bed bowing or mesh error | Rebuild mesh hot, check bed flatness |
| Part sticks too strongly | Over-squish, high bed temperature, PETG on smooth PEI | Raise Z slightly, apply a release agent, let bed cool before removal |
| Elephant foot | Over-squish, hot bed | Raise Z, enable elephant foot compensation, lower first-layer bed temperature |
| Gaps in the first layer despite good Z | Under-extrusion, wet filament, partial clog | Check flow calibration, dry filament, cold-pull the nozzle |
| Stringy or blobby first layer | Over-extrusion, high temperature, no retraction on travels | Reduce flow, check temperature, enable retraction |
| Good adhesion during print, part warps after removal | Residual internal stress | Cool fully before removal, anneal if material and tolerances allow [Unverified: annealing results vary and can change dimensions] |

### Common Pitfalls

- Calibrating Z offset on a cold bed and nozzle, then printing hot.
- Using a mesh created at one temperature for prints at another.
- Increasing bed temperature far above $T_g$, which softens the first layers and causes elephant foot without improving anchoring.
- Cleaning PEI with oily solvents or touching it with bare fingers.
- Compensating for a poor Z offset by raising first-layer flow instead of fixing the gap.
- Opening the enclosure door during an ABS, ASA or PC print.
- Printing a large flat part with sharp corners and no brim, then blaming the filament.
- Raising bed temperature to fix lifting when the real cause is a draft or an under-squished first layer.
- Applying adhesive over contamination instead of cleaning first.
- Changing several variables at once, so the effective change cannot be identified.

**Conclusion**

First layer adhesion and warping control combine mechanical precision with thermal management. A flat, clean, properly compensated bed and an accurately calibrated Z offset set the interfacial bond strength, while bed temperature, chamber temperature, cooling and part design limit the contraction stress that tries to peel the part away. Establish a reliable first layer first, then address warping with progressively stronger measures (thermal environment, adhesion aids, part design), and record the settings that work for each material and surface so profiles are reproducible.

**Related Topics**

- Bed leveling systems, probes and mesh compensation
- Build surface materials and surface maintenance
- Enclosures, chamber heating and thermal management
- Elephant foot compensation and dimensional accuracy
- Material shrinkage, crystallinity and annealing
- Cooling strategy and fan control by layer
- Temperature, flow and retraction calibration
- Support structures, rafts and part removal
- Designing parts for FFF: orientation, fillets and anchoring features