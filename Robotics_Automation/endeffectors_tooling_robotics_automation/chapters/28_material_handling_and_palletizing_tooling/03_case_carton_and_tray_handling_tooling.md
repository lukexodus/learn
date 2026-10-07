## Case, Carton, and Tray Handling Tooling


Case, carton, and tray handling tooling covers the end-effectors that pick, hold, transport, orient, and release secondary and tertiary packaging in end-of-line automation. Typical applications are case palletizing, depalletizing, case sortation, tray loading and unloading, carton blank feeding, and order-fulfillment mixed-case building. The core engineering problem is holding packaging that is lightweight but dimensionally variable, often porous, and easily crushed. It must be handled at high cycle rates without damage, slippage, or dropped loads.

### Scope and Definitions

| Term | Definition |
| --- | --- |
| **Case** | A corrugated or plastic secondary pack containing multiple primary units, most commonly a Regular Slotted Container (RSC), Half Slotted Container (HSC), or Full Overlap (FOL) case. |
| **Carton** | A paperboard or light-corrugated pack. This includes folded retail cartons, erected cartons, and flat carton blanks before erection. |
| **Tray** | An open-top or lidded shallow container. Variants include corrugated trays (often shrink-wrapped), display-ready trays, plastic returnable trays and crates, and food-grade trays. |
| **Tool Center Point (TCP)** | The reference frame at the working point of the end-effector, used to program picks and places. |
| **ISO 9409-1** | The standardized mechanical interface (flange) between a robot wrist and an end-effector. |
| **Edge Crush Test (ECT)** | A corrugated board property, in force per unit edge length, indicating stacking strength. |
| **Box Compression Test (BCT)** | The peak top-to-bottom compressive load a finished case withstands before collapse. |

### Package Characteristics That Drive Tooling Design

#### Packaging Types and Typical Tooling

| Package | Typical mass | Surface / structure | Primary tooling |
| --- | --- | --- | --- |
| Sealed RSC / HSC case | 2–25 kg | Porous kraft liner, taped flaps | Foam or cup vacuum, side clamp, hybrid |
| Heavy FOL or bulk case | 15–35 kg | Double-wall, stiff | Hybrid (vacuum + clamp), bottom-support tines |
| Shrink-wrapped corrugated tray | 1–15 kg | Smooth, non-porous film | Cup vacuum, lip-grip |
| Display-ready tray | 2–12 kg | Cut-outs, lipped edges | Lip-grip, side clamp |
| Returnable plastic crate (RPC) | 5–25 kg | Hand holes, rim, ribs | Hook or hand-hole grippers, clamp |
| Folded or erected carton | 0.05–2 kg | Thin paperboard | Small cup arrays |
| Flat carton blank | <0.5 kg | Thin, flexible | Cup vacuum from a magazine |

These ranges are typical and vary by industry and plant. Always design from the measured maximum mass and the full SKU dimension envelope.

#### Variables That Cause Handling Failures

- **Porosity:** Uncoated corrugated liner leaks air, which reduces vacuum level and demands higher flow capacity.
- **Surface condition:** Dust, wax or oil coatings, printed varnish, condensation (cold chain), and moisture lower friction and sealing quality.
- **Structural variability:** Bulging side walls, open or lifted flaps, crushed corners, and soft or sagging cases make flat-face sealing unreliable.
- **Load shift:** Loose contents in partially filled cases move during acceleration, which shifts the center of gravity (COG) and creates dynamic moments.
- **Dimensional tolerance:** Case-to-case size variation and flap overlap mean the tool must tolerate offsets in X, Y, and rotation.
- **Crush sensitivity:** Side clamping can bulge panels or crush contents. The BCT figure applies to top-to-bottom loading and does not protect side panels from clamp pressure.
- **Printed or retail-visible surfaces:** Cup marking, scuffing, or clamp-pad marks can be unacceptable on consumer-facing packaging.

#### Board Structure Reference

