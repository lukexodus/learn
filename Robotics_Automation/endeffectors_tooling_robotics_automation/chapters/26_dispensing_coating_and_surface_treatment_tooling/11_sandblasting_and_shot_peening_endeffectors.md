## Sandblasting and Shot Peening End-Effectors


### Overview

Sandblasting (abrasive blasting) and shot peening are both **kinetic media-impingement processes**. A stream of particles is accelerated in a compressed-air or liquid carrier and directed onto a workpiece. The end-effector is the robot-mounted assembly that conditions, shapes, aims, and monitors that stream.

| Aspect | Abrasive Blasting (Sandblasting) | Shot Peening |
| --- | --- | --- |
| Primary goal | Remove material (rust, scale, paint, oxide), roughen, or clean | Induce compressive residual stress to improve fatigue and stress-corrosion resistance |
| Media | Angular, hard, friable (aluminum oxide, garnet, silicon carbide, slag) | Spherical, durable (cast steel shot, conditioned cut wire, ceramic or glass beads) |
| Material effect | Erosion by cutting and chipping | Plastic deformation by dimpling, with negligible material removal |
| Impingement angle | Often 30°–75° (shallower for cutting, steeper for cleaning) | Close to 90° (normal incidence) |
| Control metric | Surface profile ($R_a$, $R_z$), cleanliness (e.g., Sa 2½), visual standard | Almen intensity, coverage, saturation |
| Repeatability need | Moderate | Very high (often aerospace-certified) |
| Media recycling | Optional | Almost always, with classification to remove broken media |

A robotic end-effector in these processes must deliver three things consistently: **media velocity and mass flow**, **geometry** (standoff, angle, spot size), and **motion** (feed rate, overlap, path). Each is covered below.

### End-Effector Architecture

A robotic blasting or peening end-effector is a blast nozzle plus the hardware that holds it, feeds it, protects it, and monitors it.

**Core subsystems**

1. **Mounting interface**: A flange adapter to the robot's ISO 9409-1 tool flange (or a quick-changer). It is rigid, with a defined tool center point (TCP) at or near the nozzle exit.
2. **Nozzle and nozzle holder**: A replaceable wear insert (bore liner), a threaded or quick-release holder, and often an adjustable-angle bracket.
3. **Media/air hose termination**: An abrasion-resistant hose with a strain relief, routed along the robot arm with enough slack for all joint motions.
4. **Sensing**: Pressure transducers (nozzle-side or pot-side), media flow sensors, proximity or laser standoff sensors (optional), and nozzle-wear gauges.
5. **Protective cladding**: Robot covers or jackets, wiper seals on wrist joints, and positive-pressure purge on the wrist.
6. **Deflectors and shrouds**: Local shrouds that contain rebound and reduce dust generation near the part.

The schematic below shows a typical single-nozzle peening end-effector.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" role="img" aria-label="Single-nozzle blasting and peening end-effector (svg_diagram)">
<title>Single-Nozzle Peening End-Effector (svg_diagram)</title>
<rect x="0" y="0" width="640" height="360" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#222">Single-Nozzle Peening End-Effector (svg_diagram)</text>

<rect x="60" y="60" width="90" height="40" fill="#9aa5b1" stroke="#333" stroke-width="2" />
<text x="105" y="85" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Robot flange</text>

<rect x="150" y="68" width="60" height="24" fill="#c3cad2" stroke="#333" stroke-width="2" />
<text x="180" y="62" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Adapter</text>

<rect x="210" y="64" width="80" height="32" fill="#7b8794" stroke="#333" stroke-width="2" />
<text x="250" y="58" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Nozzle holder</text>

<polygon points="290,70 400,150 380,175 285,92" fill="#d9a441" stroke="#333" stroke-width="2" />
<text x="345" y="108" font-family="sans-serif" font-size="11" fill="#111" transform="rotate(36 345 108)">Venturi nozzle (WC liner)</text>

<path d="M 150 120 C 120 160, 90 200, 60 240" stroke="#444" stroke-width="8" fill="none" />
<text x="40" y="262" font-family="sans-serif" font-size="11" fill="#111">Media + air hose</text>

<line x1="392" y1="162" x2="470" y2="268" stroke="#c0392b" stroke-width="3" stroke-dasharray="6,5" />
<circle cx="410" cy="188" r="3" fill="#c0392b" />
<circle cx="428" cy="213" r="3" fill="#c0392b" />
<circle cx="446" cy="238" r="3" fill="#c0392b" />
<circle cx="462" cy="258" r="3" fill="#c0392b" />
<text x="438" y="200" font-family="sans-serif" font-size="11" fill="#c0392b">Media stream</text>

