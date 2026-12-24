## Capstone Design of a Complete End-Effector System


### Purpose and Scope

This capstone integrates the full end-effector (EOAT) design lifecycle into a single worked engineering project: requirements capture, concept selection, detailed mechanical and pneumatic design, sensing and controls, robot and cell integration, safety, validation, and documentation. The reference project is a **hygienic, vision-guided, multi-format pick-and-place end-effector for a food packaging cell**. The method generalizes to other industries.

The project is a composite design exercise. All numeric values (masses, accelerations, pressures, costs, cycle times) are illustrative design inputs. They must be validated against supplier datasheets, product trials, applicable standards, and a site-specific risk assessment before any real use.

**Key Points**

- A capstone EOAT design is a systems-engineering problem. Gripping physics is only one of roughly ten workstreams.
- Requirements drive concept selection, and concept selection drives calculations. Reversing this order is a common cause of rework.
- Every design decision should trace back to a requirement and forward to a verification test.
- Deliverables include not only the hardware but also the controls logic, recipes, safety documentation, maintenance plan, and validation evidence.

---

### Capstone Project Brief

#### Scenario

A food manufacturer packs three SKUs of chilled, flow-wrapped meal-kit trays and loose protein portions into shipping cartons. The cell has one six-axis robot fed by a tracked conveyor. A single end-effector must handle all SKUs without manual retooling during a shift, and must survive daily washdown.

#### Product Envelope (Illustrative)

| Parameter | SKU A: Sealed tray | SKU B: Flow-wrapped pack | SKU C: Raw protein portion in film |
| --- | --- | --- | --- |
| Mass | 0.45 kg | 0.30 kg | 0.60 kg |
| Footprint (L × W) | 220 × 150 mm | 200 × 120 mm | 180 × 130 mm |
| Surface | Smooth, rigid lid | Wrinkled film, fin seal | Wet, flexible film |
| Product temperature | 2–4 °C | 2–4 °C | 0–2 °C |
| Center-of-mass shift in transit | Negligible | Moderate | High (liquid/purge) |

#### Cell Targets (Illustrative)

- Throughput: 40 packs/min total.
- Placement: into cartons, 3 mm tolerance on each axis.
- Availability target: 95% or better excluding scheduled sanitation.
- Changeover: recipe-only (no tool swap) between the three SKUs.
- Environment: wet washdown zone, chilled room (about 4–10 °C), alkaline foam and chlorinated sanitizer cleaning.

---

### Systems Engineering Workflow

```mermaid
flowchart TD
    A["1. Requirements and Constraints"] --> B["2. Concept Generation"]
    B --> C["3. Concept Selection (Weighted Matrix)"]
    C --> D["4. Preliminary Sizing Calculations"]
    D --> E["5. Detailed Mechanical and Pneumatic Design"]
    E --> F["6. Sensing, Controls and Recipe Design"]
    F --> G["7. Robot and Cell Integration"]
    G --> H["8. Safety and Hygiene Compliance Review"]
    H --> I["9. Prototype, FAT and Validation"]
    I --> J["10. Documentation, Maintenance Plan, Handover"]
    I -. design deficiency .-> D
    H -. non-compliance .-> E
    I -. recipe or logic issue .-> F
```

The dashed arrows show that iteration is expected. Verification failures route back to the specific stage that owns the root cause.

---

### Stage 1: Requirements Capture

#### Requirement Categories

1. **Functional:** pick, hold, transport, and place all SKUs at the target rate.
2. **Performance:** pick success rate, placement accuracy, cycle time, damage rate.
3. **Environmental:** temperature range, washdown, chemicals, humidity.
4. **Regulatory and hygienic:** food-contact materials, hygienic design, detectability.
5. **Interface:** robot flange, payload, utilities (air, vacuum, electrical), fieldbus.
6. **Safety:** risk assessment outcomes, loss-of-grip protection, stored energy.
7. **Maintenance:** cleaning time, consumable life, spare strategy.
8. **Commercial:** target cost, delivery schedule, standardization.

#### Requirements Traceability Table (Excerpt)

| ID | Requirement | Type | Verification method |
| --- | --- | --- | --- |
| R-01 | Handle SKUs A, B, C without manual tool change | Functional | Demonstration |
| R-02 | Pick success rate ≥ 99.5% on all SKUs | Performance | FAT statistical run |
| R-03 | Tool mass ≤ 4.0 kg (including adapter) | Interface | Weighing |
| R-04 | All product-contact materials with declarations of conformity | Regulatory | Document review |
| R-05 | Fragments of wearing parts detectable by line metal detector/X-ray | Regulatory | Detectability test |
| R-06 | IP69K-rated electrical and pneumatic components | Environmental | Datasheet and test report |
| R-07 | Grip loss detected within 100 ms, motion stopped safely | Safety | Fault-injection test |
| R-08 | Cup replacement without tools in under 2 minutes | Maintenance | Timed trial |
| R-09 | Recipe changeover under 30 s | Functional | Timed trial |

