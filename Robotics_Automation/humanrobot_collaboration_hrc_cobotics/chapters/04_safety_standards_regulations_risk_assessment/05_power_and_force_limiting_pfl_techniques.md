## Power and Force Limiting (PFL) Techniques

### Overview

Power and Force Limiting (PFL) is one of the collaborative operation modes that allows a robot to remain in motion during direct physical contact with a human operator, provided that the forces and pressures transmitted during contact stay within biomechanically justified limits. Historically codified in ISO/TS 15066:2016, PFL requirements have since been absorbed into ISO 10218-2:2025 as normative text. PFL is distinguished from other collaborative modes (hand guiding, speed and separation monitoring, safety-rated monitored stop) by being the only mode that permits sustained or transient contact to occur at all — the other modes are fundamentally about preventing or halting contact, while PFL is about making a certain bounded degree of contact tolerable.

### The Two Contact Categories

**Key Points**

- PFL analysis distinguishes between **quasi-static contact**, where a body part is trapped or clamped between the robot and a rigid or fixed structure (no escape path), and **transient contact**, where the body part can move away freely after initial contact (a free, unconstrained collision).
- Quasi-static contact is treated as the more hazardous scenario for a given force, since the trapped body part cannot dissipate energy by yielding or moving away, meaning quasi-static force/pressure limits are generally set more conservatively than transient contact limits for the same body region.
- This distinction directly shapes robot cell layout and application design: designers actively work to eliminate or minimize quasi-static contact opportunities (removing pinch points against fixed structures) even when transient-contact PFL operation is otherwise permitted, since a design that avoids quasi-static contact entirely can operate under less conservative force assumptions.

### Body-Region-Specific Biomechanical Limits

**Key Points**

- Rather than applying a single force or pressure limit across the whole body, PFL methodology divides the human body into distinct regions (e.g., skull/forehead, face, various points on the arm, hand/fingers, torso regions, and others), each with its own permissible maximum contact force and maximum contact pressure, reflecting the differing pain and injury tolerance of different tissue and structural types.
- Both a force limit and a pressure limit typically apply simultaneously for a given body region and contact scenario — a contact might satisfy the force limit while violating the pressure limit if the contact area is very small (concentrated on a sharp or narrow tool feature), meaning both parameters must be checked independently rather than assuming force compliance implies pressure compliance.
- These body-region tables, originally the core technical content of ISO/TS 15066:2016's biomechanical annex, are exactly the kind of detailed content now folded directly into ISO 10218-2:2025's normative text as part of the standards' 2025 consolidation.

### Engineering Approaches to Achieving PFL Compliance

#### 1. Inherent Design-Level Limiting

**Key Points**

- The most robust approach to PFL compliance reduces the robot's inherent capacity to exceed contact limits through physical design: reducing effective mass at the end-effector (covered under lightweight materials and structural design), reducing maximum achievable speed, or mechanically limiting maximum force output regardless of control system behavior.
- This aligns directly with ISO 12100's priority ordering, where inherently safe design measures are preferred over control-based safeguarding — a robot that is physically incapable of exceeding PFL limits, even under a control system fault, provides a stronger safety case than one relying solely on active force monitoring.
- ISO 10218-1:2025's Class I classification (maximum manipulator mass 10 kg, maximum force per manipulator 50 N, maximum TCP speed 250 mm/s) represents an extreme version of this inherent-limiting approach: a robot meeting these thresholds has such restricted physical capability that many PFL scenarios become easier to satisfy by design alone, though Class I status and PFL/collaborative validation remain formally distinct requirements.

#### 2. Torque and Force Sensing with Active Limiting

**Key Points**

- Joint-level torque sensing (covered in torque-controlled joint design) or wrist-mounted force/torque sensing (covered in end-of-arm tooling) provides the real-time measurement needed to detect an unexpected contact event and trigger a safety-rated response before contact force exceeds the applicable body-region limit.
- Active limiting requires the control system to compute or estimate the likely contact force from measured torque/force data and compare it against a pre-computed safety margin, since there is inherent latency between contact onset and the safety system's response — the robot must be capable of decelerating or stopping within this latency window while remaining under the force limit throughout.
- This is where structural stiffness and effective mass (covered in lightweight materials design) interact with PFL control strategy: a lower effective mass at the contact point directly reduces the peak transient force generated during the same contact velocity, giving the active limiting system more margin within which to detect and react.

#### 3. Speed-Dependent Force Budgeting

**Key Points**

- Because kinetic energy at collision scales with velocity, many PFL implementations dynamically reduce maximum permitted speed as the robot's tool center point approaches regions of the workspace where an operator's presence is expected or detected, effectively trading working speed for force margin in real time.
- This approach is often combined with speed and separation monitoring (SSM) concepts, even within a nominally "PFL-mode" application, creating a hybrid strategy: full speed when no operator is nearby, speed reduction as an operator approaches, and full PFL-compliant contact tolerance only once the operator is within actual contact range.
- The specific speed-reduction profile used must be validated to ensure that force limits are respected at every point along the transition, not just at the fully-reduced-speed endpoint, since a sudden or delayed speed reduction could otherwise allow a transient contact event to occur before the lower speed has taken effect.

### Illustration: Quasi-Static vs. Transient Contact Force Path (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Quasi-Static vs. Transient Contact Force Path (svg_diagram)</text>

<text x="175" y="55" text-anchor="middle" font-size="12" font-weight="bold" fill="`#1f2937`">Quasi-Static (Clamped)</text>

<rect x="60" y="130" width="60" height="80" fill="`#6b7280`" stroke="`#1f2937`" stroke-width="2" />