Corrugated flutes (A, B, C, E, F) differ in thickness and rigidity. Thicker flutes such as A and C offer better stacking strength and cushioning but tend to deform under side clamping. Finer flutes such as E and F give smoother faces, which suit printed cartons and cup sealing.

A widely used empirical estimate of case stacking strength is the McKee formula:

$$BCT \approx 5.87 \cdot ECT \cdot \sqrt{Z \cdot t}$$

where $ECT$ is edge crush strength (lbf/in), $Z$ is the case perimeter (in), and $t$ is board caliper (in). The result is in lbf. Treat it as an estimate rather than a guarantee, because humidity, flute damage, and print coverage change real performance.

### Tooling Families

#### Vacuum Grippers

Vacuum tooling grips the top (or occasionally side) face of a case using suction cups or foam seals. A pressure differential across the sealed area produces a normal holding force.

$$F_{vac} = \Delta P \cdot A_{eff} \cdot N$$

where $\Delta P$ is the gauge vacuum at the cup (Pa), $A_{eff}$ is the effective sealed area per cup (m²), and $N$ is the number of cups or active zones.

**Cup styles**

| Style | Best for | Notes |
| --- | --- | --- |
| Flat cup | Flat, rigid faces; high shear resistance | Minimal lateral deflection; poor on uneven faces |
| Bellows cup (1.5–3.5 folds) | Slight unevenness, height compensation, delicate cartons | Lower shear stability; more dead volume |
| Oval or elongated cup | Narrow faces, long cartons | Better surface-area use |
| Foam pad or foam gripper | Porous, rough, or irregular surfaces; mixed case sizes | Higher leakage tolerance; needs high-flow generator |
| Ribbed or textured cup | Slick, oily, or wet surfaces | Higher grip but more marking risk |

**Cup materials**

- **NBR (nitrile):** General-purpose, oil-resistant, common in palletizing.
- **Silicone:** Low marking, food-grade options, wide temperature range, lower abrasion resistance.
- **Polyurethane:** High wear resistance for abrasive surfaces and long service life.
- **Antistatic or conductive grades:** Used where electrostatic discharge matters.

**Vacuum generation options** (values are approximate; confirm with model datasheets)

| Generator | Typical gauge vacuum | Flow | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Single-stage ejector (venturi) | Up to roughly −85 to −90 kPa | Low | Compact, on-tool, no moving parts | Weak with porous cartons; consumes compressed air continuously |
| Multi-stage ejector | Moderate to deep | Medium to high | Better flow per unit of air consumed | Higher cost; still compressed-air dependent |
| Side-channel (regenerative) blower | Roughly −15 to −30 kPa | Very high | Excellent for porous corrugated and foam grippers | Shallower vacuum; electrical energy; hose volume and response delay |
| Rotary vane or claw dry pump | Roughly −80 to −95 kPa | High | Strong vacuum plus good flow | Maintenance, noise, remote mounting with long hoses |

For leaky, porous cartons, flow capacity usually matters more than peak vacuum. A generator that reads a deep vacuum with the cups sealed on a test plate can collapse to a low level on corrugated stock.

**Zone control.** Foam and multi-cup grippers are divided into zones, each controlled by its own valve or fitted with passive flow-limiting valves per cup. When a package covers only some cups, uncovered cups close or throttle, which preserves vacuum for covered cups. This lets one tool handle mixed case sizes.

**Strengths:** Fast pick, no side clearance needed between adjacent cases, gentle on contents, easy dense stacking.

**Limitations:** Shear capacity depends on friction, performance degrades on dusty or wet faces, and loss of vacuum without protection can drop the load.

#### Mechanical Clamp (Side-Squeeze) Grippers

Clamp grippers apply opposing forces to two or four side faces and rely on friction, so holding force scales with clamp force.

$$2\mu F_{clamp} \ge S \cdot m(g + a)$$

Solving for the force per pad:

$$F_{clamp} = \frac{S \cdot m(g + a)}{2\mu}$$

