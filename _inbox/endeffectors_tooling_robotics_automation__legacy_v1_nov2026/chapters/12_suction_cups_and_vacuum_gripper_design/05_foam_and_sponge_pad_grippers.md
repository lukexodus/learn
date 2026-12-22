## Foam and sponge pad grippers

### Overview

A **foam pad gripper**, also called a **sponge pad gripper** or **foam gripper**, is a vacuum end-effector whose contact interface is a compliant cellular elastomer pad, usually open-cell foam, closed-cell foam, or sponge rubber. The pad sits between a rigid vacuum plate (a manifold with chambers or grooves) and the workpiece. A vacuum generator lowers the pressure inside the plate. The pad conforms to the part surface, limits leakage at the contact, and distributes the vacuum over a large area.

**Vacuum holding** relies on a pressure difference. The ambient atmosphere pushes the part against the gripper with a force equal to the pressure difference across the sealed area. This reference uses $\Delta p$ for the **vacuum level**, meaning how far the internal pressure is below ambient. A **vacuum generator** is an ejector (venturi), a blower, or a pump. Its **free-air flow** is the volume flow it can extract, expressed at ambient conditions.

Foam grippers differ from single suction cups in how they treat leakage. A suction cup relies on a nearly airtight seal at a modest flow. A foam gripper tolerates controlled leakage and compensates with high flow from the vacuum generator. This makes foam grippers suitable for:

- Corrugated cartons, folding boxes, and packaged goods with slightly uneven or porous surfaces
- Wooden boards, plywood, and panels with rough or open-pored surfaces
- Sheet metal and plates with burrs, perforations, or oil film (with a suitable foam material)
- Bags and flexible packaging that are partially filled, where the pad supports a large area
- Mixed-format palletizing and depalletizing, where part sizes change from pick to pick and the gripper plate must cover many footprints

**Key Points**

- Holding force follows $F_{v}=\eta_{A}\,\Delta p\,A_{act}$. The foam's job is to keep $\Delta p$ attainable across a large, uneven, or slightly porous area.
- Foam grippers are flow-limited. The vacuum level is set by the balance between generator flow and total leakage, so generator selection is as important as pad area.
- Closed-cell foam acts mainly as a compressible gasket. Open-cell foam or sponge also lets air flow through the pad body, distributing vacuum across the part surface, and it leaks more.
- Zoning (valves that isolate uncovered pad areas) reduces leakage and generator size dramatically when part sizes vary.
- Foam adds friction and compliance, which helps resist lateral loads and tolerates height variation. Its limits are compression set, wear, contamination, and slower release.
- All numeric ranges in this reference are indicative and vary by manufacturer, material, and design. Behavior varies with surface, humidity, wear, and supply conditions and must be validated per application.

### Operating Principle

When the gripper is pressed lightly onto the part, the foam conforms to the surface. When the vacuum generator starts, air is drawn out of the chambers and through the pad. The part is pressed against the foam by atmospheric pressure acting on its outside surface. The foam compresses slightly, which improves the seal and raises friction. Leakage continues through the pad edge, the part's surface porosity, and any uncovered pad area, so the vacuum generator must keep pumping. The resulting vacuum level is the point where generator flow equals leakage flow.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" role="img">
<title>Foam Pad Gripper Cross-Section (svg_diagram)</title>
<rect x="0" y="0" width="640" height="330" fill="#ffffff" />
<text x="320" y="22" font-family="sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#222222">Foam Pad Gripper Cross-Section (svg_diagram)</text>
<rect x="190" y="52" width="40" height="28" fill="#9fc5e8" stroke="#222222" />
<text x="210" y="45" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">To vacuum generator</text>
<rect x="410" y="52" width="40" height="28" fill="#e6b8af" stroke="#222222" />
<line x1="415" y1="57" x2="445" y2="75" stroke="#aa3333" stroke-width="2" />
<line x1="445" y1="57" x2="415" y2="75" stroke="#aa3333" stroke-width="2" />
<text x="430" y="45" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">Zone valve (closed)</text>
<rect x="100" y="80" width="440" height="40" fill="#dfe6ee" stroke="#222222" />
<rect x="120" y="92" width="180" height="16" fill="#cfe8ff" stroke="#222222" />
<text x="210" y="104" font-family="sans-serif" font-size="10" text-anchor="middle" fill="#222222">Chamber A (vacuum)</text>
<rect x="340" y="92" width="180" height="16" fill="#eeeeee" stroke="#222222" />
<text x="430" y="104" font-family="sans-serif" font-size="10" text-anchor="middle" fill="#222222">Chamber B (isolated)</text>
<line x1="320" y1="80" x2="320" y2="182" stroke="#222222" stroke-dasharray="4,3" />
<rect x="100" y="120" width="440" height="36" fill="#f6e7b4" stroke="#222222" />
<circle cx="130" cy="128" r="2.5" fill="none" stroke="#8a6d2f" />
<circle cx="170" cy="128" r="2.5" fill="none" stroke="#8a6d2f" />
<circle cx="250" cy="128" r="2.5" fill="none" stroke="#8a6d2f" />
<circle cx="290" cy="128" r="2.5" fill="none" stroke="#8a6d2f" />
<circle cx="150" cy="150" r="2.5" fill="none" stroke="#8a6d2f" />
<circle cx="230" cy="150" r="2.5" fill="none" stroke="#8a6d2f" />
<circle cx="270" cy="150" r="2.5" fill="none" stroke="#8a6d2f" />
<text x="210" y="143" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">Foam / sponge pad</text>
<text x="430" y="143" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">Foam pad (not in use)</text>
<rect x="100" y="156" width="220" height="26" fill="#f2d7a0" stroke="#222222" />
<text x="210" y="173" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">Workpiece (carton)</text>
<line x1="210" y1="225" x2="210" y2="188" stroke="#222222" stroke-width="2" marker-end="url(#arrFoam)" />
<text x="225" y="214" font-family="sans-serif" font-size="11" fill="#222222">Holding force F_v</text>
<line x1="60" y1="190" x2="98" y2="152" stroke="#222222" stroke-width="1.5" marker-end="url(#arrFoam)" />
<text x="20" y="206" font-family="sans-serif" font-size="11" fill="#222222">Edge leakage</text>