**Key Points**

- Write requirements so each can be verified by a test, an inspection, an analysis, or a demonstration.
- Mark requirements that are inferred rather than stated by the customer, and confirm them early.

---

### Stage 2: Concept Generation

Candidate architectures for a multi-SKU hygienic EOAT:

| Concept | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| C1: Fixed multi-cup vacuum plate | One plate with a fixed grid of bellows cups | Simple, light, few parts | Poor fit to small packs, vacuum loss on uncovered cups |
| C2: Zoned vacuum plate | Grid of cups in individually valved zones, activated per recipe | Handles all footprints, one tool, recipe-driven | More valves, more tubing, higher cost |
| C3: Servo-adjustable fingers | Clamp fingers on servo-driven width adjustment | Positive grip on rigid packs | Poor on soft or wet film, more mechanism to clean |
| C4: Hybrid zoned vacuum with retractable support tines | C2 plus a pair of pneumatic support tines | Very robust on flexible, shifting loads | Heavier, tines add cleaning features |
| C5: Soft pneumatic fingers | Silicone fingers actuated by air | Gentle on products | Limited payload, finger wear, poor on wet film |

---

### Stage 3: Concept Selection

#### Weighted Decision Matrix

Weights reflect project priorities and should be agreed with stakeholders. Scores run from 1 (poor) to 5 (excellent).

| Criterion | Weight | C1 | C2 | C3 | C4 | C5 |
| --- | --- | --- | --- | --- | --- | --- |
| Multi-SKU coverage | 0.25 | 2 | 5 | 3 | 5 | 3 |
| Grip robustness on wet/flexible film | 0.20 | 3 | 4 | 1 | 5 | 2 |
| Hygienic design / cleanability | 0.20 | 4 | 4 | 2 | 3 | 3 |
| Tool mass / cycle time | 0.15 | 5 | 4 | 3 | 3 | 4 |
| Cost and complexity | 0.10 | 5 | 3 | 2 | 2 | 3 |
| Maintenance simplicity | 0.10 | 4 | 4 | 2 | 3 | 3 |

The weighted score for each concept is $S_j = \sum_i w_i s_{ij}$.

$$S_{C2} = 0.25(5) + 0.20(4) + 0.20(4) + 0.15(4) + 0.10(3) + 0.10(4) = 4.15$$



$$S_{C4} = 0.25(5) + 0.20(5) + 0.20(3) + 0.15(3) + 0.10(2) + 0.10(3) = 3.80$$



$$S_{C1} = 0.25(2) + 0.20(3) + 0.20(4) + 0.15(5) + 0.10(5) + 0.10(4) = 3.55$$



$$S_{C3} = 0.25(3) + 0.20(1) + 0.20(2) + 0.15(3) + 0.10(2) + 0.10(2) = 2.20$$



$$S_{C5} = 0.25(3) + 0.20(2) + 0.20(3) + 0.15(4) + 0.10(3) + 0.10(3) = 3.05$$

**Selected concept: C2 (zoned vacuum plate)**, with C4's support tines kept as a documented option if SKU C trials show excessive load shift. Selection is sensitive to the weights, so run a sensitivity check by varying each weight by ±0.05 to confirm that the ranking is stable.

```python
import itertools

criteria = ["coverage", "robust", "hygiene", "mass", "cost", "maint"]
weights = [0.25, 0.20, 0.20, 0.15, 0.10, 0.10]
scores = {
    "C1": [2, 3, 4, 5, 5, 4],
    "C2": [5, 4, 4, 4, 3, 4],
    "C3": [3, 1, 2, 3, 2, 2],
    "C4": [5, 5, 3, 3, 2, 3],
    "C5": [3, 2, 3, 4, 3, 3],
}

def weighted(w, s):
    return sum(wi * si for wi, si in zip(w, s))

base = {k: weighted(weights, v) for k, v in scores.items()}
print("Base scores:", {k: round(v, 2) for k, v in base.items()})

# Sensitivity: shift each weight by +/-0.05 and renormalize
winners = {}
for i, delta in itertools.product(range(len(weights)), (-0.05, 0.05)):
    w = weights.copy()
    w[i] = max(0.0, w[i] + delta)
    total = sum(w)
    w = [x / total for x in w]
    best = max(scores, key=lambda k: weighted(w, scores[k]))
    winners[(criteria[i], delta)] = best

print("Winner in each perturbation:", set(winners.values()))
```

**Output**

