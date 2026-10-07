## End-of-Arm Tooling for Collaborative Tasks


### Overview

End-of-arm tooling (EOAT), also called end-effectors, refers to the devices mounted at the distal end of a collaborative robot's kinematic chain that perform the actual task-facing interaction — gripping, fastening, dispensing, sensing, or otherwise manipulating objects and, in some HRC contexts, interacting directly with humans. In collaborative settings, EOAT design carries safety obligations beyond those of traditional industrial tooling, since the tool itself is often the closest point of contact between the robot and a human coworker.

### Safety Framing for Collaborative EOAT

**Key Points**

- ISO/TS 15066 explicitly extends power- and force-limiting (PFL) biomechanical contact limits to the end-effector, not just the arm structure — meaning gripper jaws, tool tips, and mounted attachments must also respect body-region-specific force and pressure thresholds during contact.
- Sharp edges, pinch points, and protruding features on tooling are addressed separately from PFL force limits, since a low-force but sharp or pointed tool can still cause laceration or puncture injury even within nominal PFL torque/force budgets.
- The tool center point (TCP) transformation used for motion planning must be accurately calibrated for each tool changeover, since safety-rated speed and separation monitoring (SSM) and PFL force calculations are computed relative to the TCP, not the flange.

### Categories of Collaborative EOAT

#### 1. Grippers

| Gripper Type | Actuation | Typical Use | Key Safety Consideration |
| --- | --- | --- | --- |
| Parallel two-finger (electric) | Servo motor + lead screw/rack | General pick-and-place | Force-limited closing, pinch guarding |
| Adaptive/underactuated | Tendon or linkage-driven, multiple DOF per finger | Variable geometry parts | Compliant fingers reduce peak contact force |
| Soft/pneumatic | Elastomeric bladders, pressure-driven | Fragile or irregular objects | Inherently compliant, naturally force-limited |
| Vacuum/suction | Vacuum generator + suction cups | Flat, non-porous surfaces | Minimal pinch risk, but sudden release hazard on power loss |
| Magnetic | Electropermanent or electromagnet | Ferrous parts | Fail-safe considerations on power loss |

**Key Points**

- Adaptive and soft grippers are increasingly favored in HRC contexts because their mechanical compliance provides a passive layer of force limiting independent of the control system, complementing joint-level PFL strategies.
- Electric parallel grippers used collaboratively typically specify a maximum closing force and often integrate a force/current-limiting closing profile, sometimes combined with a compliant fingertip pad to reduce peak contact pressure.
- Vacuum and magnetic tooling introduce a distinct failure mode (dropped payload on power or vacuum loss) that must be addressed through mechanical checks or valves rather than force-limiting control, since the hazard is a falling object rather than an excessive contact force.

#### 2. Force/Torque Sensors at the Wrist

- A 6-axis force/torque (F/T) sensor mounted between the robot flange and the tool provides direct Cartesian force and torque measurement at the tool interface, independent of (and often complementary to) joint-level torque sensing.
- This enables fine manipulation tasks requiring force feedback — such as compliant peg-in-hole insertion, surface following, or controlled-force polishing/deburring — which are common in collaborative assembly cells.
- Wrist F/T sensing is frequently combined with admittance control, where measured external force is used to generate a compliant velocity response:

$$\dot{x}_d = M_d^{-1}\left(F_{ext} - D_d \dot{x} - K_d(x - x_d)\right)$$

where $M_d$, $D_d$, $K_d$ are desired virtual mass, damping, and stiffness matrices, $F_{ext}$ is the measured wrist force, and $x_d$ is the nominal reference trajectory.

#### 3. Task-Specific Tools (Screwdriving, Dispensing, Welding Torches)

**Key Points**

- Powered tools such as electric screwdrivers mounted as EOAT introduce additional hazards (rotating parts, reaction torque) that must be assessed alongside standard PFL contact limits — reaction torque during a fastening operation can momentarily exceed steady-state force limits and is addressed through torque-limiting clutches or software torque profiles.
- Dispensing tools (adhesive, sealant) typically pose lower direct-contact injury risk but require careful nozzle guarding to avoid puncture or pinch hazards during close-proximity human interaction.
- Welding and other high-energy process tools are generally excluded from true collaborative (PFL) operation during the active process itself and instead rely on separated collaborative modes (e.g., hand-guiding for setup, with full-speed operation only in a safeguarded, non-collaborative state).

#### 4. Tool Changers

- Automatic tool changers (quick-disconnect couplers) allow a single arm to swap between multiple EOAT configurations, each often carrying its own safety parameter set (mass, TCP offset, force limits) that must be loaded into the robot controller on changeover.
- Collaborative-rated tool changers must maintain mechanical integrity (no unintended release) under the same safety-rated conditions as the rest of the arm, since a dropped tool constitutes an independent hazard distinct from PFL contact force.