<text x="430" y="178" font-family="sans-serif" font-size="11" text-anchor="middle" fill="`#222222`">Uncovered zone: valve closed, no flow</text>

<text x="320" y="265" font-family="sans-serif" font-size="11" text-anchor="middle" fill="`#222222`">Atmosphere pushes the part onto the pad; the pad conforms, seals, and adds friction.</text>

<text x="320" y="285" font-family="sans-serif" font-size="11" text-anchor="middle" fill="`#222222`">Leakage at the edge and through the part must be matched by generator flow.</text>

<text x="320" y="305" font-family="sans-serif" font-size="11" text-anchor="middle" fill="`#222222`">Closing valves on uncovered zones removes the largest leak path.</text>

</svg>

#### Holding Mechanisms

| Mechanism | Description |
| --- | --- |
| Pressure-difference force | Atmospheric pressure acts on the part's outer surface; force scales with $\Delta p$ and the sealed area |
| Compliance and seal | The foam fills surface roughness, steps, and small gaps, so a usable $\Delta p$ can be sustained despite an imperfect seal |
| Friction | Compressed foam has a high friction coefficient against many surfaces, resisting sliding under lateral acceleration |
| Through-pad flow (open-cell) | Air flows through the pad pores, spreading the vacuum across the part face rather than only at discrete holes |
| Zoning | Valves isolate uncovered or unused areas so flow is spent only where a part is present |

### Foam and Sponge Materials

The cell structure is the first selection variable.

| Property | Closed-cell foam | Open-cell foam or sponge |
| --- | --- | --- |
| Air path | Cells sealed; air does not pass through the pad body | Interconnected pores; air passes through the pad |
| Main role | Gasket or sealing frame around vacuum openings | Full-face pad that distributes vacuum across the part |
| Leakage tendency | Low through the pad; leakage mainly at the part contact | Higher; leakage also through pad edges and unmasked area |
| Surface | Often has a skin or smooth cut surface | Pores exposed at the face |
| Conformity | Good for gasket use; stiffness depends on density | Very soft and conformable; lower stiffness |
| Contamination | Resists water and oil better | Absorbs dust, oil, and moisture; harder to clean |

Common materials (indicative properties; verify against supplier datasheets and test on the actual part):

| Material | Typical Structure | Indicative Temperature Range | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| EPDM sponge | Closed-cell (also open) | −40 °C to +120 °C | Weather, ozone, and water resistance; good seal; economical | Poor oil and fuel resistance; may mark light surfaces |
| Neoprene (CR) foam | Closed-cell | −30 °C to +100 °C | Balanced oil and weather resistance | May mark surfaces; moderate compression set |
| Nitrile (NBR) foam | Closed-cell | −30 °C to +100 °C | Oil and grease resistance | Limited ozone and UV resistance |
| Silicone foam | Closed- or open-cell | −50 °C to +200 °C | Wide temperature range; low marking; available in food and clean grades | Higher cost; lower tear and abrasion strength |
| Polyurethane (PU) foam | Open-cell | −20 °C to +80 °C | Light, soft, strong through-pad flow | Wear, dust and oil absorption; polyester grades can hydrolyze in hot, humid use |
| PE or EVA foam | Closed-cell | −40 °C to +70 °C | Low cost, clean | Stiffer; poor conformity; higher compression set |

**Selection factors**