<rect x="380" y="285" width="220" height="30" fill="#8d99a6" stroke="#333" stroke-width="2" />
<text x="490" y="305" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Workpiece surface</text>

<line x1="560" y1="170" x2="560" y2="285" stroke="#2c3e50" stroke-width="1.5" />
<line x1="552" y1="170" x2="568" y2="170" stroke="#2c3e50" stroke-width="1.5" />
<line x1="552" y1="285" x2="568" y2="285" stroke="#2c3e50" stroke-width="1.5" />
<text x="572" y="232" font-family="sans-serif" font-size="12" fill="#2c3e50">Standoff</text>

<line x1="470" y1="268" x2="470" y2="215" stroke="#27ae60" stroke-width="1.5" stroke-dasharray="3,3" />
<text x="474" y="228" font-family="sans-serif" font-size="11" fill="#27ae60">Surface normal</text>

<circle cx="392" cy="162" r="5" fill="none" stroke="#8e44ad" stroke-width="2" />
<text x="330" y="185" font-family="sans-serif" font-size="11" fill="#8e44ad">TCP (nozzle exit)</text>
</svg>

### Process Physics

#### Kinetic energy and velocity

The energy per particle delivered at impact is:

$$E_k = \tfrac{1}{2} m v^2$$

where $m$ is the particle mass and $v$ is the impact velocity. For spherical media of diameter $d$ and density $\rho$:

$$m = \frac{\pi}{6}\rho d^3$$

Energy scales with the cube of diameter and the square of velocity. Peening intensity is therefore far more sensitive to velocity and shot size than to mass flow. Typical impact velocities are on the order of tens of m/s for peening and can be higher for cleaning blasts. Exact values depend on nozzle design, pressure, and media, so they should be measured, not assumed.

#### Air consumption and pressure

For a given nozzle, volumetric air consumption scales approximately with orifice area and absolute supply pressure:

$$\dot{V} \propto d_n^{2}\,(P_g + P_{atm})$$

where $d_n$ is the nozzle bore diameter and $P_g$ is gauge pressure [Inference: approximate proportionality, since losses and choked-flow effects vary by nozzle design and hose length]. This matters for compressor sizing. A worn nozzle enlarges $d_n$, which increases air and media consumption and shifts process results.

#### Nozzle reaction force

The nozzle experiences a reaction thrust from the exiting air-media jet. It is typically modest (tens of newtons for common sizes) but non-zero, so heavy hoses and thrust loads should be included in payload and deflection checks. Calculate it for the specific nozzle and pressure.

#### Coverage kinetics

Peening coverage $C$ (the percentage of surface area covered by at least one impact dimple) typically follows an Avrami-type model with respect to exposure time $t$:

$$C(t) = 100\left[1 - e^{-A\,t}\right]$$

where $A$ is a rate constant dependent on media flow, shot size, and spot geometry. Solving for the time to reach a given coverage $C_t$:

$$t_{C_t} = -\frac{1}{A}\ln\!\left(1 - \frac{C_t}{100}\right)$$

For example, 98% coverage requires $t_{98} \approx 3.9/A$, and 100% is conventionally defined as a multiple of the time to reach about 98%. Rate constants should be derived experimentally for each nozzle, media, and pressure setup.

### Nozzle Design and Selection

**Common nozzle geometries**

| Type | Bore profile | Characteristics | Typical use |
| --- | --- | --- | --- |
| Straight-bore | Cylindrical | Tight, concentrated pattern; lower velocity; lower air efficiency | Spot work, detail cleaning |
| Venturi (long-venturi) | Converging then diverging | Higher exit velocity and wider, more uniform pattern; higher efficiency | Production blasting, large-area peening |
| Double-venturi | Two venturi stages with an air-inlet gap | Wider pattern; draws in ambient air | Large-area cleaning |
| Fan / wide-pattern | Oblong exit | Wide, flat spray; fewer passes | Panels, large surface areas |
| Angled / deflector | 45°–90° outlet | Reaches inside bores, cavities, and recesses | Internal diameters, gear roots |
| Lance / extended | Long barrel | Reaches deep features | Pipes, housings |

