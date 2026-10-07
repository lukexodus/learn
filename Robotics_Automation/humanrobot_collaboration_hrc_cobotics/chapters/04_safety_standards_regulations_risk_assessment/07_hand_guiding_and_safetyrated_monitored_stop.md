## Hand Guiding and Safety-Rated Monitored Stop

### Overview

Hand guiding and safety-rated monitored stop are two of the four collaborative operation modes historically defined for human-robot collaboration, now normatively addressed within ISO 10218-2:2025 alongside power and force limiting (PFL) and speed and separation monitoring (SSM). Unlike PFL and SSM, which govern robot behavior during autonomous or semi-autonomous operation near a human, both hand guiding and safety-rated monitored stop are fundamentally about structuring the operator's direct, deliberate interaction with the robot — either by physically directing its motion or by ensuring its complete absence of motion during close-proximity work such as teaching or inspection.

### Hand Guiding

#### Core Operating Principle

**Key Points**

- Hand guiding is a mode in which an operator physically grasps the robot (typically via a dedicated hand-guiding device or enabling handle mounted near the tool center point) and manually directs its motion, with the robot's control system translating the operator's applied force or motion into corresponding robot movement, generally at a safety-monitored reduced speed.
- This mode is most commonly used during programming and teaching tasks — establishing waypoints, defining trajectories, or fine-tuning a tool path — since it allows an operator to intuitively demonstrate the desired motion directly rather than programming coordinates through a separate interface.
- Hand guiding fundamentally requires the robot to be compliant or force-responsive in the direction of operator input, meaning it relies on the same underlying torque or force sensing capability (joint-level torque sensing or wrist-mounted force/torque sensing) used for other compliant-control applications, now repurposed to interpret intentional operator input rather than to detect unintended contact.

#### Safety Requirements for Hand Guiding

**Key Points**

- A dedicated enabling device (commonly a two-position or three-position enabling switch, or an integrated presence-sensing handle) is typically required to be actively engaged by the operator for hand-guided motion to proceed at all — releasing the enabling device must result in an immediate safety-rated stop, ensuring the robot cannot continue moving under hand-guiding control without continuous, deliberate operator engagement.
- Robot speed during hand guiding is generally constrained to a safely monitored reduced speed, conceptually similar to the reduced-speed manual/teach mode addressed elsewhere in ISO 10218-1:2025 — the standard's clarification that Class II robot speed must be safely monitored during reduced-speed manual operation is directly relevant to hand-guiding scenarios, since hand guiding inherently occurs with the operator in immediate physical proximity to the moving robot.
- Because the operator's hand is necessarily in direct contact with the robot (or an attached guiding device) during this mode, any residual PFL-style force/pressure considerations at the point of the operator's grip must still be addressed — hand guiding does not exempt the interface point from biomechanical force considerations, even though the operator has voluntarily initiated the contact.

#### Distinguishing Hand Guiding from Admittance/Impedance Control Applications

**Key Points**

- Hand guiding as a formal collaborative operation mode should be distinguished from the broader use of admittance or impedance control for autonomous compliant manipulation tasks (such as force-controlled insertion or surface following), even though both rely on similar underlying force-sensing and compliant-response control architectures.
- The distinguishing factor is operator intent and safety function status: hand guiding is a designated safety-rated mode specifically for direct operator-led motion (typically during teaching), validated and certified as such, whereas autonomous compliant manipulation is a task-execution control strategy that may or may not itself require the same collaborative safety validation, depending on whether an operator is expected to be in proximity during that autonomous operation.

### Safety-Rated Monitored Stop (SRMS)

#### Core Operating Principle

**Key Points**

- Safety-rated monitored stop is a mode in which the robot is stopped and its standstill condition is continuously and safety-rated monitored — critically, the robot's servo drives typically remain powered (unlike a full Category 0 or Category 1 stop that removes power), allowing the robot to resume motion quickly once the triggering condition (e.g., operator presence in the workspace) is no longer present, without requiring a full re-initialization or re-homing sequence.
- This corresponds conceptually to a Category 2 stop as generally understood in machinery safety terminology — the robot decelerates along a controlled trajectory and comes to a standstill while remaining ready to resume motion once the stop instruction is lifted, in contrast to Category 0 (immediate power removal) or Category 1 (controlled deceleration followed by power removal), both of which typically require an operator acknowledgment step before motion can resume.
- The "monitored" aspect is the safety-critical element: the system does not merely command a stop and assume compliance — it continuously and independently verifies, via a safety-rated position or speed monitoring function, that the robot has genuinely remained at standstill, since an undetected drift or unexpected motion during a nominal stop condition would defeat the entire purpose of allowing an operator to approach the "stopped" robot.