1. **Surface roughness and porosity of the part**: rough or porous parts need a soft, conformable pad; very porous parts need high generator flow regardless.
2. **Contamination**: oily sheet metal calls for NBR or skinned closed-cell foam; dusty cartons favor easily replaceable or washable pads.
3. **Marking**: dark elastomers can transfer residue to light or coated surfaces; check on sample parts.
4. **Temperature and chemicals**: follow the material's service range and resistance data.
5. **Cleanliness requirements**: food, pharma, and cleanroom use call for certified or low-particle materials.
6. **Wear**: abrasive surfaces (rough wood, cement-board, sharp-edged sheet) shorten pad life.

### Gripper Architecture

#### Main Components

- **Vacuum plate (manifold)**: usually aluminum, with machined chambers or grooves that distribute vacuum across the pad.
- **Foam pad**: adhesive-backed, clamped in a frame, or bonded. It may be a full-face sheet or a gasket frame.
- **Zone dividers**: walls in the plate that create independent chambers.
- **Zone valves**: mechanical (self-closing or part-actuated) or solenoid-operated valves that isolate uncovered zones.
- **Vacuum generator**: multi-stage ejector, blower (for example side-channel), or pump, sized for flow rather than only for ultimate vacuum.
- **Filter**: particle filter between the plate and the generator, to protect the generator from dust, especially from cartons.
- **Vacuum sensor**: switch or analog transducer for grip verification and leak monitoring.
- **Blow-off valve**: short pressure pulse to release the part and clear the pad.
- **Mounting interface**: robot flange (for example ISO 9409-1) through an adapter, often with a compliance element to accommodate tilt.

```mermaid
flowchart LR
    A["Compressed air / power"] --> B["Vacuum generator: ejector, blower, or pump"]
    B --> C["Filter"]
    C --> D["Zone valves"]
    D --> E["Vacuum plate chambers"]
    E --> F["Foam or sponge pad"]
    F --> G["Workpiece"]
    H["Vacuum sensor"] --> I["Controller"]
    I --> B
    I --> D
    I --> J["Blow-off valve"]
    J --> E
```

#### Common Variants

| Variant | Description | Typical Use |
| --- | --- | --- |
| Full-face open-cell pad | Sponge covers the whole plate; vacuum acts through the pad body | Cartons, boards, mixed-size picking |
| Closed-cell gasket frame | Closed-cell foam strips form a sealing perimeter around open chambers | Sheets, panels, smooth or lightly textured parts |
| Perforated foam over grooved plate | Foam with holes aligned to plate channels | Parts with fine surface texture; adjustable flow paths |
| Zone-segmented gripper | Independently valved zones, passive or actuated | Variable footprints, layer picking |
| Mask-adjustable gripper | Manually or automatically placed plugs or masks cover unused areas | Small product families |
| Skin-on-foam pad | Open-cell body with a thin closed skin and defined perforations | Applications that need controlled flow and easier cleaning |
| Foam array on a modular bar | Several smaller foam pads on a rail or frame | Large bags, trays, or irregular loads |

### Holding Force and Flow Models

The following are simplified models for early sizing. Real behavior depends on the part surface, pad wear, and the generator characteristic, and it must be verified by testing.

#### Holding Force

For an active (covered and vacuum-supplied) pad area $A_{act}$ and an area-efficiency factor $\eta_{A}\le 1$ that accounts for groove, frame, and edge areas where vacuum does not act:

$$F_{v}=\eta_{A}\,\Delta p\,A_{act}$$

For a part of mass $m$ lifted with vertical acceleration $a_{v}$ and safety factor $S$:

$$F_{req}=S\,m\,(g+a_{v})$$

When the part hangs below the gripper and accelerates sideways at $a_{h}$ with friction coefficient $\mu$ between pad and part, the friction-limited requirement is:

$$\mu\,F_{v}\ge S\,m\,a_{h}$$

The governing requirement is the larger of the vertical and friction-limited values. The minimum active area is:

$$A_{min}=\frac{F_{req}}{\eta_{A}\,\Delta p}$$

Offset loads must also be checked. The center of mass should lie within the area of the active zones, and zones should be arranged so the resultant vacuum force acts near the part's center of mass. Otherwise, a tilting moment can peel the part from one edge even when the total force is sufficient.

#### Leakage Flow

Leakage paths include the pad edge against the part, the porosity of the part surface, gaps between the part and uncovered pad areas, and exposed open-cell pad faces. A common first-pass model treats the total leakage as an equivalent orifice of area $A_{leak}$ with discharge coefficient $C_{d}$ (about 0.6 for a sharp-edged orifice [Inference]):

$$Q_{leak}=C_{d}\,A_{leak}\sqrt{\frac{2\,\Delta p}{\rho_{air}}}$$

[Inference] This incompressible form is only an approximation. It is reasonable when the absolute pressure ratio stays above about 0.53, which covers vacuum levels below roughly 48 kPa at sea-level atmosphere, and it loses accuracy as the flow nears choked conditions. Leakage through a porous part or through the pad pores can follow Darcy-type laminar flow at low speeds and turns non-Darcy at higher flow. Both effects mean equivalent leak areas should be measured on the real part rather than assumed.