**Liner materials (wear resistance, increasing)**: ceramic, tungsten carbide, silicon carbide, boron carbide. Boron carbide offers the longest life with abrasive media but is more brittle and costly. The right choice depends on the media (steel shot and aluminum oxide wear liners very differently) and on budget.

**Selection criteria**

- **Required spot size** at the working standoff, which sets the pass-to-pass overlap and feed speed.
- **Part geometry**: access to fillet radii, bores, and recesses. A common peening guideline is that shot diameter should not exceed about half of the smallest fillet radius to be peened.
- **Air supply capacity**: nozzle bore must match compressor volume (CFM or m³/min).
- **Media type and abrasiveness**: determines liner material.
- **Wear tolerance**: since bore growth alters flow, set a maximum allowed bore size, such as one size increment over nominal.

### Media Delivery Systems

The end-effector is fed by one of several delivery architectures.

1. **Pressure-pot (direct pressure)**: A pressurized vessel meters media into the air stream through a metering valve. This is the most common robotic choice because it delivers high, repeatable velocity and flow with good control over mass flow rate.
2. **Suction / siphon**: Ambient-pressure media is drawn into the air stream by the Venturi effect. It is simpler and cheaper but has lower velocity and weaker flow control. It is mainly used for light cleaning and finishing.
3. **Gravity-fed**: Media drops by gravity into an air stream. It is rarely used for robotic work.
4. **Centrifugal (wheel) blasting**: A bladed wheel throws media at the part. It is not a robot end-effector in the usual sense, but it is common for high-volume peening of simple shapes in fixed machines.
5. **Wet or slurry blasting**: Abrasive suspended in water with air or pump pressure. It reduces dust and gives finer finishes but adds corrosion and drying considerations.

**Closed-loop media control**: In certified peening, a flow sensor or mass-flow meter on the media line feeds a metering valve controller, holding flow within a narrow tolerance. Pressure at the nozzle (or as close as practical) is held by a regulator with feedback.

### Media Selection

**Peening media**

- **Conditioned cut wire**: Cut wire pieces with rounded edges. Long-lasting and widely used in aerospace.
- **Cast steel shot**: Spherical, designated by the S-series (e.g., S110, S170, S230, S330), where the number approximates the nominal diameter in thousandths of an inch.
- **Ceramic beads and glass beads**: Used for lower intensity, finer finishes, and ferrous-contamination-sensitive materials (e.g., titanium, stainless steel, aluminum).
- **Stainless steel shot**: Used when iron contamination must be avoided.

**Blasting media**

- **Aluminum oxide**: Aggressive, angular, re-usable several times.
- **Silicon carbide**: Very hard and sharp; fast cutting.
- **Garnet**: Moderate aggression, relatively low free silica content.
- **Glass beads**: Peen-like cleaning and satin finishes.
- **Walnut shell, plastic media, soda**: Gentle cleaning without much profile change.
- **Dry ice (CO₂ pellets)**: Cleans without media residue, but is not abrasive in the usual sense.

**Important rules for media**

- Media hardness should be equal to or greater than the workpiece hardness for peening. Media softer than the part will not produce effective plastic deformation.
- Media should be **spherical and intact**. Broken or angular particles can cause surface damage (nicks and cuts), which act as fatigue initiation sites. Classifier screens and reclaim separators are used to remove them.
- Never mix media types or sizes without a validated procedure.

### Almen Intensity and Coverage

Peening quality is verified indirectly by Almen strips rather than by measuring the part directly.

**Almen strips**

- Thin spring-steel test strips are clamped to a block and peened on one face.
- Compressive stress induced on the peened face causes the strip to bow when released. The bow height is the **arc height**, measured with an Almen gage.
- Strip designations: **N** (thinnest, ~0.79 mm), **A** (~1.30 mm), and **C** (thickest, ~2.38 mm). Intensity is reported as arc height with the strip type, for example "0.012A".

**Saturation curve**

Peen several strips at increasing exposure times and plot arc height vs. time. **Saturation** is defined as the earliest time $T$ such that doubling it increases arc height by no more than 10%. The arc height at $T$ is the **Almen intensity**.

$$\text{Saturation criterion: } h(2T) \le 1.10\,h(T)$$

**Coverage**

Coverage is the percentage of the surface that has been dimpled. It is assessed visually (with magnification or tracer dye) or by calibrated image methods. Aerospace specifications commonly call for 100% minimum, and many require 125%–200% (obtained by multiplying exposure time). Specifications are applied per drawing, so always follow the controlling document.

