## Speed and Separation Monitoring (SSM)

### Overview

Speed and Separation Monitoring (SSM) is a collaborative operation mode in which the robot maintains a continuously verified minimum protective separation distance from a human operator, dynamically adjusting its speed (including stopping entirely) as that distance changes, rather than relying on tolerated contact as in power and force limiting. SSM allows a robot to operate at higher speeds than PFL when the operator is sufficiently far away, since the robot's motion never actually contacts the human under normal operation — separation, not contact tolerance, is the safety mechanism.

### Core Operating Principle

**Key Points**

- SSM continuously monitors both the robot's speed (and by extension its stopping distance) and the actual measured or estimated separation distance between the robot and the nearest detected human, ensuring that the maintained separation always exceeds the minimum distance the robot would need to come to a complete, safety-rated stop.
- Unlike PFL, SSM permits the robot to operate at full, non-force-limited speed whenever the monitored separation distance is comfortably large, then progressively reduces speed as the operator approaches, and triggers a full stop if the operator crosses into the robot's calculated minimum stopping-distance zone.
- The protective separation distance is not a fixed value — it is dynamically computed based on the robot's current speed, its worst-case stopping performance at that speed, and the relative approach velocity between the robot and the human, since a faster-approaching human requires a larger maintained separation than a stationary or slowly moving one.

### The Protective Separation Distance Calculation

A commonly used general form for the protective separation distance combines several time-based and distance-based terms, conceptually:

$$S_p = S_h + S_r + S_s + C + Z_d + Z_r$$

where $S_h$ is the distance the human could travel toward the robot during the system's reaction time, $S_r$ is the distance the robot travels during its own reaction time before deceleration begins, $S_s$ is the robot's stopping distance once deceleration is initiated, $C$ is an intrusion/reach allowance, and $Z_d$, $Z_r$ are position uncertainty terms for the detection system and robot position respectively.

**Key Points**

- Each term in this separation distance calculation corresponds to a distinct source of latency or uncertainty in the overall safety system, meaning improving any single component (faster sensor detection, faster control-loop reaction, better position accuracy) can reduce the required separation distance and therefore allow the robot to operate closer to an operator at a given speed.
- The human approach speed term ($S_h$) is typically based on a conservative standardized assumed human walking/reaching speed rather than a measured value for the specific individual present, since real-time measurement of exact human velocity is not always reliable and a conservative fixed assumption provides a safety margin against unpredictable human motion. [Inference: this is a standard-practice generalization; exact assumed speed values are application- and standard-edition-specific.]
- This calculation directly illustrates why SSM system performance is a function of the entire detection-to-stop chain, not merely the robot's raw stopping capability — a robot with excellent braking performance but slow or noisy human-detection sensing may still require a large separation distance overall.

### Detection Technologies for SSM

| Technology | Typical Use | Key Consideration |
| --- | --- | --- |
| Safety-rated laser scanners (2D) | Fixed-zone floor-level monitoring around a cell perimeter | Cannot detect overhead reach or elevated body parts within its scan plane |
| 3D time-of-flight / depth cameras | Volumetric monitoring of the full workspace | Occlusion by robot's own structure or fixtures is a key failure mode to address |
| Safety-rated radar | Robust to lighting and dust conditions | Lower spatial resolution than optical systems |
| Capacitive/proximity skin sensors | Direct robot-surface-level proximity sensing | Detection range typically limited to near-field around the robot itself |

**Key Points**

- Many SSM implementations combine multiple sensing modalities (e.g., a perimeter laser scanner for coarse zone monitoring plus a 3D camera system for finer-grained dynamic separation calculation) since no single sensor technology reliably covers all detection scenarios (occlusion, lighting variation, overhead reach) on its own.
- Detection system latency and update rate are direct inputs into the protective separation distance calculation — a sensor with a slower refresh rate effectively increases the human approach distance term, since more time elapses between the human's actual position changing and the system becoming aware of it.
- Any detection system used for SSM in a safety-rated application must itself be safety-rated (achieving the required performance level or safety integrity level for the detection function), since an undetected or falsely-cleared human presence defeats the entire SSM safety strategy regardless of how well the separation calculation itself is designed.

### Zone-Based Implementation

**Key Points**

- A common practical implementation divides the monitored area into multiple concentric or sequential zones (e.g., an outer warning zone, an intermediate reduced-speed zone, and an inner stop zone) rather than continuously recalculating a single dynamic distance for every possible robot speed and human position combination.
- Zone-based systems trade some theoretical optimality (a continuously optimal speed-versus-distance curve) for implementation simplicity and easier validation, since a small number of discrete zones with associated fixed maximum speeds is more straightforward to test and certify than a fully continuous control law.
- Zone boundaries must still be derived from the same underlying protective separation distance principles — the boundary between the reduced-speed zone and the stop zone must correspond to the calculated minimum stopping distance at the robot's reduced-zone speed, not an arbitrary or convenient physical boundary.

### Illustration: SSM Zone Structure and Speed Profile (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">SSM Zone Structure and Speed Profile (svg_diagram)</text>
<circle cx="350" cy="180" r="140" fill="#dcfce7" stroke="#1f2937" stroke-width="1.5" />
<circle cx="350" cy="180" r="90" fill="#fef3c7" stroke="#1f2937" stroke-width="1.5" />
<circle cx="350" cy="180" r="45" fill="#fecaca" stroke="#1f2937" stroke-width="1.5" />
<circle cx="350" cy="180" r="18" fill="#3b82f6" stroke="#1f2937" stroke-width="2" />
<text x="350" y="185" text-anchor="middle" font-size="9" fill="white">Robot</text>