```text
Base scores: {'C1': 3.55, 'C2': 4.15, 'C3': 2.2, 'C4': 3.8, 'C5': 3.05}
Winner in each perturbation: {'C2'}
```

---

### Stage 4: Preliminary Sizing

#### Load Case Definition

Worst-case SKU is C (0.60 kg, wet, shifting). Assumptions: peak robot acceleration at the tool $a = 12\ m/s^2$, safety factor $S = 2.5$ because of load shift and wet film, vacuum level 50 kPa (below atmosphere), leakage derating $\eta_{leak} = 0.6$.

**Required holding force (top-lift):**

$$F_{req} = m\,(g + a)\,S = 0.60 \times (9.81 + 12) \times 2.5 \approx 32.7\ N$$

**Per-cup capacity** for a 30 mm bellows cup:

$$F_{cup} = \Delta P \cdot \frac{\pi d^2}{4}\cdot \eta_{leak} = 50000 \times \frac{\pi (0.03)^2}{4} \times 0.6 \approx 21.2\ N$$

**Cups required at minimum:**

$$n = \left\lceil \frac{F_{req}}{F_{cup}} \right\rceil = \lceil 1.54 \rceil = 2$$

Two cups satisfy the force requirement, but a tilt check is also required. Place at least two cups symmetrically about the estimated center of mass, and use four cups in a 2 × 2 pattern for SKU C to resist the moment caused by liquid shift.

**Side-load check** (lateral acceleration $a_x = 6\ m/s^2$ during transit) with a friction coefficient of $\mu = 0.5$ at the cup lip:

$$F_{lat} = m\,a_x\,S = 0.60 \times 6 \times 2.5 = 9.0\ N$$



$$F_{friction} = \mu \cdot F_{vac,total} = 0.5 \times (4 \times 21.2) \approx 42.4\ N$$

The friction capacity comfortably exceeds the lateral demand (about 4.7 times). Real lip friction on wet film varies widely [Inference], so confirm with a pull test on actual packs.

#### Vacuum Flow and Response Time

Vacuum volume per zone: four cups plus tubing, estimated at $V = 0.04\ L$ ($4 \times 10^{-5}\ m^3$) for the 2 × 2 zone. Using an ejector with an effective suction rate of $Q = 15\ L/min$ (illustrative):

$$t \approx \frac{V}{Q}\ln\!\left(\frac{p_{atm}-p_{ult}}{p_{target}-p_{ult}}\right)$$

With $p_{atm} = 101.3\ kPa$, $p_{ult} = 10\ kPa$ (ultimate absolute pressure), and $p_{target} = 51.3\ kPa$ (50 kPa vacuum):

$$t \approx \frac{0.04}{15}\ln\!\left(\frac{91.3}{41.3}\right)\ min = 0.00267 \times 0.793\ min \approx 2.1 \times 10^{-3}\ min \approx 0.13\ s$$

[Inference] The real evacuation time will be longer because ejector flow falls as vacuum deepens and leakage occurs during sealing. Measure it on the prototype and set the evacuation timeout (for example 150–250 ms) from measured data.

#### Cycle Time Check

Target 40 packs/min with a single pick per cycle needs $40$ cycles/min, a cycle time of 1.5 s. An illustrative budget:

| Phase | Time (s) |
| --- | --- |
| Approach and pick (including vacuum build) | 0.40 |
| Lift and transit | 0.40 |
| Place and release (including blow-off) | 0.35 |
| Return to the next pick | 0.25 |
| **Total** | **1.40** |

The budget leaves about 0.1 s (about 7%) margin. If the margin is too small once measured, add a second pick per cycle, or enlarge the pick window by tracking the conveyor.

#### Payload Check

Tool mass 4.0 kg (requirement R-03 limit) plus the heaviest product 0.60 kg gives 4.6 kg. A robot with 6 kg rated payload leaves some margin, but moment and inertia limits at the flange (the load chart) also apply. Verify with the manufacturer's load-chart tool at the actual center-of-gravity offset.

**Key Points**

- Size for the worst-case SKU, then confirm the other SKUs by inspection (they are lighter and flatter).
- Tilt and moment checks usually matter more than raw force for shifting liquids.
- Calculations are preliminary until validated by prototype measurement.

---

### Stage 5: Detailed Mechanical and Pneumatic Design