where $\mu$ is the friction coefficient between pad and case, $S$ is the safety factor, $m$ is case mass (kg), $g = 9.81$ m/s², and $a$ is peak acceleration of the motion (m/s²).

**Design features**

- Pad material: textured rubber or polyurethane, often with a profile or ribbing that conforms to corrugated faces.
- Actuation: pneumatic cylinders, electric servo axes (programmable stroke and force), or compliant fingers.
- Pad area: enough to keep clamp pressure below the crush limit of the side panel.
- Self-centering linkage: symmetric closing aligns the case to the TCP.
- Case-presence and clamp-position sensing for detecting wrong size, missed pick, or open-flap conditions.

**Strengths:** High reliability on heavy or contaminated cases, independent of surface porosity, and easy position verification.

**Limitations:** Needs lateral clearance between adjacent cases at pick and place, risk of panel bulge or content crushing, and slower for tightly packed layers.

#### Fork, Tine, and Bottom-Support Tooling

Fingers, forks, or sweep plates slide under a case, tray, or layer and carry it by supporting the bottom face. Clamps or a vacuum plate often add stability.

- Well suited to heavy cases, soft or sagging packs, and open-flap or damaged cases where top-face sealing is unreliable.
- Tines are thin, tapered, and sometimes powered with belts or rollers to reduce friction when sliding under the load.
- They require clearance beneath the case, so they suit depalletizing from a pallet or conveyor with a gap but are less suited to tight lateral stacking.

#### Hybrid Grippers

Hybrid tooling combines vacuum cups with side clamps, or vacuum with bottom-support tines. The vacuum provides fast, gentle pickup and part centering. The mechanical element provides a secondary hold against high lateral acceleration. Hybrids are common in high-speed palletizing and for heavy, shifting loads.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img" aria-label="Hybrid vacuum and side-clamp case gripper (svg_diagram)">
<title>Hybrid Vacuum and Side-Clamp Case Gripper (svg_diagram)</title>
<rect width="640" height="380" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Hybrid Vacuum and Side-Clamp Case Gripper (svg_diagram)</text>
<rect x="290" y="40" width="60" height="26" fill="#bdc3c7" stroke="#333333" />
<text x="360" y="58" font-family="sans-serif" font-size="12" fill="#111111">Tool flange (ISO 9409-1)</text>
<rect x="150" y="66" width="340" height="24" fill="#d5dbdb" stroke="#333333" />
<text x="320" y="83" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Gripper frame</text>
<rect x="194" y="90" width="12" height="22" fill="#7f8c8d" stroke="#333333" />
<polygon points="192,112 208,112 222,132 178,132" fill="#2c3e50" />
<rect x="314" y="90" width="12" height="22" fill="#7f8c8d" stroke="#333333" />
<polygon points="312,112 328,112 342,132 298,132" fill="#2c3e50" />
<rect x="434" y="90" width="12" height="22" fill="#7f8c8d" stroke="#333333" />
<polygon points="432,112 448,112 462,132 418,132" fill="#2c3e50" />
<rect x="160" y="132" width="320" height="170" fill="#e8c99b" stroke="#7a5c2e" stroke-width="2" />
<text x="320" y="200" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Corrugated case (mass m)</text>
<rect x="146" y="90" width="14" height="200" fill="#3498db" stroke="#1b4f72" />
<rect x="480" y="90" width="14" height="200" fill="#3498db" stroke="#1b4f72" />
<line x1="106" y1="190" x2="144" y2="190" stroke="#c0392b" stroke-width="3" marker-end="url(#arr)" />
<line x1="534" y1="190" x2="496" y2="190" stroke="#c0392b" stroke-width="3" marker-end="url(#arr)" />
<text x="106" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#c0392b">F_clamp</text>
<text x="534" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#c0392b">F_clamp</text>
<rect x="160" y="302" width="90" height="10" fill="#95a5a6" stroke="#333333" stroke-dasharray="4 3" />
<rect x="390" y="302" width="90" height="10" fill="#95a5a6" stroke="#333333" stroke-dasharray="4 3" />
<line x1="320" y1="240" x2="320" y2="330" stroke="#c0392b" stroke-width="3" marker-end="url(#arr)" />
<text x="330" y="345" font-family="sans-serif" font-size="12" fill="#c0392b">Load m(g + a)</text>
<text x="320" y="368" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Dark: vacuum cups | Blue: side clamp plates | Grey dashed: optional bottom-support tines</text>
</svg>