<text x="350" y="95" text-anchor="middle" font-size="10" fill="`#166534`">Full Speed Zone</text>

<text x="350" y="130" text-anchor="middle" font-size="10" fill="`#92400e`">Reduced Speed Zone</text>

<text x="350" y="163" text-anchor="middle" font-size="9" fill="`#991b1b`">Stop Zone</text>

<circle cx="480" cy="100" r="10" fill="#f472b6" />
<text x="480" y="80" text-anchor="middle" font-size="9" fill="black">Operator</text>
<path d="M 470 108 L 400 150" stroke="#1f2937" stroke-width="1" stroke-dasharray="3,2" marker-end="url(#a11)" />
<text x="440" y="120" text-anchor="middle" font-size="8" fill="black">approaching</text>
<line x1="30" y1="290" x2="670" y2="290" stroke="#1f2937" stroke-width="1" />
<path d="M 40 260 L 200 260 L 260 275 L 320 285 L 340 288" fill="none" stroke="#3b82f6" stroke-width="2.5" />
<text x="120" y="250" font-size="9" fill="black">robot speed</text>
<text x="350" y="300" text-anchor="middle" font-size="9" fill="black">separation distance decreasing →</text>
</svg>

### SSM Control Logic Flow

```mermaid
flowchart TD
    A[Detection System: Locate All Persons in Workspace] --> B[Compute Current Separation Distance]
    B --> C[Compute Required Protective Separation for Current Robot Speed]
    C --> D{Actual Separation >= Required Separation?}
    D -- Yes --> E[Maintain or Increase Speed Up to Zone Maximum]
    D -- No --> F{Separation Within Stop Zone Threshold?}
    F -- Yes --> G[Trigger Safety-Rated Stop, Category 0 or 1]
    F -- No --> H[Reduce Speed to Match Required Separation at New Speed]
    E --> A
    H --> A
    G --> I[Hold Stop Until Separation Restored Beyond Threshold]
    I --> A
```

### Practical Example: Comparing Required Separation at Two Speeds

Consider a robot with a system reaction time (detection latency plus control reaction) of 0.15 s and a deceleration capability of 4 m/s² once stopping begins, operating in a zone where an assumed human approach speed contributes a fixed 1.6 m/s closing-speed allowance (illustrative value, not a specific standard-mandated figure).

At an operating speed of 1.5 m/s, the robot's own stopping distance component is:

$$S_s = \frac{v^2}{2a} = \frac{1.5^2}{2 \times 4} = \frac{2.25}{8} \approx 0.28\ \text{m}$$

Combined with the reaction-time travel distance at closing speed:

$$S_r = v_{closing} \times t_{reaction} = 1.6 \times 0.15 = 0.24\ \text{m}$$

Approximate total required separation (ignoring the additional intrusion and uncertainty terms for simplicity):

$$S_p \approx S_r + S_s \approx 0.24 + 0.28 = 0.52\ \text{m}$$

If the robot instead operates at a reduced speed of 0.5 m/s:

$$S_s = \frac{0.5^2}{2 \times 4} = \frac{0.25}{8} \approx 0.031\ \text{m}$$



$$S_p \approx 0.24 + 0.031 \approx 0.27\ \text{m}$$

This illustrates the fundamental SSM trade-off directly: reducing operating speed by a factor of three reduces the required protective separation by roughly half in this simplified example, allowing the robot to work substantially closer to an operator at reduced speed than at full speed. [Inference: this calculation omits the intrusion allowance and position-uncertainty terms present in the fuller separation distance formula for simplicity of illustration; a real validated calculation must include all relevant terms per the applicable standard.]

### Trade-offs and Constraints

**Key Points**

- **Throughput vs. proximity:** SSM's core trade-off is directly visible in the practical example above — higher permitted operating speed requires greater separation distance, meaning a cell designed for maximum robot throughput will require operators to remain further away, and vice versa.
- **Sensing cost and complexity vs. reduced separation margin:** Investing in lower-latency, higher-accuracy detection systems reduces the reaction-time and uncertainty terms in the separation calculation, allowing tighter operation, but adds sensor cost, integration complexity, and its own safety-rating validation burden.
- **Zone-based simplicity vs. continuous optimality:** Discrete zone-based SSM implementations are easier to validate and certify but generally leave some performance on the table compared to a fully continuous speed-versus-distance control law, since zone boundaries must be set conservatively enough to cover the worst case within each zone.
- **False detection vs. missed detection:** Detection systems tuned to avoid false positives (unnecessary slowdowns from spurious detections, which hurt throughput) must not simultaneously increase the risk of missed detections (failing to detect a real human presence), a tuning trade-off that has direct safety implications distinct from the geometric separation calculation itself.

### Related Topics / Next Steps

- Power and Force Limiting (PFL) Techniques (complementary collaborative mode)
- ISO 10218-2:2025 Annex C: Required, Conditional, and Optional Safety Functions
- Safety-Rated Category 0 and Category 1 Stop Performance
- 3D Depth Sensing and Occlusion Handling for Workspace Monitoring
- Control Barrier Function Approaches to Dynamic Separation Maintenance
- Performance Level Determination for Safety-Rated Detection Systems
- Hand Guiding and Safety-Rated Monitored Stop as Additional Collaborative Modes