#### Operating Point

The vacuum level settles where generator flow at that level equals leakage flow:

$$Q_{p}(\Delta p)=Q_{leak}(\Delta p)$$

A simple linear approximation of an ejector characteristic, with free-air capacity $Q_{max}$ at zero vacuum and maximum achievable vacuum $\Delta p_{max}$, is:

$$Q_{p}(\Delta p)\approx Q_{max}\left(1-\frac{\Delta p}{\Delta p_{max}}\right)$$

[Inference] Real ejector curves are nonlinear and depend on supply pressure, so use the manufacturer's curve for final selection. A flow margin $k_{Q}$ (for example 1.3 to 2) is usually applied to the leakage at the required vacuum level:

$$Q_{p}(\Delta p_{req})\ge k_{Q}\,Q_{leak}(\Delta p_{req})$$

#### Evacuation Time

For a total evacuated volume $V$ (chambers, grooves, and the void volume of open-cell foam) and an effective generator flow $Q_{eff}$ over the pump-down, an isothermal estimate that ignores leakage is:

$$t_{ev}\approx\frac{V}{Q_{eff}}\ln\frac{p_{atm}}{p_{atm}-\Delta p}$$

Leakage lengthens this time, so the estimate is a lower bound. Open-cell foam adds void volume that must be evacuated.

#### Pad Compression, Shear, and Compression Set

For a full-face foam pad between a rigid plate and the part, the compressive stress on the foam is approximately the vacuum level, $\sigma_{c}\approx\Delta p$. With an effective compression modulus $E_{c}$ (nonlinear for real foams) the strain and compressed thickness are:

$$\varepsilon=\frac{\sigma_{c}}{E_{c}},\qquad t=t_{0}\,(1-\varepsilon)$$

For a gasket frame of contact area $A_{c}$ carrying the whole vacuum load, the stress is higher:

$$\sigma_{c}=\frac{F_{v}}{A_{c}}$$

Excessive strain risks bottoming out the foam, accelerating **compression set** (permanent deformation that reduces the seal) and wear. Standard test methods for foam characterization include ASTM D1056 (sponge and expanded cellular rubber), ASTM D3574 (flexible cellular urethane foam), ISO 3386-1 (compression stress-strain of flexible cellular polymers), and ISO 1856 (compression set of flexible cellular materials).

The lateral displacement of the part under a shear load $F_{lat}$ on a pad of shear modulus $G$, area $A$, and thickness $t$ is approximately:

$$\delta=\frac{F_{lat}\,t}{G\,A}$$

[Inference] For a full-face pad this displacement is usually small compared with the tilt and peel effects caused by offset loads, but it matters for placement accuracy in precise stacking. Thick pads conform better but increase lateral and tilting compliance.

### Pick-and-Place Cycle

```mermaid
flowchart TD
    A["Approach pick pose"] --> B["Contact: light press compresses the pad"]
    B --> C["Open zone valves over the part footprint"]
    C --> D["Start vacuum generator"]
    D --> E{"Vacuum threshold reached in time?"}
    E -- No --> F["Fault: part missing, leak, or generator problem"]
    E -- Yes --> G["Short dwell to stabilize the seal"]
    G --> H["Lift and transport at limited acceleration"]
    H --> I{"Vacuum stays above hold limit?"}
    I -- No --> F
    I -- Yes --> J["Place on target"]
    J --> K["Stop vacuum and apply short blow-off pulse"]
    K --> L["Lift away and repeat"]
```

#### Key Cycle Considerations

1. **Contact**: Bring the pad onto the part with light, even pressure so the foam conforms. A compliance element in the mounting absorbs tilt and height variation.
2. **Zone selection**: Open only the zones covered by the part, because uncovered open-cell foam is the largest leak path.
3. **Evacuation**: Wait for the vacuum signal with a timeout. A failure to reach the threshold indicates a missing part, a leak, or a clogged filter.
4. **Dwell**: A short pause allows pressure to equalize across zones before the lift.
5. **Transport**: Choose acceleration from the verified holding force and friction, not from nominal vacuum alone.
6. **Release**: A short blow-off pulse breaks the vacuum, clears the pad, and helps release lightweight parts. Too strong a pulse can displace the part.

### Control and Integration

#### Grip Control Logic (IEC 61131-3 Structured Text)

