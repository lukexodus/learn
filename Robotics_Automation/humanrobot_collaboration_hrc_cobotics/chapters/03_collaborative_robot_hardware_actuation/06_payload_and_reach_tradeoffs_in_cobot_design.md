## Payload and Reach Trade-offs in Cobot Design


### Overview

Payload and reach are the two primary specification axes that define a collaborative robot's task envelope, and they are fundamentally coupled through structural mechanics, actuator sizing, and safety constraints rather than being independently selectable parameters. Increasing reach at constant payload requires either stiffer/heavier structure (which increases effective mass and cost) or accepting reduced stiffness and precision at full extension. Increasing payload at constant reach requires larger actuators and stronger structure, which increases arm mass and therefore effective mass at the point of human contact. This item covers the physical basis for this trade-off and the design strategies cobot manufacturers use to manage it.

### The Fundamental Trade-off

**Key Points**

- Payload capacity at full reach is constrained by joint torque, since the required torque to support or move a given payload scales with the moment arm (distance from joint to load).
- Structural stiffness decreases with the cube of length for a beam of fixed cross-section under bending load, meaning a longer arm link is disproportionately more compliant (prone to deflection and vibration) than a shorter one unless cross-section or material is also changed.
- Because reflected inertia and structural deflection both worsen with reach, most cobot manufacturers publish a **payload-vs-reach derating curve** rather than a single payload figure — full-rated payload is typically only achievable near the base of the workspace, with effective payload capacity decreasing as the wrist approaches maximum reach.

The static joint torque required to support a payload at the shoulder joint of a simplified two-link arm, fully extended, illustrates the coupling:

$$\tau_{joint} = m_{payload} \cdot g \cdot L_{reach} + m_{arm} \cdot g \cdot L_{cg}$$

where $L_{reach}$ is the horizontal distance from the joint to the payload's application point and $L_{cg}$ is the distance to the arm's own center of gravity. Both terms grow with reach, and the second term grows further if arm mass must increase to maintain stiffness over a longer span.

### Structural Stiffness and Deflection

For a cantilevered beam approximation of a robot link under a tip load, static deflection is:

$$\delta = \frac{F L^3}{3 E I}$$

where $F$ is the applied tip force, $L$ is the link length, $E$ is the material's Young's modulus, and $I$ is the cross-sectional area moment of inertia.

**Key Points**

- The cubic dependence on length means that doubling a link's reach, with all else held constant, increases tip deflection eightfold — this is why simply "stretching" an existing arm design to increase reach without other changes rapidly degrades positional accuracy and increases vibration settling time.
- Manufacturers compensate by increasing $I$ (larger cross-section, thicker walls) for longer-reach variants, which directly increases mass — reinforcing the coupling between reach and effective mass.
- Reduced stiffness at full reach also lowers the arm's structural natural frequency, which can force a reduction in achievable control bandwidth or introduce residual vibration after rapid moves, particularly relevant for high-precision tasks performed near maximum reach.

### Actuator and Gearbox Sizing Implications

**Key Points**

- Joint actuators (motor + gearbox) must be sized for the worst-case static and dynamic torque encountered anywhere in the workspace, which for the base/shoulder joints of a long-reach arm occurs at full horizontal extension with maximum rated payload.
- Because required torque scales with reach for a fixed payload target, longer-reach cobots in the same payload class generally require higher gear reduction ratios or larger-frame motors at the proximal joints, both of which add mass at the base — mass that is less safety-critical (lower effective mass contribution) but still affects overall arm cost, power consumption, and base-mounting requirements.
- Wrist joints (closest to the tool) are comparatively less affected by reach-driven torque scaling but are the most sensitive location for mass reduction from a safety (effective mass) perspective, creating a design tension: the joints where mass reduction matters most for safety are not the joints primarily stressed by reach requirements, and vice versa.

### Payload-Reach Derating Curves

Manufacturers commonly publish a curve (or table) showing maximum payload as a function of the payload's distance from the wrist/tool flange along the extension axis, since off-center or extended payloads impose greater torque than the same mass held close to the flange.

**Key Points**

- A stated "6 kg payload" typically assumes a specific, often conservative, center-of-mass offset (e.g., payload centroid within a few centimeters of the flange face); moving the same mass further from the flange (e.g., mounting a long tool with an offset load) reduces the effectively usable payload well below the nameplate figure.
- This is why tooling design (covered separately in end-of-arm tooling topics) directly interacts with payload-reach trade-offs: a heavy or long tool consumes part of the arm's payload-carrying budget before any workpiece mass is added.
- Some manufacturers specify payload capacity separately for the "nominal" case (near flange, low velocity) versus dynamic conditions (high acceleration, off-axis loading), since inertial loading during rapid motion can transiently exceed the static torque budget even within nameplate payload limits. [Inference: exact derating methodology and terminology vary by manufacturer and are not standardized across the industry.]