#### Tray and Crate Handling Tooling

Trays differ from closed cases because they are open-topped, lipped, or perforated, and the contents may be exposed or fragile.

- **Lip-grip claws:** Fingers hook under or clamp over the rim or lip of the tray. This works for plastic trays and corrugated display trays with a stiff flange.
- **Hook and hand-hole grippers:** Hooks or internal expanding pins enter hand holes or cut-outs in returnable crates.
- **Internal expanding grippers:** Inserts push outward against inner walls. They suit crates with solid inner walls, but may contact the product, so food and hygiene rules matter.
- **Vacuum on film or lid:** Shrink-wrapped corrugated trays and lidded trays present a smooth non-porous face suited to cup vacuum.
- **Denesting and stack tooling:** Separator fingers or vacuum plates lift one tray from a nested stack. Pitch and separation timing depend on tray geometry.
- **Food and wash-down environments:** Use stainless steel or compliant polymers, IP69K-rated components, food-contact materials, and hygienic design that avoids crevices.

#### Multi-Case and Row Tooling

A single robot cycle can move multiple cases (for example two, three, or four at once) to increase throughput.

$$T = \frac{3600 \cdot n}{t_c}$$

where $T$ is cases per hour, $n$ is cases per pick, and $t_c$ is the cycle time in seconds.

Multi-pick tools usually need adjustable pitch (servo or pneumatic spacing), individually controlled vacuum or clamp zones, and the ability to place cases one row at a time or as a block.

#### Carton Blank and Erected Carton Pick-and-Place

Light cartons and flat blanks are picked from magazines or conveyors by high-speed robots such as delta and SCARA types.

- Small cup arrays or thin foam pads with low dead volume give fast response.
- Short hoses and on-tool ejectors minimize vacuum build-up and release times.
- Blow-off pulses at release ensure the carton separates cleanly.
- For flat blanks, cups on a rotating or oscillating arm peel the blank off a magazine stack.

### Force, Payload, and Throughput Calculations

#### Holding Force

For a top (horizontal-face) vacuum pick, the load acts normal to the cup face:

$$F_{req} = S \cdot m(g + a)$$

For a side (vertical-face) vacuum pick, the load is shear that friction must resist:

$$F_{req} = \frac{S \cdot m(g + a)}{\mu}$$

Safety factors are commonly cited around 1.5–2 for top picks and 2–4 or higher for side picks, but the exact values are vendor- and application-specific. Confirm with the gripper manufacturer's sizing method.

The required total effective cup area is:

$$A_{total} = \frac{F_{req}}{\Delta P}$$

The effective diameter per cup follows from $d_{eff} = 2\sqrt{A_{cup}/\pi}$, where $A_{cup} = A_{total}/N$.

#### Wrist Moment and Payload Budget

The total payload at the robot wrist includes the tool:

$$m_{case,max} = m_{rated} - m_{tool}$$

For example, a robot with a rated payload of 60 kg and an 18 kg multi-pick tool leaves 42 kg for the cases, subject also to the manufacturer's inertia and COG limits.

An offset COG creates a static wrist moment:

$$M = m \cdot g \cdot d_{cog}$$

For a 12 kg case with a 0.15 m COG offset, $M = 12 \times 9.81 \times 0.15 \approx 17.66$ N·m, before dynamic effects.

**Example**

A calculator for the vacuum and clamp sizing equations (assumed values: friction $\mu = 0.5$, ΔP = 50 kPa at the cup, 4 cups):