```iecst
FUNCTION_BLOCK FB_FoamGripper
VAR_INPUT
    xGrip        : BOOL;               // TRUE = request grip
    xReset       : BOOL;               // fault reset
    rVacuum_kPa  : REAL;               // vacuum level (positive = below ambient)
    rGripOn_kPa  : REAL := 20.0;       // part-present threshold
    rHoldMin_kPa : REAL := 12.0;       // drop-out limit while holding
    tEvacTimeout : TIME := T#1500MS;
    tBlowoff     : TIME := T#150MS;
END_VAR
VAR_OUTPUT
    xVacuumOn    : BOOL;
    xBlowoff     : BOOL;
    xPartHeld    : BOOL;
    xFault       : BOOL;
END_VAR
VAR
    iState  : INT := 0;    // 0 idle, 1 evacuating, 2 holding, 3 releasing, 9 fault
    tonEvac : TON;
    tonBlow : TON;
END_VAR

tonEvac(IN := (iState = 1), PT := tEvacTimeout);
tonBlow(IN := (iState = 3), PT := tBlowoff);

CASE iState OF
    0:  // idle
        xVacuumOn := FALSE;
        xBlowoff := FALSE;
        xPartHeld := FALSE;
        IF xGrip THEN
            iState := 1;
        END_IF

    1:  // evacuating
        xVacuumOn := TRUE;
        xBlowoff := FALSE;
        IF rVacuum_kPa >= rGripOn_kPa THEN
            iState := 2;
        ELSIF tonEvac.Q THEN
            iState := 9;       // part missing or excessive leak
        END_IF

    2:  // holding
        xVacuumOn := TRUE;
        xPartHeld := TRUE;
        IF NOT xGrip THEN
            iState := 3;
        ELSIF rVacuum_kPa < rHoldMin_kPa THEN
            iState := 9;       // vacuum loss while holding
        END_IF

    3:  // releasing with blow-off
        xVacuumOn := FALSE;
        xPartHeld := FALSE;
        xBlowoff := TRUE;
        IF tonBlow.Q THEN
            iState := 0;
        END_IF

    9:  // fault: everything off, wait for reset
        xVacuumOn := FALSE;
        xBlowoff := FALSE;
        xPartHeld := FALSE;
        IF xReset AND NOT xGrip THEN
            iState := 0;
        END_IF
END_CASE

xFault := (iState = 9);
```

The robot program should stop or slow when `xFault` is set during transport, and it should only move after `xPartHeld` is TRUE.

#### Grip Verification and Monitoring

- **Vacuum level**: compare against the part-present and hold thresholds, with different thresholds per zone configuration.
- **Evacuation time**: track the time to reach the threshold. A rising trend indicates pad wear, filter clogging, or leaks.
- **Weight or force check**: a payload estimate or force/torque sensor confirms the load and catches double picks of thin cartons.
- **Pressure decay test** (switch off the generator briefly with a check valve closed): characterizes seal quality [Inference: useful mainly for lightly leaking closed-cell configurations].
- **Vision**: confirms footprint and position for zone selection.

#### Energy Saving

Air-saving circuits switch off the ejector once a vacuum threshold is reached and re-enable it when vacuum drops. [Inference] They are effective only when leakage is small. With the high leakage typical of open-cell foam grippers, the vacuum decays quickly and the saving is limited, so a blower or pump or a continuously running but efficient multi-stage ejector is often more appropriate.

### Zone Control and Masking

When part sizes vary, uncovered pad area is the main source of leakage and wasted flow. Zoning options include:

| Method | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| Passive self-closing valves | Spring-loaded or flow-closed valves open when the part presses on the pad | No control wiring; simple | Needs adequate contact force; valve wear; possible partial leakage |
| Actuated zone valves | Solenoid valves chosen by the controller from the product recipe | Flexible, reconfigurable by recipe | More wiring, valves, and control logic |
| Manual masks or plugs | Blanking plates or plugs cover unused pad areas | Low cost | Changeover time; risk of operator error |
| Sequential zoning | Zones open progressively during approach | Reduces peak flow demand | Adds cycle time |

```mermaid
flowchart TD
    S["Define product footprint"] --> Q1{"Single fixed part size?"}
    Q1 -- Yes --> A["Single zone with masked pad area"]
    Q1 -- No --> Q2{"Recipe-driven product changeover?"}
    Q2 -- Yes --> B["Actuated zone valves selected by recipe"]
    Q2 -- No --> Q3{"Mixed parts without prior knowledge?"}
    Q3 -- Yes --> C["Passive self-closing valves plus high-flow generator"]
    Q3 -- No --> D["Segmented zones with manual masks"]
```

**Example**

The following Python calculation sizes a 0.40 m by 0.30 m foam gripper plate with four equal zones for a 5 kg carton. It estimates the force requirement, the minimum active area, the leakage flow and ejector capacity, the evacuation time, the foam compression, and the effect of zoning when the part covers fewer zones. All inputs (friction coefficient, equivalent leak gap, porosity leak, exposed-foam leak fraction, foam modulus, and chamber volume) are illustrative assumptions and must be replaced with measured data.