#### Typical Use Cases

**Key Points**

- Safety-rated monitored stop is commonly triggered when an operator enters a zone within an SSM-style detection system's inner (stop) zone, allowing the robot to safely halt while the operator performs a task (part loading, visual inspection, minor adjustment) in close proximity, then automatically and safely resume once the operator withdraws, without the productivity penalty of a full power-cycle restart.
- This mode effectively serves as the "floor" of an SSM speed profile — rather than a hard emergency stop, it is the designed, expected outcome of an operator approaching close enough to require zero robot motion, and it is specifically engineered to support fast, safe resumption rather than functioning as a fault-response mechanism.
- Because resumption is automatic (or requires only a simple, non-safety-critical acknowledgment in some implementations) once the triggering condition clears, safety-rated monitored stop is particularly well suited to frequent, repetitive interaction patterns — such as a machine-tending cell where an operator regularly and briefly reaches into the workspace to retrieve or place parts.

### Comparative Summary

| Property | Hand Guiding | Safety-Rated Monitored Stop |
| --- | --- | --- |
| Robot motion state | Actively moving, operator-directed | Fully stopped, standstill monitored |
| Typical use case | Teaching, waypoint definition, fine positioning | Operator task during otherwise autonomous cycle |
| Key enabling mechanism | Enabling device / handle, continuous engagement required | Safety-rated standstill monitoring function |
| Resumption after interruption | Immediate stop on enabling device release | Automatic resumption once trigger condition clears |
| Underlying sensing dependency | Joint/wrist force-torque sensing for compliant response | Position/speed monitoring for standstill verification |

### Illustration: Hand Guiding vs. Safety-Rated Monitored Stop in a Work Cycle (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Hand Guiding vs. Safety-Rated Monitored Stop in a Work Cycle (svg_diagram)</text>

<text x="175" y="55" text-anchor="middle" font-size="12" font-weight="bold" fill="`#1f2937`">Hand Guiding</text>

<rect x="80" y="90" width="60" height="60" fill="`#3b82f6`" stroke="`#1f2937`" stroke-width="2" />

<text x="110" y="125" text-anchor="middle" font-size="9" fill="white">Robot</text>

<circle cx="200" cy="120" r="16" fill="#f472b6" />
<text x="200" y="105" text-anchor="middle" font-size="9" fill="black">Operator</text>
<path d="M 140 115 L 184 118" stroke="#1f2937" stroke-width="3" />
<text x="160" y="145" text-anchor="middle" font-size="8" fill="black">grip + guide</text>
<path d="M 200 136 L 220 160" stroke="#10b981" stroke-width="2" marker-end="url(#a12)" />
<text x="240" y="165" font-size="9" fill="#065f46">robot follows</text>
<text x="240" y="177" font-size="9" fill="#065f46">operator motion</text>

<text x="525" y="55" text-anchor="middle" font-size="12" font-weight="bold" fill="`#1f2937`">Safety-Rated Monitored Stop</text>

<rect x="470" y="90" width="60" height="60" fill="`#6b7280`" stroke="`#1f2937`" stroke-width="2" />

<text x="500" y="125" text-anchor="middle" font-size="9" fill="white">Robot</text>

<text x="500" y="165" text-anchor="middle" font-size="8" fill="black">(standstill,</text>

<text x="500" y="177" text-anchor="middle" font-size="8" fill="black">monitored)</text>