#### Architecture Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img">
<title>Zoned Vacuum End-Effector Architecture (svg_diagram)</title>
<rect width="760" height="420" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#212121">Zoned Vacuum End-Effector Architecture (svg_diagram)</text>
<rect x="300" y="48" width="160" height="30" fill="#78909c" stroke="#37474f" />
<text x="380" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Robot flange + tool changer</text>
<rect x="320" y="78" width="120" height="26" fill="#546e7a" stroke="#37474f" />
<text x="380" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#ffffff">Tool ID (RFID)</text>
<rect x="260" y="104" width="240" height="40" fill="#b0bec5" stroke="#37474f" />
<text x="380" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#212121">316L manifold body with valve island</text>
<rect x="60" y="110" width="150" height="34" fill="#e3f2fd" stroke="#1565c0" />
<text x="135" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#212121">Vacuum + blow-off supply</text>
<line x1="210" y1="127" x2="260" y2="127" stroke="#37474f" stroke-width="2" marker-end="url(#arr2)" />
<rect x="550" y="110" width="160" height="34" fill="#fff3e0" stroke="#e65100" />
<text x="630" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#212121">I/O-Link master / PLC</text>
<line x1="550" y1="127" x2="500" y2="127" stroke="#37474f" stroke-width="2" marker-end="url(#arr2)" />
<rect x="240" y="196" width="280" height="14" fill="#90a4ae" stroke="#37474f" />
<text x="380" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#212121">Lightweight 316L / PEEK cup plate</text>
<line x1="300" y1="144" x2="300" y2="196" stroke="#455a64" stroke-width="3" />
<line x1="380" y1="144" x2="380" y2="196" stroke="#455a64" stroke-width="3" />
<line x1="460" y1="144" x2="460" y2="196" stroke="#455a64" stroke-width="3" />
<ellipse cx="270" cy="226" rx="22" ry="12" fill="#26a69a" stroke="#00695c" />
<ellipse cx="330" cy="226" rx="22" ry="12" fill="#26a69a" stroke="#00695c" />
<ellipse cx="430" cy="226" rx="22" ry="12" fill="#26a69a" stroke="#00695c" />
<ellipse cx="490" cy="226" rx="22" ry="12" fill="#26a69a" stroke="#00695c" />
<text x="300" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#212121">Zone 1</text>
<text x="460" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#212121">Zone 2</text>
<rect x="250" y="284" width="260" height="22" fill="#ffe0b2" stroke="#8d6e63" />
<text x="380" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#212121">Product (sealed tray or flow-wrapped pack)</text>
<rect x="60" y="336" width="640" height="56" fill="#f5f5f5" stroke="#9e9e9e" />
<text x="380" y="358" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#212121">Per-zone vacuum sensors report grip state to the PLC. Zones are enabled by recipe,</text>
<text x="380" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#212121">so SKU footprint selects active cups and inactive zones stay vented.</text>
</svg>

#### Subsystem Specifications (Illustrative)

| Subsystem | Design choice | Rationale |
| --- | --- | --- |
| Mounting interface | ISO 9409-1 flange adapter, optional automatic tool changer | Standard robot interface |
| Structure | 316L stainless manifold body, PEEK or POM-C cup plate | Corrosion resistance, hygienic, light |
| Cups | 30 mm bellows, silicone, detectable (blue) grade | Conformity on irregular surfaces, foreign-body detection |
| Cup mounting | Quick-release bayonet, no tools | R-08 maintenance requirement |
| Zones | Two or more independently valved zones (4 cups per zone for the SKU C pattern) | Prevents vacuum collapse on uncovered cups |
| Valves | IP69K-rated vacuum and blow-off valves on a sealed island | Washdown survival |
| Filtration | Quick-change inline filter plus liquid separator | Protects vacuum generator from purge and fat |
| Vacuum generation | Multi-stage ejector with air-saver function, or a remote pump | Fast response, low air consumption |
| Sensors | Per-zone vacuum transducer, tool-ID sensor, optional product-contact sensor | Grip confirmation, wrong-tool prevention |
| Cabling | Sealed M12 connectors, smooth jackets, minimal exposed length | Hygiene, IP69K |

#### Hygienic Design Checklist

1. Slope surfaces for drainage and avoid horizontal ledges.
2. Use continuous welds and avoid exposed threads. Prefer domed or sealed fasteners.
3. Use generous internal radii (commonly 3 mm or more) and avoid blind holes.
4. Specify food-contact surface roughness (for example $Ra \le 0.8\ \mu m$ is commonly cited) and verify the requirement against the site's hygiene standard.
5. Use food-grade elastomers and polymers with declarations of conformity (such as EU 1935/2004 and 10/2011 or US 21 CFR 177, depending on region).
6. Keep manifold passages short and drainable to avoid trapped liquid.
7. Verify chemical compatibility of every non-metal part with the actual sanitizer and concentration.

#### Mass Budget (Illustrative)

| Component | Mass (kg) |
| --- | --- |
| Flange adapter and ID sensor | 0.55 |
| Manifold body with valve island | 1.20 |
| Cup plate and 8 cups | 0.65 |
| Fittings, tubing, brackets | 0.40 |
| Filter and sensors | 0.35 |
| Contingency (about 15%) | 0.50 |
| **Total** | **3.65** |