```python
import math

G = 9.81
P_ATM = 101325.0   # Pa
RHO_AIR = 1.2      # kg/m^3
CD = 0.6           # orifice discharge coefficient (assumed)

def required_vacuum_force(mass, a_v, safety):
    return safety * mass * (G + a_v)

def friction_limited_force(mass, a_h, safety, mu):
    return safety * mass * a_h / mu

def min_active_area(f_req, dp, eta_area):
    return f_req / (dp * eta_area)

def orifice_flow(a_leak, dp):
    """Free-air volume flow (m^3/s) through an equivalent leak area."""
    return CD * a_leak * math.sqrt(2.0 * dp / RHO_AIR)

def evacuation_time(volume, q_eff, dp):
    return volume / q_eff * math.log(P_ATM / (P_ATM - dp))

# ---- Inputs (assumed) ----
mass, a_v, a_h, safety, mu = 5.0, 5.0, 5.0, 2.0, 0.6
dp = 30e3                      # Pa vacuum level
eta_area = 0.8                 # fraction of area where vacuum acts
plate_l, plate_w, n_zones = 0.40, 0.30, 4
zone_area = plate_l * plate_w / n_zones
leak_gap = 30e-6               # m, equivalent leak gap along the seal perimeter
poro_leak_full = 1.0e-5        # m^2, part porosity leak at full coverage
exposed_frac = 0.005           # leak area as fraction of exposed (uncovered) pad face
volume = 3.0e-3                # m^3, chambers plus foam voids
foam_e, foam_t0 = 200e3, 0.010 # Pa effective modulus, m thickness

# ---- Force requirement ----
f_vert = required_vacuum_force(mass, a_v, safety)
f_fric = friction_limited_force(mass, a_h, safety, mu)
f_req = max(f_vert, f_fric)
a_min = min_active_area(f_req, dp, eta_area)
print(f"Vertical requirement: {f_vert:.1f} N")
print(f"Friction requirement: {f_fric:.1f} N")
print(f"Governing requirement: {f_req:.1f} N")
print(f"Minimum active area: {a_min*1e4:.1f} cm^2 (zone area: {zone_area*1e4:.0f} cm^2)")
print(f"Zones needed for force alone: {math.ceil(a_min / zone_area)}")

# ---- Leakage, ejector capacity, evacuation (full coverage) ----
a_leak_full = 1.40 * leak_gap + poro_leak_full
q_leak = orifice_flow(a_leak_full, dp)
q_req = 1.5 * q_leak
q_eff = 0.5 * q_req
t_ev = evacuation_time(volume, q_eff, dp)
print(f"Leakage flow, full coverage: {q_leak*1e3:.2f} L/s = {q_leak*6e4:.0f} L/min")
print(f"Ejector free-air capacity (x1.5): {q_req*6e4:.0f} L/min")
print(f"Evacuation time to 30 kPa vacuum (V = 3.0 L): {t_ev:.2f} s")

# ---- Foam compression ----
eps = dp / foam_e
print(f"Foam strain at 30 kPa (E = 200 kPa): {eps*100:.1f} %, "
      f"thickness {foam_t0*1e3:.1f} -> {foam_t0*(1-eps)*1e3:.1f} mm")

# ---- Zoning comparison ----
perimeter = {4: 1.40, 2: 1.10, 1: 0.70}   # m, seal perimeter of covered footprint
print("Zones  Capacity(N)  Margin  Q_zoned(L/min)  Q_unzoned(L/min)  Ratio")
for n in (4, 2, 1):
    covered = n * zone_area
    cap = eta_area * dp * covered
    a_zoned = perimeter[n] * leak_gap + poro_leak_full * n / n_zones
    a_unzoned = a_zoned + (n_zones - n) * zone_area * exposed_frac
    qz = orifice_flow(a_zoned, dp) * 6e4
    qu = orifice_flow(a_unzoned, dp) * 6e4
    print(f"{n:5d}  {cap:11.0f}  {cap/f_req:6.1f}  {qz:14.0f}  {qu:16.0f}  {qu/qz:5.1f}")
```

**Output**

```text
Vertical requirement: 148.1 N
Friction requirement: 83.3 N
Governing requirement: 148.1 N
Minimum active area: 61.7 cm^2 (zone area: 300 cm^2)
Zones needed for force alone: 1
Leakage flow, full coverage: 6.98 L/s = 419 L/min
Ejector free-air capacity (x1.5): 628 L/min
Evacuation time to 30 kPa vacuum (V = 3.0 L): 0.20 s
Foam strain at 30 kPa (E = 200 kPa): 15.0 %, thickness 10.0 -> 8.5 mm
Zones  Capacity(N)  Margin  Q_zoned(L/min)  Q_unzoned(L/min)  Ratio
    4         2880    19.4             419               419    1.0
    2         1440     9.7             306              2721    8.9
    1          720     4.9             189              3812   20.1
```

**Interpretation**