<circle cx="600" cy="120" r="16" fill="#f472b6" />
<text x="600" y="105" text-anchor="middle" font-size="9" fill="black">Operator</text>
<text x="600" y="145" text-anchor="middle" font-size="8" fill="black">loading part</text>
<path d="M 200 220 L 200 260" stroke="#1f2937" stroke-width="1" stroke-dasharray="3,2" marker-end="url(#a12)" />
<text x="200" y="280" text-anchor="middle" font-size="9" fill="black">enabling device released → immediate stop</text>
<path d="M 600 220 L 600 260" stroke="#1f2937" stroke-width="1" stroke-dasharray="3,2" marker-end="url(#a12)" />
<text x="600" y="280" text-anchor="middle" font-size="9" fill="black">operator withdraws → auto-resume</text>
</svg>

### Combined Application Decision Flow

```mermaid
flowchart TD
    A[Operator Interaction Required] --> B{Purpose of Interaction?}
    B -- Teach / Define Trajectory --> C[Engage Hand Guiding Mode]
    C --> D[Operator Activates Enabling Device]
    D --> E[Robot Follows Operator-Applied Force/Motion at Reduced Speed]
    E --> F{Enabling Device Still Engaged?}
    F -- Yes --> E
    F -- No --> G[Immediate Safety-Rated Stop]

    B -- Brief Task During Cycle e.g. Load/Inspect --> H[Detect Operator Entering Stop Zone]
    H --> I[Trigger Safety-Rated Monitored Stop]
    I --> J[Robot Holds Standstill, Position Continuously Monitored]
    J --> K{Operator Still Present in Stop Zone?}
    K -- Yes --> J
    K -- No --> L[Automatically Resume Prior Motion/Cycle]
```

### Practical Example: Selecting Between the Two Modes for a Cell Task

Consider a robotic machine-tending cell where an integrator must accommodate two distinct operator interactions: (1) periodic reprogramming of a pick point when a new part variant is introduced, and (2) a recurring task where the operator briefly reaches in every few cycles to clear a jam.

For task (1), hand guiding is the appropriate mode: the operator needs to physically demonstrate the new pick point location, and the interaction is infrequent, deliberate, and benefits from direct force-responsive control. A safety-rated monitored stop would not help here — it stops the robot but provides no mechanism for the operator to reposition it.

For task (2), safety-rated monitored stop is the more appropriate mode: the operator's need is simply to have the robot cease motion promptly and safely upon approach, perform the brief clearing task, and have the robot resume automatically without a manual restart procedure. Hand guiding would be unnecessary and slower here, since the operator has no need to direct robot motion — only to interrupt and then resume the existing automated cycle. [Inference: this task-to-mode mapping is a reasonable illustrative application of each mode's stated purpose rather than a specific case drawn from the standard's text.]

### Trade-offs and Constraints

**Key Points**

- **Hand guiding precision vs. operator fatigue:** Direct force-responsive guiding gives intuitive, high-precision control for teaching tasks but can be physically tiring for an operator over repeated or lengthy programming sessions compared to interface-based (teach-pendant) programming methods.
- **Safety-rated monitored stop throughput benefit vs. detection system dependency:** The productivity advantage of fast automatic resumption depends entirely on a reliable, safety-rated detection system correctly identifying when the operator has actually withdrawn — a detection system prone to false "clear" signals would undermine the safety basis of this mode's fast-resumption design intent.
- **Enabling device reliability vs. usability:** A hand-guiding enabling device must be sensitive enough to reliably detect release (preventing continued motion after an operator lets go) without being so sensitive that minor grip adjustments during legitimate guiding are misinterpreted as release, a tuning consideration with both safety and usability implications.
- **Mode selection granularity:** Both modes address fundamentally different interaction needs (active guidance versus safe standstill) and are not substitutes for each other or for PFL/SSM — a well-designed collaborative cell often uses several of the four collaborative modes in combination, each applied to the specific interaction pattern it is best suited for.

### Related Topics / Next Steps

- Power and Force Limiting (PFL) Techniques (contact-tolerant collaborative mode)
- Speed and Separation Monitoring (SSM) (complementary distance-based mode)
- Torque-Controlled Joint Design (sensing foundation for hand guiding)
- Category 0, Category 1, and Category 2 Stop Functions per IEC 60204-1
- Admittance and Impedance Control for Compliant Manipulation
- ISO 10218-2:2025 Annex C: Required, Conditional, and Optional Safety Functions
- Reduced-Speed Manual/Teach Mode Requirements Under ISO 10218-1:2025