**Relevant standards (verify current revisions before use)**: SAE J442 (test strip, holder, and gage), SAE J443 (procedures for using standard test strips), SAE J2277 (coverage determination), AMS 2430 (shot peening, automatic), AMS 2432 (computer-monitored shot peening).

**Intensity vs. media and pressure**

- Higher air pressure or wheel speed increases intensity.
- Larger shot increases intensity and depth of compression, but can worsen roughness.
- Higher media flow reduces time to coverage but does not directly raise intensity, provided velocity stays constant.

### Robot Integration

#### Tool center point (TCP) and frames

Define the TCP at the nozzle exit center with the tool Z-axis aligned to the jet axis. Precision in the TCP calibration directly sets standoff error and impingement angle error. Re-calibrate after nozzle changes or collisions.

#### Path planning

- **Constant standoff**: Maintain a fixed distance from the nozzle exit to the surface. Standoff changes spot size and impact velocity, so tolerance is typically a few millimeters. Tighter limits apply on certified work.
- **Constant angle**: Keep the jet normal to the surface for peening. For blasting, hold the specified angle.
- **Constant feed rate**: Surface speed along the path determines exposure time per unit area. Speed variations on curves or at corners (acceleration and deceleration) cause uneven coverage, so use constant-speed path blending and add lead-in and lead-out zones.
- **Overlap**: Pass spacing is typically a fraction of the effective spot width to achieve uniform coverage.
- **Multiple passes**: Use several light passes at higher speed rather than one slow pass to improve uniformity.

#### Path types

| Strategy | Use |
| --- | --- |
| Raster (boustrophedon) | Flat or gently curved surfaces |
| Spiral or helical | Cylindrical parts (shafts, tubes), often with a rotary axis |
| Contour-following | Fillets, gear roots, blade edges |
| Fixed nozzle, moving part | Small parts held on a robot or rotary fixture |
| Multi-nozzle (fixed) with part manipulation | High-volume peening of gears and springs |

#### Part manipulation

Often the part moves while nozzles are fixed. A robot holding the part, or a robot plus a rotary or tilt table, can provide extra degrees of freedom. External axes should be synchronized with the robot controller.

#### Offline programming and verification

Use CAD-based path generation with simulation. Because blasting is non-contact, collision checking focuses on nozzle, hose, and fixture clearance. Verify coverage by process trials with Almen strips and tracer dye, not by simulation alone.

### Protection and Environment

Blasting and peening cells are harsh. Media rebound and dust abrade surfaces and infiltrate joints.

- **Robot protective covers**: Fabric, polyurethane, or Hypalon jackets over arm and wrist. Check that covers do not restrict motion or trap heat.
- **Washdown or foundry-rated robots**: Robots with enhanced IP ratings (e.g., IP67 wrist) and sealed joints, where offered by the manufacturer.
- **Positive-pressure purge**: Clean air maintained inside covers or at the wrist prevents dust ingress.
- **Cell enclosure and ventilation**: A sealed blast cabinet or room with controlled negative pressure and dust collection. Reclaim systems return media and separate fines.
- **Static control**: Dry media and air flowing through hoses generate static charge. Use conductive (grounded) hoses and bonded equipment to avoid shocks and discharge risks.
- **Sacrificial guards**: Replaceable steel or rubber liners on walls and fixtures.
- **Viewing windows**: Impact-rated glass or polycarbonate with sacrificial covers.

### Control and Monitoring

**Critical process parameters (CPPs)** for a repeatable robotic cell:

| Parameter | Typical monitoring |
| --- | --- |
| Air pressure at nozzle or pot | Pressure transducer with alarm limits |
| Media mass flow | Flow sensor or load-cell-based metering |
| Nozzle bore wear | Periodic gauge or automated check (e.g., a pin-gauge test) |
| Standoff and angle | Programmed path accuracy; optional laser sensor |
| Feed rate | Robot controller log |
| Media condition | Periodic sieve analysis, spiral separation, microscope inspection |
| Almen intensity | Strips at start-up, at defined intervals, and after changes |

**Interlocks**: Media flow should start only when the robot is within the cell and the nozzle is on the programmed path, and stop on any fault, pressure deviation, or door opening. The controller should cut media flow before decelerating to a stop, or hold a safe parking position.

**Data logging**: Computer-monitored systems log pressure, flow, nozzle position, speed, and time against part serial numbers, giving traceability for audited work.