<text x="90" y="175" text-anchor="middle" font-size="9" fill="white">Fixed</text>

<text x="90" y="188" text-anchor="middle" font-size="9" fill="white">Structure</text>

<rect x="150" y="150" width="40" height="40" fill="#3b82f6" stroke="#1f2937" stroke-width="2" />
<text x="170" y="174" text-anchor="middle" font-size="9" fill="white">Robot</text>
<ellipse cx="130" cy="170" rx="12" ry="18" fill="#f472b6" />
<text x="130" y="230" text-anchor="middle" font-size="9" fill="#b91c1c">trapped, no escape path</text>
<text x="130" y="243" text-anchor="middle" font-size="9" fill="#b91c1c">→ conservative limits</text>

<text x="525" y="55" text-anchor="middle" font-size="12" font-weight="bold" fill="`#1f2937`">Transient (Free)</text>

<rect x="480" y="150" width="40" height="40" fill="`#3b82f6`" stroke="`#1f2937`" stroke-width="2" />

<text x="500" y="174" text-anchor="middle" font-size="9" fill="white">Robot</text>

<ellipse cx="570" cy="170" rx="12" ry="18" fill="#f472b6" />
<path d="M 582 170 L 610 170" stroke="#10b981" stroke-width="2" marker-end="url(#a10)" />
<text x="570" y="230" text-anchor="middle" font-size="9" fill="#065f46">free to move away</text>
<text x="570" y="243" text-anchor="middle" font-size="9" fill="#065f46">→ more permissive limits</text>
<path d="M 190 170 L 150 170" stroke="#ef4444" stroke-width="2" marker-end="url(#a10)" />
<path d="M 520 170 L 560 170" stroke="#ef4444" stroke-width="2" marker-end="url(#a10)" />
</svg>

### PFL Validation Process Flow

```mermaid
flowchart TD
    A[Identify Body Regions Exposed to Potential Contact] --> B[Classify Each Exposure as Quasi-Static or Transient]
    B --> C[Look Up Applicable Force and Pressure Limits per Region]
    C --> D[Measure or Compute Robot Effective Mass at Contact Point]
    D --> E[Compute Predicted Contact Force at Operating Speed]
    E --> F{Predicted Force and Pressure Within Limits?}
    F -- No --> G[Reduce Speed, Reduce Effective Mass, or Add Compliant Cover]
    G --> D
    F -- Yes --> H[Validate via Physical Measurement: Certified Contact Test Device]
    H --> I{Measured Values Confirm Compliance?}
    I -- No --> G
    I -- Yes --> J[Document as Validated PFL Application]
```

### Practical Example: Checking a Transient Collision Against a Force Limit

Consider a robot end-effector with an effective mass of 3 kg at the tool center point, moving at 0.5 m/s toward a potential transient contact with a forearm, where the applicable transient contact force limit for that body region is assumed (for this illustration) to be 190 N.

Using a simplified spring-collision model where the arm and human tissue are treated as a combined effective spring of stiffness $k$, peak transient force can be estimated as:

$$F_{peak} = v \sqrt{k \cdot m_{eff}}$$

Assuming an effective combined contact stiffness of $k = 25{,}000$ N/m (illustrative value for a compliant-covered contact surface):

$$F_{peak} = 0.5 \times \sqrt{25{,}000 \times 3} = 0.5 \times \sqrt{75{,}000} \approx 0.5 \times 273.9 \approx 137\ \text{N}$$

This predicted peak force of approximately 137 N is below the assumed 190 N limit, suggesting this configuration may be viable at this speed and effective mass — though this simplified spring model is illustrative of the underlying physics rather than a substitute for the actual validated biomechanical calculation methodology and physical test measurement required for real compliance determination. [Inference: the specific stiffness and force-limit values used here are illustrative constants for demonstrating the calculation approach, not sourced from a specific current standard's published table.]

### Trade-offs and Constraints

**Key Points**

- **Throughput vs. force margin:** Any PFL strategy that reduces speed or force capability to stay within biomechanical limits directly trades against cycle time and task throughput, making PFL-compliant applications generally slower than equivalent non-collaborative, fully-guarded installations.
- **Design-level vs. control-level limiting:** Inherent design-based limiting (Class I-style low mass/force/speed) provides the strongest safety case but sacrifices payload and speed capability; active torque/force-sensing-based limiting preserves more capability but depends on sensing accuracy, control loop latency, and validated worst-case response time.
- **Compliant covers vs. structural complexity:** Adding compliant covers to reduce contact stiffness (and therefore peak transient force per the spring-collision relationship) is a relatively low-cost mitigation but adds a passive layer that must itself be validated and does not address quasi-static contact scenarios, which are governed primarily by sustained force rather than transient collision dynamics.
- **Validation rigor vs. field variability:** Physical validation using a certified contact measurement device is necessary because computed/estimated force predictions rely on simplified models (as in the practical example above) that may not capture all real-world factors such as surface friction, exact contact geometry, or material nonlinearity at high strain rates.

### Related Topics / Next Steps

- Transition from ISO/TS 15066:2016 to Integrated Collaborative Requirements
- Torque-Controlled Joint Design (sensing foundation for active PFL)
- Lightweight Materials and Structural Design for Safety (effective mass reduction for PFL)
- Speed and Separation Monitoring as a Complementary Collaborative Mode
- ISO 10218-2:2025 Annex C: Required, Conditional, and Optional Safety Functions
- Compliant Cover Design and Contact Stiffness Reduction
- Certified Contact Force Measurement Devices for PFL Validation