The total is under the 4.0 kg requirement (R-03) with a margin of about 0.35 kg. Replace estimates with CAD mass properties and weighed prototype values as the design matures.

---

### Stage 6: Sensing, Controls and Recipes

#### Control Architecture

```mermaid
flowchart LR
    V["Vision System"] -->|"pose + SKU class"| PLC["Line PLC"]
    PLC -->|"recipe + targets"| RC["Robot Controller"]
    RC -->|"zone enable + vacuum cmd"| IOL["I/O-Link Master"]
    IOL --> VI["Valve Island (zones 1 to N)"]
    VI --> CUPS["Cups"]
    SENS["Zone Vacuum Sensors"] --> IOL
    ID["Tool ID Sensor"] --> IOL
    IOL -->|"vacuum levels, tool ID"| RC
    RC -->|"counters, faults, trends"| PLC
    PLC -->|"OEE data"| MES["MES / OPC UA Server"]
```

#### Gripper State Machine

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Evacuating: grip request and zones enabled
    Evacuating --> Holding: all active zones above grip threshold
    Evacuating --> Fault: evacuation timeout
    Holding --> BlowOff: release request
    Holding --> Fault: vacuum drops below hold threshold
    BlowOff --> Idle: vacuum below release threshold and blow-off timer done
    Fault --> Idle: fault cleared and operator or auto-reset condition
```

#### Zone-Aware Gripper Logic (Structured Text)

**Example**

```iecst
FUNCTION_BLOCK FB_ZonedGripper
VAR_INPUT
    xGrip         : BOOL;
    xRelease      : BOOL;
    aZoneEnable   : ARRAY[1..4] OF BOOL;      // from recipe
    aVac_kPa      : ARRAY[1..4] OF REAL;      // vacuum depth per zone, positive
    rGripThresh   : REAL := 40.0;
    rHoldRatio    : REAL := 0.8;              // hold threshold = ratio * grip threshold
    rRelThresh    : REAL := 5.0;
    tEvacTimeout  : TIME := T#200MS;
    tBlowOff      : TIME := T#40MS;
END_VAR
VAR_OUTPUT
    aVacValve     : ARRAY[1..4] OF BOOL;
    aBlowValve    : ARRAY[1..4] OF BOOL;
    xPartHeld     : BOOL;
    xFault        : BOOL;
    iFaultZone    : INT;
END_VAR
VAR
    iState        : INT := 0;   // 0 idle, 1 evac, 2 hold, 3 blow, 4 fault
    tonEvac       : TON;
    tonBlow       : TON;
    i             : INT;
    xAllGripped   : BOOL;
    xAnyLost      : BOOL;
    xAllReleased  : BOOL;
END_VAR

tonEvac(IN := (iState = 1), PT := tEvacTimeout);
tonBlow(IN := (iState = 3), PT := tBlowOff);

// Evaluate only enabled zones
xAllGripped  := TRUE;
xAnyLost     := FALSE;
xAllReleased := TRUE;
FOR i := 1 TO 4 DO
    IF aZoneEnable[i] THEN
        IF aVac_kPa[i] < rGripThresh THEN xAllGripped := FALSE; END_IF
        IF aVac_kPa[i] < rGripThresh * rHoldRatio THEN
            xAnyLost := TRUE; iFaultZone := i;
        END_IF
        IF aVac_kPa[i] > rRelThresh THEN xAllReleased := FALSE; END_IF
    END_IF
END_FOR

CASE iState OF
    0: // IDLE: all valves closed
        FOR i := 1 TO 4 DO aVacValve[i] := FALSE; aBlowValve[i] := FALSE; END_FOR
        xPartHeld := FALSE;
        IF xGrip THEN iState := 1; END_IF

    1: // EVACUATE enabled zones only
        FOR i := 1 TO 4 DO aVacValve[i] := aZoneEnable[i]; aBlowValve[i] := FALSE; END_FOR
        IF xAllGripped THEN
            xPartHeld := TRUE; iState := 2;
        ELSIF tonEvac.Q THEN
            xFault := TRUE; iState := 4;
        END_IF

    2: // HOLD with continuous monitoring
        IF xAnyLost THEN
            FOR i := 1 TO 4 DO aVacValve[i] := FALSE; END_FOR
            xPartHeld := FALSE; xFault := TRUE; iState := 4;
        ELSIF xRelease THEN
            FOR i := 1 TO 4 DO
                aVacValve[i]  := FALSE;
                aBlowValve[i] := aZoneEnable[i];
            END_FOR
            iState := 3;
        END_IF

    3: // BLOW-OFF
        IF tonBlow.Q AND xAllReleased THEN
            FOR i := 1 TO 4 DO aBlowValve[i] := FALSE; END_FOR
            xPartHeld := FALSE; iState := 0;
        END_IF

    4: // FAULT: safe state, wait for reset
        FOR i := 1 TO 4 DO aVacValve[i] := FALSE; aBlowValve[i] := FALSE; END_FOR
        IF (NOT xGrip) AND (NOT xRelease) THEN
            xFault := FALSE; iState := 0;
        END_IF