### Illustration: Payload Derating with Reach and Offset (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Payload Derating with Reach and Offset (svg_diagram)</text>
<line x1="80" y1="270" x2="620" y2="270" stroke="#1f2937" stroke-width="1.5" />
<line x1="80" y1="270" x2="80" y2="60" stroke="#1f2937" stroke-width="1.5" />
<text x="350" y="300" text-anchor="middle" font-size="11" fill="black">Reach / Extension Distance</text>
<text x="40" y="165" text-anchor="middle" font-size="11" fill="black" transform="rotate(-90 40 165)">Max Payload</text>
<path d="M 90 90 L 200 100 L 320 140 L 450 200 L 580 250" fill="none" stroke="#3b82f6" stroke-width="3" />
<text x="200" y="85" font-size="10" fill="#1d4ed8">Nameplate rating</text>
<text x="200" y="98" font-size="10" fill="#1d4ed8">(near flange, low speed)</text>
<path d="M 90 120 L 200 145 L 320 195 L 450 240 L 580 262" fill="none" stroke="#ef4444" stroke-width="3" stroke-dasharray="6,3" />
<text x="420" y="255" font-size="10" fill="#b91c1c">Dynamic / offset-loaded</text>
<circle cx="320" cy="140" r="4" fill="#1d4ed8" />
<circle cx="320" cy="195" r="4" fill="#b91c1c" />
<line x1="320" y1="140" x2="320" y2="195" stroke="#1f2937" stroke-width="1" stroke-dasharray="2,2" />
<text x="335" y="170" font-size="9" fill="black">derating gap</text>

</svg>

### Design Space Navigation

```mermaid
flowchart TD
    A[Define Task: Required Reach and Payload] --> B{Payload Achievable at Full Reach for Candidate Frame?}
    B -- No --> C[Increase Cross-Section / Stiffness]
    C --> D[Arm Mass Increases]
    D --> E{Effective Mass Still Within Safety Budget?}
    E -- No --> F[Reduce Distal Mass via Lightweight Materials]
    F --> E
    E -- Yes --> G[Increase Proximal Actuator / Gearbox Sizing]
    G --> H{Base Mounting and Power Budget OK?}
    H -- No --> I[Reconsider Frame Size Class]
    I --> A
    H -- Yes --> J[Candidate Design Feasible]
    B -- Yes --> J
```

### Practical Example: Comparing Two Frame Sizes for the Same Task

A pick-and-place task requires handling a 5 kg payload at 900 mm reach. Two candidate cobot frame sizes are considered:

- **Frame A:** nameplate payload 5 kg at 850 mm reference reach, using a compact harmonic-drive joint set.
- **Frame B:** nameplate payload 10 kg at 1300 mm reference reach, using a larger joint set.

Using a simplified linear derating assumption (illustrative only, not a substitute for manufacturer-published curves):

$$P_{available}(r) \approx P_{nominal} \cdot \left(\frac{r_{nominal}}{r}\right)$$

For Frame A at 900 mm (slightly beyond its 850 mm reference):

$$P_{available} \approx 5\,\text{kg} \times \frac{850}{900} \approx 4.7\ \text{kg}$$

This falls short of the required 5 kg, indicating Frame A is likely undersized for this task at this reach, despite its nameplate rating nominally matching the payload requirement. Frame B, operating well within its reference envelope, would retain more margin at the same 900 mm reach. This illustrates why nameplate payload figures alone are insufficient for frame selection — the full payload-reach derating relationship (or the manufacturer's actual published curve) must be checked at the specific operating point. [Inference: the linear derating model used here is a simplification for illustration; real derating curves are typically nonlinear and manufacturer-specific.]

### Trade-offs and Constraints

**Key Points**

- **Reach vs. stiffness/precision:** Extending reach without corresponding structural reinforcement degrades positional accuracy and increases settling time after motion, particularly relevant for precision assembly tasks performed at extended arm positions.
- **Payload vs. safety envelope:** Higher payload ratings generally correlate with larger, heavier arms, which increases effective mass and can restrict the arm to more limited collaborative operating modes (e.g., requiring speed and separation monitoring instead of full power/force-limited operation) at higher speeds or masses.
- **Frame size class vs. cost and footprint:** Selecting an oversized frame purely for reach/payload margin increases capital cost, power consumption, and floor/cell footprint beyond what the task strictly requires.
- **Tooling budget vs. usable payload:** Because tooling mass consumes part of the rated payload, reach and payload specifications should always be evaluated net of the intended end-effector's mass and center-of-mass offset, not against the bare nameplate figure.

### Related Topics / Next Steps

- Lightweight Materials and Structural Design for Safety (structural side of the trade-off)
- Torque-Controlled Joint Design (actuator sizing implications)
- End-of-Arm Tooling for Collaborative Tasks (tooling mass budget interaction)
- Effective Mass and Biomechanical Injury Thresholds (ISO/TS 15066)
- Collaborative Robot Workspace and Cell Layout Design
- Structural Natural Frequency and Vibration Settling in Robotic Arms
- Speed and Separation Monitoring as a Function of Arm Mass Class