- The weight-driven requirement (148 N) needs only about 62 cm² of active pad, a fraction of a single zone. Force capacity is not the limiting factor. The limit is flow: the leakage of roughly 420 L/min at full coverage sets the generator size.
- Switching the whole plate on for a part that covers only one zone raises the flow demand roughly twentyfold (189 to 3812 L/min in this model). That demand is beyond what a normal gripper generator can supply, so in practice the vacuum collapses and the part is not held. This is why zone valves or masks matter so much for variable-footprint picking.
- The force margins remain above 1 even with one zone, but a single small zone near an edge can still tilt the part. The active zones should surround the part's center of mass.
- The 0.20 s evacuation time is a lower-bound estimate that excludes leakage during pump-down and the nonlinear generator characteristic. Measure it on the real system.
- A 15 % compression strain is acceptable in this assumed case. If a gasket frame carried the whole load over a small contact area, the stress and strain would be much higher and would need to be checked against the foam's compression and set limits.

### Material and Part Suitability

| Part / Surface | Suitability | Notes |
| --- | --- | --- |
| Corrugated cartons and boxes | High | Main application; watch dust and porous print surfaces; use high-flow generator |
| Plywood, boards, panels | High | Rough or open-grained surfaces suit conformable pads; check for abrasion |
| Sheet metal, plates (dry) | High | Closed-cell gasket pad works well; check for burr damage on the foam |
| Oily sheet metal | Medium | Use NBR or oil-resistant foam; oil can reduce friction and contaminate open-cell pads |
| Perforated or mesh sheet | Low–Medium | Leaks through holes; masks or closed-cell blanking required |
| Bags and loose flexible packaging | Medium | Pad supports a large area; wrinkles and loose film leak; test on actual product |
| Glass, polished panels | Medium | Closed-cell, low-marking, clean foam; smooth hard pads or cups are often simpler |
| Textiles, fabrics, nonwovens | Low | Very high porosity; generally not suitable (consider needle or other principles) |
| Highly curved or small parts | Low | Foam pad conforms only to modest curvature; individual cups are better |
| Fragile coated or varnished surfaces | Medium | Check pad marking and chemical compatibility |

### Comparison with Other Vacuum Gripper Interfaces

| Interface | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Foam or sponge pad | Large conformable pad, flow-based vacuum | Tolerates leakage, roughness, and porosity; large area; high friction | High flow demand; wear and contamination; slower release; compression set |
| Flat suction cup | Sealed lip on a smooth surface | Fast, simple, low flow | Needs smooth, non-porous, flat surface |
| Bellows suction cup | Sealed lip with a flexible bellows | Tolerates height variation and mild curvature | Low lateral stiffness; limited on rough or porous surfaces |
| Needle gripper | Mechanical penetration of fibers | Works on very porous textiles | Leaves marks; not suitable for films or dense laminates |
| Bernoulli (non-contact) | Airflow-generated low pressure | Non-contact, gentle | Limited holding force; sensitive to porosity |
| Mechanical clamp | Force closure | Positive grip | Needs defined geometry and access |

### Failure Modes and Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Vacuum never reaches the threshold | Part missing; uncovered zones open; clogged filter; undersized generator | Close uncovered zones; clean or replace filter; check generator supply pressure; increase generator flow |
| Part drops during transport | Insufficient vacuum level or active area; leak growth; excessive acceleration | Raise generator capacity; increase active area; reduce acceleration; verify friction |
| Part tilts or peels at one edge | Off-center pick; zones not around the center of mass; soft pad too thick | Re-center the pick; rearrange zones; use a thinner or firmer pad |
| Part sticks after release | No blow-off; foam holding by residual vacuum or surface tack | Add or lengthen blow-off pulse; check dust and tack on pad |
| Part displaced during blow-off | Pulse too strong or too long | Reduce pressure or duration; use a metered pulse |
| Long cycle time | Large chamber and foam void volume; weak generator; high leakage | Reduce volume; increase generator flow; improve zoning |
| Pad marks the part | Pad material transfers residue; excessive pressure | Change foam material (for example silicone or light-colored); reduce contact force |
| Pad contaminated with dust or oil | Open-cell pad absorbs contaminants | Clean or replace; use a skin-on or closed-cell pad; add a filter and wiping station |
| Declining grip over weeks | Compression set, wear, delamination of the adhesive | Replace pads on schedule; check bonding; limit compression strain |
| Poor grip on porous cartons | High surface leakage | Increase generator flow; use a larger active area; verify the vacuum level reached |

### Safety Considerations