### Illustration: Collaborative Gripper Force Path (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Collaborative Gripper Force Path (svg_diagram)</text>
<rect x="60" y="120" width="90" height="60" fill="#3b82f6" stroke="#1f2937" stroke-width="2" />
<text x="105" y="155" text-anchor="middle" font-size="11" fill="white">Robot</text>
<text x="105" y="168" text-anchor="middle" font-size="11" fill="white">Flange</text>
<rect x="170" y="110" width="70" height="80" fill="#9ca3af" stroke="#1f2937" stroke-width="2" />
<text x="205" y="145" text-anchor="middle" font-size="10" fill="black">6-Axis</text>
<text x="205" y="158" text-anchor="middle" font-size="10" fill="black">F/T</text>
<text x="205" y="171" text-anchor="middle" font-size="10" fill="black">Sensor</text>
<rect x="260" y="130" width="60" height="40" fill="#6b7280" stroke="#1f2937" stroke-width="2" />
<text x="290" y="154" text-anchor="middle" font-size="10" fill="white">Gripper</text>
<text x="290" y="166" text-anchor="middle" font-size="9" fill="white">Body</text>
<rect x="330" y="100" width="14" height="50" fill="#f59e0b" stroke="#1f2937" stroke-width="1.5" transform="rotate(15 337 125)" />
<rect x="330" y="150" width="14" height="50" fill="#f59e0b" stroke="#1f2937" stroke-width="1.5" transform="rotate(-15 337 175)" />
<text x="380" y="140" font-size="10" fill="black">Compliant</text>
<text x="380" y="153" font-size="10" fill="black">Fingertips</text>
<circle cx="420" cy="150" r="18" fill="#10b981" stroke="#1f2937" stroke-width="2" />
<text x="420" y="185" text-anchor="middle" font-size="10" fill="black">Grasped Object</text>
<path d="M 340 130 L 405 145" stroke="#ef4444" stroke-width="2" marker-end="url(#arrow3)" />
<path d="M 340 170 L 405 155" stroke="#ef4444" stroke-width="2" marker-end="url(#arrow3)" />
<text x="450" y="130" font-size="10" fill="#b91c1c">F_contact ≤</text>
<text x="450" y="143" font-size="10" fill="#b91c1c">PFL limit</text>
<path d="M 150 150 L 170 150" stroke="#1f2937" stroke-width="2" marker-end="url(#arrow3)" />
<path d="M 240 150 L 260 150" stroke="#1f2937" stroke-width="2" marker-end="url(#arrow3)" />

<text x="205" y="220" text-anchor="middle" font-size="9" fill="`#374151`">measures F_ext, τ_ext</text>

<text x="205" y="232" text-anchor="middle" font-size="9" fill="`#374151`">→ admittance control</text>

</svg>

### EOAT Safety Design Decision Flow

```mermaid
flowchart TD
    A[Define Task and Required Tool Function] --> B{Direct Human Contact Likely?}
    B -- Yes --> C[Select Compliant / Force-Limited Actuation]
    B -- No, Process-Only --> D[Standard Industrial Tooling Feasible]
    C --> E[Add Rounded Edges, No Pinch Points]
    E --> F[Calibrate TCP and Tool Mass Parameters]
    D --> G{Process Requires High Energy?}
    G -- Yes --> H[Restrict to Non-Collaborative Safeguarded Mode]
    G -- No --> F
    F --> I[Validate Against ISO/TS 15066 Body-Region Limits]
    I --> J{Pass?}
    J -- No --> C
    J -- Yes --> K[Integrate with Tool Changer / Safety Parameter Set]
```

### Practical Example: Checking Gripper Closing Force Against PFL Limits

Consider a parallel electric gripper intended for hand-adjacent pick tasks, closing on a fingertip contact scenario. ISO/TS 15066 Annex A specifies example biomechanical limits per body region; for illustrative purposes, assume a permissible quasi-static force limit of 140 N for the fingertip region (values must always be confirmed against the current standard and application-specific risk assessment).

If the gripper's rated maximum closing force is 80 N, distributed over a fingertip contact area of approximately 1 cm² (1×10⁻⁴ m²):

$$P = \frac{F}{A} = \frac{80\ \text{N}}{1 \times 10^{-4}\ \text{m}^2} = 800{,}000\ \text{Pa} = 0.8\ \text{MPa}$$

This computed pressure must then be checked against the corresponding maximum permissible pressure for the fingertip region under the applicable standard, not just the force limit alone — pressure-based limits often govern when contact area is small, even if force alone appears compliant. [Inference: exact permissible pressure values are standard-edition-specific and must be sourced from the current applicable regulatory text for a real compliance determination, not from memorized figures.]

### Trade-offs and Constraints

**Key Points**

- **Compliance vs. precision:** Soft and adaptive grippers improve contact safety but generally offer lower positional repeatability than rigid parallel grippers, which can be a constraint for high-precision assembly tasks.
- **Sensing cost vs. capability:** Adding a wrist F/T sensor significantly increases per-tool cost and adds a calibration/maintenance burden but is often necessary for fine force-controlled manipulation tasks in HRC cells.
- **Tool changer complexity vs. flexibility:** Automatic tool changers add mechanical complexity and a potential failure point (unintended release) but greatly increase cell flexibility for multi-task collaborative stations.
- **Weight budget vs. capability:** Every added sensor or actuator in the EOAT stack adds mass at the most inertia-sensitive point of the arm, directly increasing effective mass at the most safety-critical contact location.

### Related Topics / Next Steps

- Torque-Controlled Joint Design (arm-level complement to EOAT safety)
- Lightweight Materials and Structural Design for Safety (distal mass implications for EOAT)
- Admittance and Impedance Control for Compliant Manipulation
- ISO/TS 15066 Body-Region Force and Pressure Limit Tables
- Tool Changer Mechanical Safety and Fail-Safe Locking Mechanisms
- Soft Robotics Actuation Principles for Adaptive Grippers
- Speed and Separation Monitoring (SSM) as a Complementary Collaborative Mode