```python
import math

G = 9.81  # m/s^2

def vacuum_sizing(mass_kg, accel, safety, delta_p_kpa, n_cups,
                  side_grip=False, mu=0.5):
    """Required holding force and effective cup size."""
    load_n = mass_kg * (G + accel)
    f_req = load_n * safety / mu if side_grip else load_n * safety
    area_total_cm2 = f_req / (delta_p_kpa * 1000.0) * 1e4
    area_cup_cm2 = area_total_cm2 / n_cups
    d_eff_mm = 2.0 * math.sqrt(area_cup_cm2 / math.pi) * 10.0
    return f_req, area_total_cm2, area_cup_cm2, d_eff_mm

def clamp_sizing(mass_kg, accel, safety, mu, pad_area_cm2):
    """Clamp force per pad (two opposing pads) and resulting pad pressure."""
    load_n = mass_kg * (G + accel)
    f_pad = load_n * safety / (2.0 * mu)
    pressure_kpa = f_pad / (pad_area_cm2 * 1e-4) / 1000.0
    return f_pad, pressure_kpa

f, a_tot, a_cup, d = vacuum_sizing(12, 4.0, 2.0, 50, 4)
print(f"Top pick : F_req={f:.1f} N, A_total={a_tot:.2f} cm^2, "
      f"A_cup={a_cup:.2f} cm^2, d_eff={d:.1f} mm")

f, a_tot, a_cup, d = vacuum_sizing(12, 4.0, 3.0, 50, 4, side_grip=True, mu=0.5)
print(f"Side pick: F_req={f:.1f} N, A_total={a_tot:.2f} cm^2, "
      f"A_cup={a_cup:.2f} cm^2, d_eff={d:.1f} mm")

f_pad, p = clamp_sizing(12, 4.0, 2.0, 0.5, 150)
print(f"Clamp    : F_pad={f_pad:.1f} N per pad, pad pressure={p:.1f} kPa")
```

**Output**



```
Top pick : F_req=331.4 N, A_total=66.29 cm^2, A_cup=16.57 cm^2, d_eff=45.9 mm
Side pick: F_req=994.3 N, A_total=198.86 cm^2, A_cup=49.72 cm^2, d_eff=79.6 mm
Clamp    : F_pad=331.4 N per pad, pad pressure=22.1 kPa
```

The comparison shows why a vacuum-only side pick demands cups that are nearly twice the diameter of those used for a top pick. This is why hybrid or clamp tooling is typical for side-face handling. The friction coefficient $\mu = 0.5$ is an assumed starting value [Inference]. Real values depend on cup or pad material, board coating, and contamination, so measure it on actual packaging.

The calculation also does not capture leakage on porous board, which lowers the real vacuum at the cup. It should be validated on representative stock.

### Vacuum and Pneumatic Circuit Design

```mermaid
flowchart LR
    A["Compressed air or blower input"] --> B["Vacuum generator: ejector, blower or pump"]
    B --> C["Filter"]
    C --> D["Vacuum sensor or switch"]
    D --> E["Manifold"]
    E --> F["Zone valve 1"]
    E --> G["Zone valve 2"]
    F --> H["Cups or foam zone 1"]
    G --> I["Cups or foam zone 2"]
    J["PLC or robot I/O"] --> B
    J --> F
    J --> G
    D --> J
```

**Design guidance**

- **Filtration:** Corrugated dust clogs generators and valves. Use serviceable inline filters near the cups and size them for dust load.
- **Hose sizing:** Short, large-bore hoses reduce vacuum build-up and release time. Long or narrow hoses delay grip and release.
- **Dead volume:** Minimize the volume between generator and cups for fast response, especially on light cartons.
- **Check or flow-limiting valves:** Per-cup valves keep one uncovered or failed cup from collapsing the whole circuit.
- **Blow-off:** A short compressed-air pulse at release breaks the seal and helps cartons detach cleanly.
- **Energy saving:** Use vacuum switches or air-saving controls that cut ejector air once the target vacuum is reached, with a threshold and hysteresis to avoid cycling.
- **Noise:** Ejector exhaust can be loud, so use silencers and verify the noise level against site requirements.

