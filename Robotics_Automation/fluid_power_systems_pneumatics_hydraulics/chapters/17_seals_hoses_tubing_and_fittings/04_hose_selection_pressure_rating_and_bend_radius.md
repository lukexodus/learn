## Hose Selection, Pressure Rating, and Bend Radius

### Overview

Hydraulic and pneumatic hoses are flexible conduits constructed from elastomeric or thermoplastic tube layers, reinforcement layers (textile braid, wire braid, or wire spiral), and a protective cover. Correct hose selection requires simultaneous evaluation of pressure capability, mechanical routing constraints (bend radius), fluid compatibility, temperature range, and end-fitting compatibility. Undersizing any one of these parameters is a common root cause of premature hose failure, which in hydraulic systems can present a serious injection-injury hazard from high-pressure fluid leaks.

### Hose Construction Fundamentals

**Tube (innermost layer)**

Contacts the working fluid directly. Material selection depends on fluid chemistry:

- Nitrile (NBR): general-purpose petroleum-based hydraulic oils
- Neoprene: moderate weather/ozone resistance
- PTFE: aggressive chemicals, high-temperature service, low friction
- Polyurethane: common in pneumatic tubing, abrasion resistant

**Reinforcement**

Provides pressure-carrying strength:

- Textile braid (1–2 ply): low-pressure hydraulic and pneumatic service
- Single-wire braid: SAE 100R1/100R2 type, medium pressure
- Double-wire braid: higher pressure, larger burst safety margin
- Spiral wire (4–6 layers): high-pressure and high-impulse applications (100R12, 100R13, 100R15)

**Cover**

Protects reinforcement from abrasion, ozone, UV, and environmental exposure. Cover material is selected independently of tube material.

### Pressure Rating Concepts

Three pressure figures matter, and confusing them is a frequent specification error:

| Term | Definition |
| --- | --- |
| Working Pressure (WP) | Maximum pressure the hose is rated for during continuous normal operation |
| Burst Pressure | Pressure at which hose fails catastrophically; historically specified at a 4:1 safety factor over WP |
| Proof/Test Pressure | Pressure applied during manufacturing quality testing, typically 2x WP |

**Safety Factor**

$$SF = \frac{P_{burst}}{P_{working}}$$

Industry standard practice (per SAE J1273 and ISO 17165) targets a minimum $SF = 4:1$ for static hydraulic applications. Some high-impulse or safety-critical circuits (mobile equipment, aerial lifts) call for $SF = 5:1$ or higher [Inference — exact factor varies by industry code and application, this is not a universal regulatory mandate].

**Working Pressure vs. System Pressure**

Selection rule: the hose's rated working pressure must equal or exceed the maximum system pressure the circuit can generate, including pressure spikes. In hydraulic systems, this is rarely the pump's nominal output pressure alone — it must account for:

- Relief valve setting (the practical system ceiling)
- Pressure intensification in cylinders (e.g., regenerative circuits, differential cylinders under certain load conditions)
- Water hammer / pressure spikes from rapid valve closure or cylinder stall
- Ambient temperature derating (elastomers lose pressure capability as temperature rises)

**Temperature Derating**