- **Drop hazard on vacuum loss**: A power or compressed-air failure causes vacuum decay and part release. Assess the drop zone, consider vacuum reservoirs or check valves for controlled decay, and use a safe stop strategy when the vacuum monitor trips. Do not use foam grippers to lift or carry people, or to hold loads where a drop could cause serious injury without additional protection.
- **Control reliability**: Where vacuum loss is safety-relevant, design the monitoring function to the required performance level under ISO 13849-1.
- **Risk assessment**: Perform one per ISO 12100 and ISO 10218-2 for robot cells, and follow ISO 4414 for pneumatic systems.
- **Noise**: Ejector exhaust and high-flow blow-off can be loud. Use mufflers and check workplace noise limits.
- **Suction hazards**: A large active pad can pull on skin, clothing, or loose materials. Guard or limit access when vacuum is on.
- **Dust and particulates**: Carton and wood dust can be drawn into the system and released at exhaust. Use filters and extraction.
- **Chemical and material safety**: Check the foam's resistance to cleaning agents and process chemicals, and use food- or cleanroom-grade materials where required.

### Maintenance and Wear

- Inspect pads regularly for compression set, tears, hardening, delamination, and surface contamination.
- Replace pads as a set and on a schedule based on trend data, such as rising evacuation time or dropping steady-state vacuum.
- Clean or replace filters frequently when handling dusty cartons.
- Check zone valves for sticking or leakage, especially passive valves exposed to dust.
- Verify that adhesive-backed pads remain bonded, since edge lifting creates leakage and tears the foam.
- Test vacuum sensors and fittings for leaks and drift.
- Keep a spare pad set and record pad lot and material for traceability.

### Validation Testing

A basic test setup consists of the gripper on a force-measuring pull-test frame, an adjustable-flow vacuum supply with vacuum and flow measurement, and sample parts that represent the worst-case surfaces.

**Suggested procedure**

1. Condition the samples and record temperature and humidity.
2. Measure steady-state vacuum level, leakage flow, and evacuation time with each footprint and zone configuration.
3. Apply a normal pull-off load at a controlled rate and record the peak force and failure mode (seal loss, part tearing, pad detachment).
4. Apply a lateral shear load with the part hanging below the gripper to measure the friction-limited capacity.
5. Apply offset loads to check tilt and peel behavior.
6. Run cycle tests with acceleration profiles representing the real robot motion, including blow-off.
7. Repeat across factor combinations and compute the mean $\bar{F}$ and standard deviation $\sigma_{F}$ for a design allowable:

$$F_{allow}=\bar{F}-k\,\sigma_{F}$$

where $k$ is a coverage factor chosen according to risk tolerance.

8. Age the pads (cycle count, soiling) and repeat the measurements to define the replacement interval.

**Design of experiments factors**

| Factor | Levels (example) |
| --- | --- |
| Foam material | Closed-cell EPDM, open-cell PU, silicone |
| Pad thickness | 5, 10, 20 mm |
| Vacuum level setpoint | 15, 25, 35 kPa |
| Footprint coverage | 100 %, 50 %, 25 % |
| Part surface | Plain carton, printed carton, wood, oily steel |
| Load direction | Normal, shear, offset |
| Pad condition | New, worn, dusty |

### Advanced Configurations

- **Adaptive self-sealing zone arrays** of many small valved cells that open only under contact, supporting arbitrary footprints.
- **Blower-based foam grippers** with side-channel or regenerative blowers for very high flow at low vacuum on porous goods.
- **Sensorized pads** with per-zone vacuum sensing for leak localization and per-zone grip confirmation.
- **Hybrid foam and mechanical designs** combining foam pads with forks, side clamps, or support lips for heavy or deformable loads.
- **Layer and multi-pick grippers** with large foam areas and sectioned vacuum for lifting whole layers or multiple cartons at once.
- **Skinned or laminated pads** combining a soft open-cell body with a protective skin to improve cleaning, controlled flow, and wear.
- **Conformable contoured pads** molded to a fixed three-dimensional part shape for dedicated applications.

**Conclusion**

Foam and sponge pad grippers extend vacuum handling to rough, porous, uneven, and variably sized parts by replacing the airtight seal of a suction cup with a conformable, leakage-tolerant pad and a high-flow vacuum supply. Holding force follows the pressure difference over the active area, while the achievable vacuum level depends on how generator flow balances leakage. A reliable design therefore combines correct foam selection (cell structure, material, thickness), zoning or masking to remove uncovered-area leakage, a generator sized for flow rather than ultimate vacuum, grip verification and vacuum monitoring, a deliberate release and blow-off strategy, and a maintenance plan that tracks pad wear and contamination. Pad behavior must be qualified on the actual parts and conditions.

**Related Topics**

- Suction cup selection, sizing, and lip geometry
- Ejector and vacuum generator selection (flow versus vacuum curves)
- Side-channel blowers and central vacuum systems for high-flow grippers
- Zone valve technologies and self-closing valve arrays
- Vacuum sensing, leak detection, and grip verification
- Compression set, hysteresis, and aging of cellular elastomers
- Palletizing and depalletizing end-effector design
- Layer grippers and multi-pick vacuum tooling
- Porous-material handling: needle, Bernoulli, and cryogenic alternatives
- Safety design for vacuum loss and drop hazards (ISO 12100, ISO 10218-2, ISO 13849-1)