### Structural and Mechanical Design

- **Mass budget:** Every kilogram of tool mass reduces usable payload and adds to inertia, which slows acceleration. Use aluminum extrusion or plate, carbon-fiber tube, or additively manufactured polymer structures where load permits.
- **COG alignment:** Align the combined tool-plus-case COG close to the flange axis to reduce wrist moment and vibration.
- **Compliance:** Spring-loaded or floating cup mounts compensate for height variation and avoid crushing cartons on contact.
- **Stiffness and vibration:** A flexible tool excites oscillation at the end of fast moves, which delays placement settling. [Inference] Aim for a structure whose natural frequency is well above the dominant motion excitation, and verify by test.
- **Quick-change interfaces:** Tool changers allow format changes and the use of one robot for multiple tool types. Use ISO 9409-1 flanges where compatible.
- **Dress pack and rotary unions:** Hose and cable routing must tolerate wrist rotation without snagging or kinking.
- **Adjustable geometry:** Servo or manual adjustment axes handle changes in case length and width. Recipe-driven positioning reduces changeover time.
- **Clearance envelope:** The tool plus clamp plates must fit between neighboring cases and pallet edges at place. Allow clearance margins for tolerance and for clamp opening.

### Release and Placement Strategies

- **Blow-off release:** Vacuum is cut and a short air pulse separates the case from cups.
- **Stripper or push-off plates:** A plate fixed to the frame holds the case in position while the tool lifts away.
- **Controlled lower-and-release:** The tool lowers to a defined contact height or force threshold before release, avoiding drop-induced bounce or misalignment.
- **Squaring and compression:** Pushing the case against its neighbors or a guide yields a tight layer. Control the push force to avoid damaging the contents.
- **Clamp opening sequence:** For clamp tools, open slowly enough to avoid dragging the case sideways.

### Sensing and Verification

| Sensor | Purpose | Notes |
| --- | --- | --- |
| Vacuum switch or analog vacuum sensor | Confirms seal and monitors leakage | Set thresholds from measured values with margin; analog allows trend monitoring |
| Case-presence proximity sensor | Detects case at the gripper face before grip | Prevents empty picks |
| Clamp position or stroke sensor | Verifies width and detects wrong case size | Useful for format validation |
| Photoelectric sensors / light curtains | Detects case on conveyor, pallet edge, or gap | Used for pick triggering and layer checks |
| Force/torque or payload verification | Detects double picks and dropped loads | Compares measured load against expected mass |
| 2D / 3D vision | Locates cases for depalletizing mixed SKUs | Provides pose and dimensions for zone and clamp selection |
| Barcode or RFID reader | Identifies case or SKU | Supports routing and recipe selection |

### Control Sequence

A pick-and-place handshake for a vacuum case gripper commonly follows: approach, contact, vacuum on, vacuum verified, lift, transit with continuous vacuum monitoring, place, release with blow-off, and retract. The following IEC 61131-3 Structured Text example shows the logic. It is illustrative and non-safety-rated, and behavior varies by controller platform and hardware.