END_CASE
```

Scan time, valve response, and sensor filtering differ between controllers. The robot program must also react to `xFault` by stopping or slowing motion. This block alone does not constitute a safety function.

#### Recipe Structure

**Example**

```yaml
recipes:
  SKU_A_sealed_tray:
    zones: [1, 2]
    grip_threshold_kpa: 45
    evac_timeout_ms: 150
    blowoff_ms: 30
    max_accel_m_s2: 14
    place_speed_scale: 0.8
    pick_offset_mm: {x: 0, y: 0, z: 0}
  SKU_B_flow_wrap:
    zones: [1]
    grip_threshold_kpa: 38
    evac_timeout_ms: 200
    blowoff_ms: 40
    max_accel_m_s2: 10
    place_speed_scale: 0.7
    support_tines: false
  SKU_C_raw_portion:
    zones: [1, 2]
    grip_threshold_kpa: 40
    evac_timeout_ms: 250
    blowoff_ms: 45
    max_accel_m_s2: 8
    place_speed_scale: 0.6
    support_tines: true        # only if C4 option is adopted
    vision_mode: "3D"
```

**Key Points**

- Evaluate only the enabled zones in the grip logic. Reading uncovered zones produces false faults.
- Keep recipe parameters (thresholds, timings, accelerations) separate from code so format changes do not require a program edit.
- Block production when the detected tool ID does not match the recipe, as an error-proofing measure.

---

### Stage 7: Robot and Cell Integration

#### Integration Tasks

1. **Tool center point (TCP) and payload data:** enter the measured mass, center of gravity, and inertia in the robot controller. Wrong payload data degrades path accuracy and can trigger overload faults.
2. **Conveyor tracking:** synchronize the robot frame with an encoder. Estimate total latency (camera exposure, processing, communication, robot lookahead) and compensate it. Placement error from timing uncertainty is approximately:

$$\epsilon_{track} \approx v_{conv}\,\Delta t$$

For $v_{conv} = 0.3\ m/s$ and a timing uncertainty $\Delta t = 10\ ms$, $\epsilon_{track} \approx 3\ mm$. This consumes the entire 3 mm placement tolerance, so reduce latency uncertainty, slow the conveyor, or use a place strategy that is less sensitive to timing.

3. **Utilities:** supply compressed air at the required pressure and quality (dry, filtered), with a regulator and pressure monitoring at the tool.
4. **Calibration:** calibrate camera-to-robot, tool-to-flange, and conveyor-to-robot frames, and document the procedure and acceptance thresholds.
5. **Collision zones and carton geometry:** model carton flaps and walls, and slow the approach near the carton rim.

#### Place Accuracy Budget

Independent error contributions are commonly combined by root-sum-square (RSS), assuming they are uncorrelated:

$$\epsilon_{total} = \sqrt{\epsilon_{vision}^2 + \epsilon_{calib}^2 + \epsilon_{track}^2 + \epsilon_{robot}^2 + \epsilon_{shift}^2}$$

| Source | Value (mm, 1σ-equivalent, illustrative) |
| --- | --- |
| Vision localization | 0.8 |
| Calibration residual | 0.7 |
| Tracking/timing | 1.0 |
| Robot repeatability | 0.1 |
| Pack shift in cups | 0.8 |

$$\epsilon_{total} = \sqrt{0.64 + 0.49 + 1.00 + 0.01 + 0.64} \approx 1.67\ mm$$

Compare against the 3 mm tolerance using the appropriate statistical margin (for example, $3\sigma \approx 5\ mm$ would exceed it). [Inference] If the tolerance must hold at three sigma, the budget fails and one or more contributors must be reduced, or the carton design must provide a lead-in guide.

```python
import math

errors = {"vision": 0.8, "calib": 0.7, "track": 1.0, "robot": 0.1, "shift": 0.8}
rss = math.sqrt(sum(v**2 for v in errors.values()))
tolerance = 3.0
print(f"RSS (1 sigma): {rss:.2f} mm")
print(f"3-sigma: {3*rss:.2f} mm vs tolerance {tolerance} mm -> "
      f"{'PASS' if 3*rss <= tolerance else 'FAIL'}")