Manufacturers publish derating curves; a commonly cited rule of thumb for nitrile-tube hydraulic hose is a working pressure reduction of roughly 20–25% at elevated temperature extremes (approaching 100°C) relative to the rating at 25°C [Unverified — figures vary significantly by manufacturer and tube compound; always consult the specific hose's temperature/pressure derating chart].

### SAE 100R Classification Reference

| SAE Designation | Reinforcement | Typical Max WP Class | Common Use |

|---|---|---|

| 100R1 | 1 wire braid | Low-medium | Return lines, low-pressure hydraulic |

| 100R2 | 2 wire braid | Medium-high | General hydraulic power circuits |

| 100R12 | 4-spiral wire | High | High-pressure, compact OD |

| 100R13 | 4–6 spiral wire | Very high | Very high pressure, large bore |

| 100R15 | 6 spiral wire | Very high, high impulse | Impulse-heavy mobile hydraulics |

[Inference — exact WP figures are bore-size dependent; consult manufacturer charts rather than treating "100R2" as a single fixed pressure number.]

### Bend Radius

**Definition**

Minimum bend radius (MBR) is the smallest radius a hose can be bent to in service without kinking, delaminating reinforcement layers, or reducing service life. It is measured to the *centerline* of the hose, not the inside or outside surface.

**Why It Matters**

Bending a hose tighter than its rated MBR causes:

- Reinforcement wire/braid distortion, which reduces burst strength locally at the bend
- Flow restriction from tube collapse/ovalization
- Accelerated fatigue cracking at the bend, especially under pressure impulse cycling
- Reduced service life even if no immediate visible damage occurs

**Static vs. Dynamic Bend Radius**

- **Static bend radius**: hose is bent once and remains fixed (e.g., routed around a corner in a stationary machine frame). Manufacturers typically allow tighter radii here.
- **Dynamic bend radius**: hose flexes repeatedly in service (e.g., attached to a moving cylinder or articulating arm). Dynamic MBR is larger than static MBR for the same hose — commonly on the order of 2x the static figure, though the exact multiplier is manufacturer- and construction-specific [Unverified — consult the specific product's dynamic/static MBR spec sheet].

**Bend Radius and Fitting Placement**

The bend radius rule applies starting from where full-strain begins, generally measured from a specified distance behind the fitting, not from the fitting face itself, since most hose/fitting combinations restrict the first few centimeters near the crimp. Routing a bend too close to a fitting is a common failure mode even when the mid-span radius is technically compliant.

**Minimum Bend Radius Diagram (svg_diagram)**

<svg viewBox="0 0 640 300" xmlns="http://www.w3.org/2000/svg">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Minimum Bend Radius — Correct vs. Incorrect Routing (svg_diagram)</text>
<!-- Correct example -->

<text x="150" y="55" text-anchor="middle" font-size="13" fill="`#0a7a2e`" font-weight="bold">Correct: R ≥ MBR</text>

<path d="M 40 90 C 40 190, 260 190, 260 90" stroke="`#0a7a2e`" stroke-width="10" fill="none" stroke-linecap="round"/>

<circle cx="40" cy="90" r="5" fill="#333"/>

<circle cx="260" cy="90" r="5" fill="#333"/>

<line x1="150" y1="140" x2="150" y2="190" stroke="#555" stroke-width="1" stroke-dasharray="4,3"/>

<text x="155" y="180" font-size="11" fill="#555">radius ≥ rated MBR</text>

<text x="150" y="230" text-anchor="middle" font-size="11" fill="#333">Smooth arc, no reinforcement</text>

<text x="150" y="245" text-anchor="middle" font-size="11" fill="#333">distortion, full pressure rating retained</text>

<!-- Incorrect example -->

<text x="480" y="55" text-anchor="middle" font-size="13" fill="`#b3221e`" font-weight="bold">Incorrect: R < MBR</text>

<path d="M 400 90 C 400 130, 480 110, 480 150 C 480 190, 560 170, 560 90" stroke="`#b3221e`" stroke-width="10" fill="none" stroke-linecap="round"/>

<circle cx="400" cy="90" r="5" fill="#333"/>

<circle cx="560" cy="90" r="5" fill="#333"/>

<path d="M 470 100 l 20 20 m -20 0 l 20 -20" stroke="`#b3221e`" stroke-width="3"/>

<text x="480" y="230" text-anchor="middle" font-size="11" fill="#333">Kink point: reinforcement crushed,</text>

<text x="480" y="245" text-anchor="middle" font-size="11" fill="#333">flow restricted, localized fatigue</text>

</svg>

### Selection Workflow

```mermaid
flowchart TD
    A[Identify fluid type and chemical compatibility] --> B[Determine max system pressure incl. spikes]
    B --> C[Select hose family meeting WP with adequate safety factor]
    C --> D[Determine required ID for flow velocity target]
    D --> E[Map physical routing path]
    E --> F{Dynamic flexing in service?}
    F -->|Yes| G[Apply dynamic MBR spec]
    F -->|No| H[Apply static MBR spec]
    G --> I[Verify routed bend radius exceeds MBR at all points]
    H --> I
    I --> J{Bend too close to fitting?}
    J -->|Yes| K[Reroute or add hose length / angled fitting]
    J -->|No| L[Confirm temperature range and cover requirements]
    K --> L
    L --> M[Select compatible fitting and crimp spec]
    M --> N[Finalize hose assembly spec]
```

### Flow Velocity and Inside Diameter Selection

Bend radius and pressure rating are necessary but not sufficient — inside diameter (ID) must also be sized to keep fluid velocity within acceptable bounds, since undersized ID increases pressure drop, heat generation, and turbulence-driven erosion.

Commonly cited target velocity ranges for hydraulic hose [Inference — these are widely used industry rules of thumb, not universal fixed standards]:

- Pump suction lines: 0.6–1.2 m/s
- Pressure/return lines: 3–6 m/s

$$v = \frac{Q}{A}$$

where $Q$ is volumetric flow rate and $A$ is the hose's internal cross-sectional area. Given a target velocity, required ID can be solved as:

$$d = \sqrt{\frac{4Q}{\pi v}}$$

**Example**

A circuit delivers $Q = 40\ \text{L/min}$ through a pressure line. Convert to consistent units: $Q = 0.000667\ \text{m}^3/\text{s}$. Targeting $v = 4\ \text{m/s}$:

$$d = \sqrt{\frac{4 \times 0.000667}{\pi \times 4}} \approx \sqrt{0.0000530} \approx 0.00728\ \text{m} \approx 7.3\ \text{mm}$$

This suggests a hose with an ID at or above roughly 7.3 mm; the next standard hose size up (commonly a -6 or -8 dash size, hose-family dependent) would be selected in practice, since undersizing forces velocity above the target range.

### Pneumatic-Specific Considerations

Pneumatic tubing (typically polyurethane or nylon) is generally lower pressure than hydraulic hose (commonly rated well under 20 bar, though ratings vary widely by product) and bend radius failure typically manifests as flow-restricting kinks rather than reinforcement damage, since most pneumatic tubing has no wire reinforcement layer. Manufacturer MBR charts remain the authoritative source, as wall thickness and durometer significantly affect kink resistance.

### Common Failure Modes from Improper Selection/Routing

- **Kinking**: bend radius violation, most common at fitting exit points
- **Abrasion failure**: hose contacting frame members due to inadequate clamping/routing clearance, unrelated to pressure rating but often co-occurring with tight-radius routing
- **Undersized WP**: cover blistering, wire braid rupture, sudden burst failure under pressure spikes
- **Fitting blow-off**: mismatched fitting pressure class relative to hose pressure class, even when hose itself is correctly rated
- **Electrochemical/fluid incompatibility**: tube swelling or hardening from incorrect tube material for the fluid in use, which can precede pressure-rating-unrelated failure

### Key Points

- Match hose working pressure to maximum possible system pressure (not nominal), including spikes and temperature derating.
- Maintain a minimum 4:1 burst-to-working pressure safety factor as an industry baseline; verify manufacturer/application-specific requirements.
- Bend radius is measured to hose centerline; violating MBR degrades pressure capability even without visible damage.
- Dynamic (flexing) applications require a larger MBR than static routing.
- Size ID for target fluid velocity, not just to match port thread size.
- Always route bends beginning a specified minimum distance from fittings, not directly at the crimp.

**Related Topics**

- Hose fitting types and crimping specifications (SAE, JIC, ORFS)
- Hydraulic fluid compatibility and elastomer chemistry
- Pressure impulse testing and fatigue life (SAE J343)
- Hose assembly cleanliness standards (ISO 4406 particle counting)
- Thermal expansion and hose length compensation in long runs
- Pneumatic quick-connect coupling selection