```iecst
VAR
    State        : INT := 0;
    GripCmd      : BOOL;     (* vacuum generator / valve ON *)
    BlowOff      : BOOL;     (* release pulse *)
    VacOK        : BOOL;     (* vacuum above threshold *)
    CasePresent  : BOOL;     (* face proximity sensor *)
    PickReq      : BOOL;
    AtPlace      : BOOL;
    ResetCmd     : BOOL;
    MotionHold   : BOOL;
    Fault        : INT := 0;
    tVac         : TON;      (* vacuum build-up timeout *)
    tRelease     : TON;      (* blow-off duration *)
END_VAR

tVac(IN := (State = 10), PT := T#1500MS);
tRelease(IN := (State = 40), PT := T#150MS);

CASE State OF
    0:  (* Idle at pick approach *)
        IF PickReq AND CasePresent THEN
            GripCmd := TRUE;
            State := 10;
        END_IF;

    10: (* Wait for vacuum build-up *)
        IF VacOK THEN
            State := 20;
        ELSIF tVac.Q THEN
            GripCmd := FALSE;
            Fault := 1;          (* no seal achieved *)
            State := 99;
        END_IF;

    20: (* Transit: monitor vacuum continuously *)
        IF NOT VacOK THEN
            MotionHold := TRUE;
            Fault := 2;          (* grip lost during transit *)
            State := 99;
        ELSIF AtPlace THEN
            State := 30;
        END_IF;

    30: (* Release at place *)
        GripCmd := FALSE;
        BlowOff := TRUE;
        State := 40;

    40: (* Hold blow-off briefly, then finish *)
        IF tRelease.Q THEN
            BlowOff := FALSE;
            State := 0;
        END_IF;

    99: (* Latched fault until reset *)
        IF ResetCmd THEN
            Fault := 0;
            MotionHold := FALSE;
            State := 0;
        END_IF;
END_CASE;
```

Production systems usually add debounce on the vacuum signal, leakage-rate trending, handling for partial vacuum, and a safety-rated stop function when grip is lost over a hazardous area.

### Safety Considerations

- **Loss of vacuum or air:** A power or supply failure can drop the load. Mitigations include per-cup check valves, vacuum reservoirs, valves that hold the circuit, and mechanical secondary retention (clamps or tines).
- **Drop zones:** Keep personnel out of areas under moving loads using guarding, light curtains, or area scanners.
- **Standards:** Robot cells are typically assessed under ISO 10218-1 and ISO 10218-2, with safety-related control functions evaluated under ISO 13849-1. Collaborative applications reference ISO/TS 15066 for contact force and pressure limits. ISO 14539 provides vocabulary and characteristics for grasp-type grippers. Check the current editions and local regulations.
- **Collaborative palletizing:** Tools should avoid sharp edges and pinch points, limit clamp force and speed, and consider the contact with the load as well as the tool.
- **Clamp pinch points:** Guard or force-limit clamp plates and tines, and design stroke ends to avoid trapping fingers.
- **Hose and cable snag hazards:** Route through the dress pack and secure against whip on loss of pressure.

### Maintenance and Troubleshooting

| Symptom | Likely causes | Typical remedies |
| --- | --- | --- |
| Slow vacuum build-up or weak grip | Clogged filter, worn cups, leaking fittings, undersized generator | Replace filters and cups, leak-test fittings, check flow capacity |
| Intermittent drops in transit | Marginal vacuum threshold, dust or moisture on cartons, high acceleration | Raise margin, add secondary clamp, reduce acceleration, clean the surface |
| Cups marking cartons | Hard or dirty cup material, excessive vacuum | Switch to softer or silicone cups or foam, lower vacuum |
| Cases skewed after release | Slow blow-off, case drag during clamp open, uneven vacuum | Tune release timing, slow clamp opening, check zones |
| Panel bulging or crushed contents | Excess clamp force or small pad area | Lower force, enlarge pads, add vacuum assist |
| Double picks | Static or sticking between layers, sensor miss | Add detection (payload or height), adjust separation |
| Cold-room failures | Condensation, stiff cup material, frozen valves | Use low-temperature cup compounds, dry air, heated enclosures |

### Selection Guide

```mermaid
flowchart TD
    A["Package to handle"] --> B{"Closed top face and flaps?"}
    B -- Yes --> C{"Porous or dusty surface?"}
    B -- No --> D["Mechanical clamp or fork support"]
    C -- Yes --> E["Foam or high-flow vacuum, blower or pump"]
    C -- No --> F["Cup array with ejector"]
    E --> G{"Heavy or high acceleration?"}
    F --> G
    G -- Yes --> H["Hybrid: vacuum plus side clamp or bottom tines"]
    G -- No --> I["Vacuum only"]
    D --> J{"Open-top tray or crate?"}
    J -- Yes --> K["Lip, hook or hand-hole gripper"]
    J -- No --> L["Side-squeeze with conforming pads"]
```