```

**Output**

```text
RSS (1 sigma): 1.67 mm
3-sigma: 5.01 mm vs tolerance 3.0 mm -> FAIL
```

The failing result is a useful design finding. Options include a carton lead-in funnel, tighter vision calibration, reduced conveyor speed, or stopping the carton conveyor at placement so that tracking error vanishes.

---

### Stage 8: Safety and Compliance Review

#### Hazard Identification (Excerpt)

| Hazard | Cause | Mitigation |
| --- | --- | --- |
| Dropped product | Vacuum loss, power or air failure | Per-zone monitoring, vacuum reservoir or check valve, motion stop on grip loss |
| Pinch/crush at support tines | Tines closing during teach or maintenance | Limit force and stroke, guard or interlock, lockout before access |
| Stored pneumatic energy | Pressurized lines after shutdown | Dump valve, pressure indication, lockout/tagout procedure |
| Foreign-body contamination | Worn cup fragments | Detectable materials, wear inspection, replacement interval |
| Hot-wash or chemical injury to staff | Sanitation process | Procedures, PPE, cleaning-rated design |
| Cross-contamination | Crevices, shared tools across zones | Hygienic design, color coding, validated cleaning |

#### Applicable Frameworks (Verify Current Editions)

- **ISO 12100:** general principles for risk assessment and risk reduction.
- **ISO 10218-1/-2:** safety requirements for industrial robots and robot systems. [Unverified] Clause numbering and content changed in the most recent revision, so check the edition in force for the project.
- **ISO 13849-1:** safety-related parts of control systems (performance level). If grip-loss monitoring is used as a safety function, its required performance level must come from the risk assessment and it must be implemented in compliant safety hardware.
- **ISO 14159, EN 1672-2, EHEDG guidelines:** hygienic design of machinery.
- **IP69K (ISO 20653):** ingress protection for high-pressure, high-temperature washdown.
- **Food-contact materials regulations:** as listed in the hygienic design checklist.

**Key Points**

- Standard PLC logic is not a safety function. If a hazard assessment requires a safety function, use certified safety components and validate the performance level.
- Treat the risk assessment as a living document, and update it at every design change.

---

### Stage 9: Prototype, FAT and Validation

#### Test Plan

| Test | Objective | Acceptance criterion (illustrative) |
| --- | --- | --- |
| Pull-off force test | Verify holding force on each SKU, dry and wet | Measured force at least 2.5 times the weight-plus-acceleration demand |
| Vacuum response | Measure evacuation and release times | Evacuation within the timeout; release without displacing product |
| Throughput run | Run at target rate with all SKUs | Pick success ≥ 99.5% over at least 5,000 cycles (R-02) |
| Placement accuracy | Measure offsets in the carton | Within 3 mm, or the agreed statistical criterion |
| Fault injection | Simulate air loss, cup tear, clogged filter | Fault detected within 100 ms, safe state reached (R-07) |
| Washdown | Subject to cleaning procedure | No ingress, no residue, no corrosion; swab results meet site limits |
| Detectability | Seed worn-cup fragments | Detection at the line's configured sensitivity (R-05) |
| Endurance | Extended cycles, with cleaning cycles | Establish replacement intervals for cups, filters, seals |
| Changeover | Switch among SKUs | Under 30 s, no manual tool change (R-09) |

#### Statistical Confidence for Pick Success

To claim a pick success rate $p \ge 0.995$ with confidence, the number of consecutive successes needed with zero failures follows from:

$$n \ge \frac{\ln(1 - C)}{\ln(p)}$$

For confidence $C = 0.95$ and $p = 0.995$:

$$n \ge \frac{\ln(0.05)}{\ln(0.995)} \approx 598$$

Zero-failure demonstration needs about 600 cycles per condition. Allowing some failures requires a larger sample. Planning 5,000 cycles across SKUs and conditions provides additional statistical power and covers variation.

```python
import math

def zero_failure_samples(p_target: float, confidence: float) -> int:
    return math.ceil(math.log(1 - confidence) / math.log(p_target))