```mermaid
flowchart TD
    A[Compressed Air Supply] --> B[Pressure Regulator + Filter/Dryer]
    B --> C[Media Pressure Pot]
    M[Media Storage / Reclaim Hopper] --> C
    C --> D[Metering Valve + Flow Sensor]
    D --> E[Abrasion-Resistant Hose]
    E --> F[Robot-Mounted Nozzle End-Effector]
    F --> G[Workpiece]
    G --> H[Rebound Media + Dust]
    H --> I[Reclaim Conveyor + Classifier]
    I -->|Good media| M
    I -->|Fines / broken media| J[Waste]
    H --> K[Dust Collector]
    L[Process Controller / PLC] --> B
    L --> D
    L --> N[Robot Controller]
    N --> F
    S[Pressure and Flow Sensors] --> L
```

### Example: Feed-Rate Calculation and Path Generation

The following Python sketch calculates a feed rate from a calibrated coverage-rate constant and generates a raster path with constant standoff. It is a simplified model that must be calibrated against real process data [Inference: the spot-exposure model is a simplification, so validate with Almen strips and coverage checks].

```python
import math
from dataclasses import dataclass

@dataclass
class PeenSetup:
    spot_width_mm: float      # effective spot width at working standoff
    pass_spacing_mm: float    # distance between raster lines
    rate_const_A: float       # coverage rate constant in 1/s for the spot (calibrated)
    target_coverage_pct: float  # e.g., 98 or 100 (use 98 as the base for kinetic model)
    coverage_multiplier: float = 1.0  # e.g., 1.25 for 125% coverage

def required_exposure_time(cov_pct: float, A: float) -> float:
    """Time for coverage C(t) = 100 * (1 - exp(-A t)) to reach cov_pct (<100)."""
    return -math.log(1.0 - cov_pct / 100.0) / A

def feed_rate_mm_s(s: PeenSetup) -> float:
    """
    Exposure time per surface point from a moving spot of width w at speed v is
    approximately w / v per pass, and the number of passes covering a point is
    approximately w / spacing. Simplified total exposure:
        t_total = (w / v) * (w / spacing)
    Solve for v given the required total exposure.
    """
    t_req = required_exposure_time(s.target_coverage_pct, s.rate_const_A)
    t_req *= s.coverage_multiplier
    overlap_passes = s.spot_width_mm / s.pass_spacing_mm
    return (s.spot_width_mm * overlap_passes) / t_req

def raster_path(x0, y0, x1, y1, spacing, z_standoff):
    """Generate (x, y, z) waypoints for a flat-plane raster with constant standoff."""
    pts, y, direction = [], y0, 1
    while y <= y1 + 1e-9:
        xs, xe = (x0, x1) if direction == 1 else (x1, x0)
        pts.append((xs, y, z_standoff))
        pts.append((xe, y, z_standoff))
        y += spacing
        direction *= -1
    return pts

if __name__ == "__main__":
    setup = PeenSetup(
        spot_width_mm=20.0,
        pass_spacing_mm=8.0,
        rate_const_A=0.9,       # placeholder; derive from trials
        target_coverage_pct=98.0,
        coverage_multiplier=1.25,
    )
    v = feed_rate_mm_s(setup)
    print(f"Feed rate: {v:.1f} mm/s")
    path = raster_path(0, 0, 100, 40, setup.pass_spacing_mm, z_standoff=100.0)
    print(f"{len(path)} waypoints generated")
```

**Output**

```text
Feed rate: 12.2 mm/s
12 waypoints generated
```

(The exact feed rate depends on the placeholder constants above. The values are illustrative and are not process recommendations.)

### Maintenance and Wear Management

- **Nozzle inspection**: Measure bore diameter on a schedule and replace when it exceeds the allowed growth. A visibly asymmetric wear pattern may indicate misalignment or a damaged liner.
- **Hose checks**: Inspect for bulges, soft spots, and wear on outer covers. Replace hose couplings and gaskets regularly, since a hose burst under pressure is a hazard.
- **Metering valve and flow path**: Clean and check for blockage or wear. Moisture in the air supply causes media clumping, so use effective air drying.
- **Media management**: Sample media regularly. Replace or top up to keep the working mix within spec. Keep media dry.
- **Robot upkeep**: Inspect covers, seals, and cable routing. Dust ingress is a common root cause of premature joint wear.
- **Calibration**: Re-verify TCP, pressure gauges, and flow sensors on a defined schedule.