| Criterion | Vacuum | Clamp | Fork / tine | Hybrid |
| --- | --- | --- | --- | --- |
| Tight lateral spacing at pick/place | Excellent | Needs clearance | Needs clearance | Depends on clamp design |
| Porous or dirty surface | Needs high-flow foam | Excellent | Excellent | Good |
| Heavy loads | Limited by area and shear | Good | Excellent | Excellent |
| Open flaps or damaged cases | Poor | Fair | Excellent | Good |
| Mixed case sizes | Good with zoning | Needs adjustment | Needs adjustment | Good |
| Cycle speed | Fast | Moderate | Moderate | Fast |
| Mechanical complexity | Low | Medium | Medium | Higher |

### Application Walkthroughs

**Example: High-Speed Case Palletizing**

A 4-axis palletizing robot handles sealed RSC cases of 8–18 kg, picking two at a time from an infeed conveyor. The tool uses a foam vacuum plate with two zones, supplied by a side-channel blower, plus pneumatic side clamps that close after vacuum is verified. A stripper plate holds the cases in position during release. Sensors confirm vacuum per zone and clamp position, and a recipe selects pitch and clamp stroke for each SKU. At a 5.0 s cycle with two cases per pick, throughput is $T = 3600 \times 2 / 5.0 = 1440$ cases/hour.

**Example: Mixed-SKU Depalletizing**

A vision-guided robot with a zoned foam gripper unloads mixed cases from a pallet. The vision system returns case pose and dimensions, and the controller enables only the zones fully covered by the case. Bottom-support tines assist for heavy or soft cases. A force/torque or payload check detects double picks.

**Example: Food Tray Handling**

A wash-down tray handler uses stainless lip-grip claws to lift plastic trays from a stack. A denest unit separates each tray, and the claws grip the rim without touching the contents. Components carry an IP69K rating and food-contact materials, and the design avoids crevices to support cleaning.

### Practical Best Practices

**Key Points**

- Size vacuum for the real vacuum level at the cup on the actual packaging, not the generator's peak rating.
- Prioritize flow capacity over deep vacuum for porous corrugated.
- Use hybrid tooling when acceleration, load shift, or product variability leaves little margin.
- Keep tool mass low, and align the COG with the flange axis.
- Verify grip with sensors before lift and monitor it through transit.
- Limit clamp pressure to protect side panels and contents, since BCT does not describe side-load tolerance.
- Test on representative packaging, including dusty, damp, bulged, and damaged samples.
- Plan for format changeover with recipe-driven adjustment axes and quick-change interfaces.
- Design for secondary retention and safe behavior on power or air loss.
- Validate friction, leakage, and cycle time empirically, because published values vary by material and condition.

**Conclusion**

Case, carton, and tray tooling is a combination of vacuum, mechanical, and hybrid solutions chosen against package structure, surface condition, load, motion profile, and hygiene requirements. Reliable designs come from calculating holding forces with appropriate safety factors, choosing generators for flow as well as vacuum level, and protecting packaging from crush and marking. They also depend on sensing grip health continuously and respecting safety standards for dropped-load hazards.

**Related Topics**

- Layer gripper and pallet layer handling tooling
- Bag and sack gripping tooling
- Slip sheet and pallet handling end-effectors
- Vacuum generator selection: ejectors, blowers, and pumps
- Gripper force and friction measurement methods
- Tool changers and automatic changeover systems
- Vision-guided depalletizing and mixed-case handling
- Collaborative palletizing safety and tool design
- Hygienic and wash-down end-effector design
- Delta and SCARA pick-and-place tooling for cartons and trays