print(zero_failure_samples(0.995, 0.95))
print(zero_failure_samples(0.999, 0.95))
```

**Output**

```text
598
2995
```

---

### Stage 10: Economics, Maintenance and Handover

#### Illustrative Cost and Payback

| Item | Cost (USD, illustrative) |
| --- | --- |
| End-effector hardware (manifold, valves, cups, sensors) | 14,000 |
| Engineering, programming, commissioning | 16,000 |
| Spares and consumables kit | 3,000 |
| Validation and documentation | 7,000 |
| **Total** | **40,000** |

If the system replaces two manual packing positions across two shifts and net annual savings (labor, reduced giveaway, less waste, minus maintenance and consumables) are $55,000:

$$T_{payback} = \frac{C_{inv}}{S_{annual}} = \frac{40000}{55000} \approx 0.73\ years \approx 8.7\ months$$

The figure is a placeholder. Real payback depends on local labor costs, shift patterns, product mix, and downtime, so use site-specific data.

#### Maintenance Plan

| Interval | Task |
| --- | --- |
| Every shift | Visual check of cups and fingers, review grip fault log |
| Daily | Washdown and cleaning verification, inspect seals and cable glands |
| Weekly | Replace or clean vacuum filter, test blow-off, verify vacuum thresholds |
| Monthly | Measure evacuation time trend, inspect fasteners, verify tool-ID function |
| Per wear data | Replace cups before predicted failure interval |
| Annually | Re-run calibration and review risk assessment |

#### Predictive Indicators

Trend data to log: evacuation time, minimum hold vacuum, valve cycle counts, pick success rate, and air consumption. [Inference] A slow rise in evacuation time commonly indicates filter loading or cup wear, but confirm with trend data on the actual system.

#### Handover Package

1. Design documentation: requirements traceability matrix, calculations, CAD and drawings, bill of materials.
2. Material and hygiene certificates: declarations of conformity, surface finish records, lubricant data.
3. Controls software and recipes: source code, version history, parameter lists, backups.
4. Safety documentation: risk assessment, safety function validation reports.
5. Validation reports: FAT/SAT, cleaning validation, detectability, endurance.
6. Operation and maintenance manual: sanitation procedure, spare parts list, troubleshooting guide, training records.

---

### Capstone Evaluation Rubric

| Dimension | Weight | Excellent | Adequate | Insufficient |
| --- | --- | --- | --- | --- |
| Requirements and traceability | 15% | Complete, testable, traced to verification | Mostly complete | Vague or untraceable |
| Concept selection | 10% | Documented matrix, sensitivity analysis | Matrix without sensitivity | No justification |
| Engineering calculations | 20% | Correct, assumptions stated, margins justified | Minor errors | Missing or incorrect |
| Detailed design and hygiene | 15% | Compliant, manufacturable, cleanable | Some compliance gaps | Not cleanable or non-compliant |
| Controls and integration | 15% | Robust state logic, recipes, tracking budget | Functional but fragile | Incomplete |
| Safety and risk assessment | 10% | Complete hazard analysis, mitigations verified | Partial coverage | Missing |
| Validation plan | 10% | Quantitative criteria, statistical basis | Qualitative criteria | No plan |
| Documentation and communication | 5% | Professional, complete | Adequate | Poor |

---

### Common Pitfalls in Capstone Projects

1. **Designing before requirements are fixed:** leads to late redesign. Freeze requirements, with a controlled change process.
2. **Sizing only for the average SKU:** the worst case sets the margins.
3. **Ignoring tilt and moment:** force margins alone do not prevent rotation of off-center loads.
4. **Neglecting the error budget:** component accuracies may each pass while the combined placement error fails.
5. **Treating hygiene as a late-stage review:** cleanability constraints reshape geometry and must be in the concept stage.
6. **Using standard PLC logic as a safety function:** needs certified safety hardware and validation.
7. **No consumable strategy:** cups, filters, and fingers fail eventually, so plan intervals and spares.
8. **Skipping fault-injection testing:** nominal operation hides the failures that matter most.

---

**Conclusion**

A complete end-effector system is the product of traceable requirements, justified concept selection, worst-case sizing, hygienic mechanical design, zone-aware sensing and recipe-driven controls, a quantified accuracy budget, a documented safety review, and a statistically grounded validation plan. In the reference project, the zoned vacuum concept scored highest in a weighted matrix that remained stable under weight perturbations. Sizing showed adequate force margin, while the placement error budget exposed a tolerance shortfall that a lead-in guide or reduced tracking uncertainty would address. That finding illustrates the capstone's main lesson: integration-level analysis finds problems that component-level analysis does not.

**Next Steps**

- Build and instrument a prototype, then replace every illustrative value with measured data.
- Extend the design with an automatic tool changer for products outside the three-SKU envelope.
- Add predictive-maintenance analytics based on vacuum trend data.
- Evaluate a collaborative-operation variant and its force-limiting implications.
- Run a design review with sanitation staff and quality assurance before freezing the hygienic design.

**Related Topics**

- Requirements Engineering and Traceability for Automation Projects
- Concept Selection Methods: Weighted Matrices and Sensitivity Analysis
- Vacuum Generator Selection: Ejectors vs. Pumps
- Hygienic Design of Robots and Mounting Interfaces (EHEDG Principles)
- Conveyor Tracking, Latency Compensation, and Error Budgeting
- Safety-Rated Control of End-Effectors (ISO 13849-1 Performance Levels)
- Statistical Validation and Reliability Demonstration Testing
- Quick-Change Tooling and Automated Format Changeover
- Predictive Maintenance Using Vacuum and Pressure Trend Data
- Foreign-Body Detection and Detectable Polymer Selection