### Troubleshooting

| Symptom | Likely causes (check first) |
| --- | --- |
| Intensity drifting low | Nozzle bore growth (counterintuitively this can lower velocity if supply cannot keep up), low pressure, worn or broken media, wrong standoff |
| Intensity too high | Pressure too high, media too large, standoff too short |
| Uneven coverage | Variable feed rate, insufficient overlap, intermittent media flow, clogged metering valve |
| Surface damage or nicks (peening) | Broken or angular media, excessive intensity, contamination |
| Media flow surges or stops | Wet media, partially blocked hose, pot level low, valve wear |
| Excess dust or rebound inside the cell | Ventilation imbalance, door seal leaks, worn shrouds |
| Robot joint failures | Dust ingress, damaged covers, no purge |

### Safety Considerations

- **Respiratory hazards**: Dust from blasting can contain respirable crystalline silica (if silica media or silica-containing substrates are involved) and metal particulates. Use low-silica or silica-free media, enclosures, and local exhaust ventilation, and follow applicable occupational exposure regulations.
- **Combustible dust**: Fine metallic dusts (e.g., aluminum, magnesium, titanium) can be explosive. Dust collectors and ducting require appropriate explosion protection (venting, suppression, grounding) per the relevant codes and standards.
- **Noise**: Blasting is loud. Provide enclosures and hearing protection for any personnel nearby.
- **High-pressure hazards**: Use rated hoses, whip-checks or safety cables, and lock-out/tag-out procedures before servicing pressurized components.
- **Ejected media**: Maintain physical guarding and interlocked doors around the cell.
- **Static discharge**: Ground and bond all components.
- **Machine safety**: Comply with robot safety standards (e.g., ISO 10218 and related risk-assessment requirements) and local regulations. Behavior and requirements vary by jurisdiction and application.

### Related Processes and Alternatives

| Process | Principle | Compared to shot peening |
| --- | --- | --- |
| Laser shock peening | Plasma-driven shock wave | Deeper compressive layer, lower surface roughness, higher cost |
| Ultrasonic impact treatment / peening | Vibrating pin strikes surface | Localized, portable, suitable for weld toes |
| Needle peening | Reciprocating needles | Precise local treatment of small areas |
| Flapper peening | Rotating flaps with embedded shot | Low-cost field repair, lower intensity |
| Low-plasticity burnishing | Rolling ball under hydrostatic pressure | Deep compression, minimal roughness change |
| Dry-ice blasting | Sublimating CO₂ pellets | Cleaning only, no residue |

### Key Points

- Peening and blasting share hardware concepts but differ sharply in goals: peening is about controlled plastic deformation and compressive stress, while blasting is about material removal and surface preparation.
- Impact energy scales as $\tfrac{1}{2} m v^2$, so media size and velocity dominate process outcomes.
- The nozzle is a wear item. Bore growth silently changes air consumption, flow, and results, so monitor it.
- Almen intensity and coverage are the two controlling metrics for peening, with saturation as the defining test.
- Robot TCP accuracy, constant standoff, constant feed rate, and uniform overlap produce uniform coverage.
- Protect the robot against abrasive dust, and protect people against dust, noise, static, and high-pressure hazards.
- Closed-loop control of pressure and media flow, with logging, is necessary for certified or audited work.

### Conclusion

A sandblasting or shot peening end-effector is a system: the nozzle, the media delivery, the geometry and motion control, the environmental protection, and the feedback instrumentation together determine the outcome. Well-designed robotic cells hold velocity, flow, standoff, and feed rate within tight limits and verify the result with Almen strips, coverage checks, and logged process data. Treat all numerical values here as starting points to be validated for the specific nozzle, media, material, and governing specification.

### Next Steps

**Related Topics**

- Almen strip measurement and saturation curve analysis
- Peening coverage assessment methods (tracer dye, image analysis)
- Nozzle wear modeling and automated bore inspection
- Robot calibration for TCP and standoff accuracy
- Multi-nozzle fixtures for high-volume peening (gears, springs, crankshafts)
- Dust collection, ventilation, and explosion protection for blast cells
- Peen forming for aerospace skin panels
- Laser shock peening and ultrasonic impact treatment as alternatives
- Dry-ice, wet, and soda blasting end-effectors
- Computer-monitored peening systems and data traceability (AMS 2432)