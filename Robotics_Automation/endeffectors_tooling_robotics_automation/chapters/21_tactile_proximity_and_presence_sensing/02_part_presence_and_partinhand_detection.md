## Part Presence and Part-in-Hand Detection


### Overview

**Part presence detection** determines whether a workpiece is at a location the robot cares about: in a feeder, on a fixture, or in the gripper. **Part-in-hand detection** is the gripper-side special case. It answers whether the gripper is holding a part, the right part, and in an acceptable pose, at each stage of pick, transport, and place.

A controller cannot infer this from the gripper command alone. A close command that completes does not prove a part was captured, and a part that was captured at the start of a move may not be present at the end. Part-in-hand detection therefore runs as a state estimate across the whole handling cycle, not as a single check.

**Key Points**

- Detection answers several distinct questions: is a part present, is it the right part, is it seated in the correct pose, and is it still held. Each question may need a different sensor.
- Sensing methods fall into direct sensing (a sensor responds to the part itself) and indirect sensing (inferring the part from gripper behavior such as jaw width, motor effort, or vacuum level).
- Indirect methods are cheap and need no extra hardware, but they can be fooled. Direct methods add hardware and integration effort but give independent evidence.
- Combining two independent sources (sensor fusion) removes most single-sensor failure modes. A common pairing is jaw width plus a presence sensor, or vacuum level plus a proximity sensor.
- Every check has a **false-accept** rate (reporting a part that is absent) and a **false-reject** rate (missing a part that is present). Thresholds trade one against the other, and the cost of each error type should set the trade-off.
- Detection is only useful if the controller has a defined reaction: retry, alarm, reject, or stop.
- Presence sensors used for process confirmation are typically not safety-rated.

### Detection Questions and Checkpoints

A handling cycle passes through several states, and each has its own detection question.

| Cycle stage | Question | Typical evidence |
| --- | --- | --- |
| Before pick | Is a part at the pick location? | Proximity or vision sensor at the feeder, fixture, or bin |
| Grasp closing | Did the fingers or cup contact something? | Jaw stall, motor effort rise, vacuum level change |
| Grasp settled | Is the held object the correct part? | Jaw width window, vacuum level, weight, vision |
| Lift and transport | Is the part still held? | Continuous width, vacuum, or force monitoring |
| Approach to place | Is the part in the expected pose? | Vision, tactile, or force/torque signature |
| Release | Did the part leave the gripper? | Width change, vacuum drop, weight change |
| After release | Is the gripper empty before the next pick? | Presence sensor, jaw width, weight |

The last row is often forgotten. A part stuck to a vacuum cup or between fingers after release can cause a double pick or a crash on the next cycle.

### Sensing Methods

| Method | Type | What it responds to | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Jaw position and width | Indirect | Finger opening at settle | No added hardware on most electric grippers | Cannot tell parts of equal width apart, blind to slip along the fingers |
| Motor current or grip effort | Indirect | Force needed to hold position | Available on electric grippers | Friction and temperature change the baseline |
| Vacuum level or flow | Indirect | Air leakage through the cup | Cheap, fast, standard for suction | Leaky or porous parts blur the signal |
| Inductive proximity | Direct | Metal in the sensing zone | Rugged, insensitive to dirt and oil | Metals only, short range |
| Capacitive proximity | Direct | Change in dielectric near the face | Detects many materials, including plastics and liquids | Sensitive to contamination and humidity, needs tuning |
| Optical through-beam | Direct | Beam interruption | Long range, precise, fast | Needs both emitter and receiver alignment |
| Optical retro-reflective or diffuse | Direct | Reflection from the part surface | Single-sided mounting | Surface color, gloss, and transparency affect the result |
| Background-suppression optical | Direct | Reflection within a set distance window | Ignores the background behind the part | Still affected by surface finish |
| Ultrasonic | Direct | Echo from the part | Works on transparent and irregular parts | Larger sensor, slower response, minimum range |
| Time-of-flight distance | Direct | Distance to the nearest surface | Gives a distance value, not just on/off | Reflective and dark surfaces can bias the result |
| Tactile array or skin | Direct | Contact pressure distribution | Reports contact area and location | Cost, wear, integration effort |
| Force/torque or load cell | Direct | Weight and contact forces | Detects mass, so distinguishes similar-looking parts | Needs gravity compensation, sensitive to motion |
| Vision (camera on or near the gripper) | Direct | Image of the part and fingers | Reports presence, identity, and pose | Lighting, occlusion, and processing latency |
| RFID or barcode reader | Direct | Identity tag on part or carrier | Confirms identity, not just presence | Tag needed, read range and orientation limits |

Ranges, response times, and accuracies vary widely between products, so consult the datasheet.

### Part-in-Hand Detection by Gripper Type

#### Parallel and angular fingers

The main indirect signal is **jaw width at settle**, compared with a window around the expected part width $w_p$ with tolerance $\delta$:

$$w_p - \delta \le w_{meas} \le w_p + \delta$$

Width alone cannot see a part that slips along the finger surfaces without changing jaw spacing, a part gripped in the wrong orientation that presents a similar width, or two different parts with equal width along the grasp axis. Add a second source (motor effort, a fingertip presence sensor, or vision) where these matter.

Direct presence sensing on fingers usually uses a small optical or capacitive sensor in the finger or palm looking at the space between the jaws, or a through-beam across the jaw gap.

#### Vacuum grippers

Vacuum is the most informative indirect signal in suction handling. A cup pressed against a sealing surface pulls the pressure down toward the pump's limit. An open cup with no part stays near ambient. With absolute pressure $p$ and ambient $p_{atm}$, the vacuum level is:

$$p_{vac} = p_{atm} - p$$

The controller compares $p_{vac}$ against two thresholds, a **presence threshold** $p_{on}$ (part sealed) and a lower **release threshold** $p_{off}$, with hysteresis between them. The holding force on a sealed cup of area $A$ is approximately:

$$F_{hold} \approx p_{vac}\,A$$

**Example**

A 30 mm diameter cup holds a part at a vacuum level of 60 kPa:

- Area: $A = \pi (0.015)^2 \approx 7.07\times10^{-4}\ \mathrm{m^2}$.
- Holding force: $F_{hold} \approx 60{,}000 \times 7.07\times10^{-4} \approx 42.4\ \mathrm{N}$.
- For a 1 kg part ($9.81\ \mathrm{N}$) with a required safety factor of 2 against acceleration and orientation, the requirement is about $19.6\ \mathrm{N}$, so one cup with the sealed vacuum above holds it with margin. The margin shrinks if the seal is partial.

**Output**

A vacuum reading that reaches the presence threshold indicates a seal. It does not prove the holding force is adequate, because a partial seal can show a moderate vacuum level with high leakage. Monitoring the **time to reach threshold** and the **decay rate** after the pump stops adds information about leakage.

Vacuum signals are affected by:

- Porous, rough, or textured parts that leak.
- Pump and ejector performance, which vary with supply pressure.
- Multiple cups on one line, where one sealed cup can mask an unsealed one. Separate sensing per cup or per zone prevents this.
- Hose volume, which slows the response and blurs fast events.

#### Magnetic grippers

Magnetic grippers hold ferrous parts by field. Presence can be sensed by a proximity or Hall sensor at the face, or by the change in the magnet's reluctance or electromagnet current. Parts stacked in layers can produce a double pick, so combine presence with a weight or thickness check where sheets are handled.

#### Needle, adhesive, and specialty grippers

Needle and adhesive grippers rely on mechanical or surface adhesion with little indirect signal. Direct sensors (optical, capacitive, or load) are typically needed.

### Detection Logic

Robust detection uses **windows** and **debounce** rather than a single instantaneous reading.

#### Debounced state machine

A signal $s_k$ is compared to on and off thresholds with hysteresis. The state changes only after the condition persists for $n$ consecutive samples:

- Enter "part present" when $s_k > T_{on}$ for $n_{on}$ samples.
- Leave "part present" when $s_k < T_{off}$ for $n_{off}$ samples, with $T_{off} < T_{on}$.

The delay added by debouncing is $(n-1)\Delta t$, which must fit within the cycle time and within the time available to react during transport.

#### Time-windowed evaluation

Evaluate the signal at defined points in the cycle rather than continuously, because the expected value changes with the state. For example, a vacuum reading is expected to be near ambient before contact, rising during the grasp, and steady during transport.

#### Two-of-two and two-of-three voting

Combining independent sources reduces errors.

| Rule | Effect | Use when |
| --- | --- | --- |
| All sources must agree part is present | Lowers false accepts, raises false rejects | A false accept is costly (a dropped part damages equipment) |
| Any source reporting part present is enough | Lowers false rejects, raises false accepts | A false reject is costly (stopping the line for nothing) |
| Majority of three | Balances both | Three independent sources are available |

If the false-accept probabilities of two independent sources are $P_1$ and $P_2$, requiring both to agree gives about $P_1 P_2$. The independence assumption is often optimistic, since sources may share a common cause such as a shifted part, so [Inference] measure the combined rate rather than trusting the product.

#### Signal windows and expected values

For each part, define the expected signal range for a good hold, and store it with the part recipe.

| Signal | Typical window definition |
| --- | --- |
| Jaw width | Nominal width $\pm$ a tolerance that covers part variation and repeatability |
| Vacuum level | Above $p_{on}$ within a time limit, held within a band during transport |
| Grip effort | Within a band at the settle position, at the commanded force |
| Weight | Nominal mass $\pm$ a tolerance covering part variation and sensor noise |
| Proximity | Active at the gripper's part location, inactive when empty |

Set windows from measured distributions of good parts and known-bad cases, not from nominal drawing values alone.

### Weight-Based Verification

A force/torque or load-cell reading gives the part's mass, which separates parts that look alike or are the wrong count (two sheets instead of one). With the gripper stationary and the tool orientation known, the mass estimate from the measured vertical force is:

$$m_{part} = \frac{F_{z,loaded} - F_{z,empty}}{g}$$

where $F_{z,empty}$ is the reading with the empty gripper in the same orientation (the gravity and bias baseline) and $g = 9.81\ \mathrm{m/s^2}$. For a moving robot, the reading includes inertial terms, so measure while stationary or compensate with the acceleration:

$$F_{z,meas} = m_{part}\,(g + a_z) + F_{z,empty}$$

**Example**

An empty gripper reads $F_z = 12.30\ \mathrm{N}$ and the loaded gripper reads $F_z = 15.20\ \mathrm{N}$ with the same orientation (sign convention: the load pulls in the positive reading direction):

- Difference: $15.20 - 12.30 = 2.90\ \mathrm{N}$.
- Mass: $2.90 / 9.81 \approx 0.296\ \mathrm{kg}$.
- If the nominal part mass is $0.300\ \mathrm{kg}$ with tolerance $\pm0.015\ \mathrm{kg}$, then $0.296\ \mathrm{kg}$ falls inside the window.

**Output**

The part is accepted as the right mass. A doubled part of about $0.6\ \mathrm{kg}$ would be rejected. The method needs a stable baseline, so re-zero the sensor per session and re-identify the gripper's own weight after any finger or tool change. Sensor noise, temperature drift, and cable strain limit the smallest mass difference that can be resolved.

### Presence Checks at Pick and Place Locations

Part-in-hand detection is one half of the picture. The other half is confirming the part is at the source or destination.

- **Pick source.** Check that a part is available before moving, since an empty pick wastes a cycle and can cause repeated failed attempts. Sensors include optical or capacitive proximity at the feeder, a vision check of the bin, or a level sensor.
- **Fixture seating.** After placement, confirm the part is seated flat and fully located. Sensors include a proximity or contact switch at the seat, an air-gap (back-pressure) sensor that detects the small gap under an unseated part, or a force signature during insertion.
- **Empty check.** Confirm that a destination or gripper is empty before the next cycle to prevent double loading.
- **Count and stack detection.** For sheets, layers, or stacked parts, use a thickness check, weight check, or ultrasonic double-sheet sensor.

An **air-gap sensor** supplies a small regulated air flow through a port in the fixture seat. If a part covers the port, the back pressure rises. If the part is missing or tilted, the flow escapes and the pressure stays low. It is tolerant of dirt and needs no electrical sensing element at the part.

### Sensor Selection Considerations

| Factor | Considerations |
| --- | --- |
| Part material | Metal favors inductive sensing. Plastics, glass, and liquids favor capacitive, ultrasonic, or optical methods. |
| Part surface | Glossy, dark, or transparent surfaces disturb optical sensing. Textured or porous surfaces disturb vacuum sensing. |
| Part size and tolerance | Small parts need small sensing zones and fine resolution. |
| Mounting space | Fingers and compact grippers may leave room only for a miniature sensor. |
| Response time | Fast cycles need short debounce and low latency. |
| Environment | Coolant, oil, dust, washdown, temperature, and electromagnetic fields affect sensor choice and protection rating. |
| Wiring | Every wire passing to a moving tool is a reliability risk, so consider IO-Link or a fieldbus gripper that consolidates signals. |
| Sensor output | A switch gives on/off. An analog or IO-Link sensor gives a value that supports windowing and diagnostics. |
| Tool changes | Sensors on quick-change fingers need a connection method that survives repeated changes. |

### Reaction Strategies

Each detection outcome should map to a defined action.

| Detected condition | Typical reaction |
| --- | --- |
| No part at pick source | Wait, request refill, skip the cycle, or alarm after a retry limit |
| Missed grasp (no part in hand after close) | Retry the pick with a limit on attempts, then alarm |
| Wrong part or size | Reject to a scrap position, alarm, or request operator action |
| Part lost during transport | Stop motion in a controlled way, alarm, and mark the location for recovery |
| Part still in hand after release | Retry the release, then alarm, and do not start the next pick |
| Part not seated at destination | Retry placement with a search or force strategy, then reject |
| Sensor fault or invalid signal | Treat as "part state unknown", stop and require operator confirmation |

The reaction should avoid creating a hazard. Stopping abruptly with a heavy part in hand can throw or drop it, so where the risk is significant, use a controlled stop and a gripper that holds the part on power or air loss.

```mermaid
flowchart TD
    A[Start cycle] --> B{Part at pick source?}
    B -->|No| C[Wait, refill, or skip]
    B -->|Yes| D[Close gripper]
    D --> E{Part in hand and correct?}
    E -->|No: missed grasp| F{Retry limit reached?}
    F -->|No| D
    F -->|Yes| G[Alarm]
    E -->|No: wrong part| H[Reject to scrap]
    E -->|Yes| I[Lift and transport]
    I --> J{Still held during transport?}
    J -->|No| K[Controlled stop and alarm]
    J -->|Yes| L[Place at destination]
    L --> M[Open gripper]
    M --> N{Gripper empty and part seated?}
    N -->|No| O[Retry release or placement, then alarm]
    N -->|Yes| A
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="100%" role="img" aria-label="Part-in-hand sensing sources and fusion">
<title>Part-in-Hand Sensing Sources and Fusion (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111">Part-in-Hand Sensing Sources and Fusion (svg_diagram)</text>
<rect x="30" y="50" width="170" height="44" rx="6" fill="#eef" stroke="#333" />
<text x="115" y="77" text-anchor="middle" font-family="sans-serif" font-size="12">Jaw width window</text>
<rect x="30" y="110" width="170" height="44" rx="6" fill="#eef" stroke="#333" />
<text x="115" y="137" text-anchor="middle" font-family="sans-serif" font-size="12">Vacuum level and decay</text>
<rect x="30" y="170" width="170" height="44" rx="6" fill="#efe" stroke="#333" />
<text x="115" y="197" text-anchor="middle" font-family="sans-serif" font-size="12">Proximity or optical sensor</text>
<rect x="30" y="230" width="170" height="44" rx="6" fill="#efe" stroke="#333" />
<text x="115" y="257" text-anchor="middle" font-family="sans-serif" font-size="12">Weight or force reading</text>
<rect x="300" y="110" width="170" height="90" rx="8" fill="#ffe" stroke="#333" />
<text x="385" y="145" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold">Fusion logic</text>
<text x="385" y="165" text-anchor="middle" font-family="sans-serif" font-size="11">debounce, windows, voting</text>
<rect x="570" y="65" width="160" height="44" rx="6" fill="#dfd" stroke="#333" />
<text x="650" y="92" text-anchor="middle" font-family="sans-serif" font-size="12">Part held, correct</text>
<rect x="570" y="140" width="160" height="44" rx="6" fill="#fdd" stroke="#333" />
<text x="650" y="167" text-anchor="middle" font-family="sans-serif" font-size="12">Part missing or lost</text>
<rect x="570" y="215" width="160" height="44" rx="6" fill="#fed" stroke="#333" />
<text x="650" y="242" text-anchor="middle" font-family="sans-serif" font-size="12">Wrong part or unknown</text>
<line x1="200" y1="72" x2="300" y2="140" stroke="#333" stroke-width="1.5" marker-end="url(#arrP)" />
<line x1="200" y1="132" x2="300" y2="150" stroke="#333" stroke-width="1.5" marker-end="url(#arrP)" />
<line x1="200" y1="192" x2="300" y2="165" stroke="#333" stroke-width="1.5" marker-end="url(#arrP)" />
<line x1="200" y1="252" x2="300" y2="178" stroke="#333" stroke-width="1.5" marker-end="url(#arrP)" />
<line x1="470" y1="140" x2="570" y2="87" stroke="#333" stroke-width="1.5" marker-end="url(#arrP)" />
<line x1="470" y1="155" x2="570" y2="162" stroke="#333" stroke-width="1.5" marker-end="url(#arrP)" />
<line x1="470" y1="170" x2="570" y2="237" stroke="#333" stroke-width="1.5" marker-end="url(#arrP)" />
</svg>

### Implementation Example

The following Python sketch fuses jaw width, vacuum level, a presence input, and a weight estimate into a single part-in-hand state with debounce and hysteresis. It is illustrative and needs adaptation to a specific gripper and controller. Each source is optional, and the fusion rule (`require_all`) selects between the strict and permissive voting modes described above.

```python
from dataclasses import dataclass
from typing import Optional


@dataclass
class PartRecipe:
    width_nom: Optional[float] = None    # mm
    width_tol: float = 0.5               # mm
    vac_on: Optional[float] = None       # kPa, presence threshold
    vac_off: Optional[float] = None      # kPa, release threshold (< vac_on)
    mass_nom: Optional[float] = None     # kg
    mass_tol: float = 0.015              # kg


class Debounce:
    """Two-threshold flag that changes state only after persistent samples."""

    def __init__(self, n_on=3, n_off=5):
        self.n_on, self.n_off = n_on, n_off
        self.state = False
        self._c = 0

    def update(self, want_on, want_off):
        if not self.state:
            self._c = self._c + 1 if want_on else 0
            if self._c >= self.n_on:
                self.state, self._c = True, 0
        else:
            self._c = self._c + 1 if want_off else 0
            if self._c >= self.n_off:
                self.state, self._c = False, 0
        return self.state


class PartInHand:
    """Fuses optional evidence sources into a held / not-held / wrong-part state.

    Sources left as None in an update call are ignored. If no source is
    available, the state is reported as 'unknown' instead of guessing."""

    def __init__(self, recipe, require_all=True, closed_width=0.0,
                 closed_margin=0.3):
        self.r = recipe
        self.require_all = require_all
        self.closed_width = closed_width
        self.closed_margin = closed_margin
        self.vac_flag = Debounce(3, 5)
        self.prox_flag = Debounce(2, 3)

    def _width_vote(self, width):
        if width is None or self.r.width_nom is None:
            return None
        if width <= self.closed_width + self.closed_margin:
            return False                                  # jaws closed on nothing
        return abs(width - self.r.width_nom) <= self.r.width_tol

    def _vacuum_vote(self, vac_kpa):
        if vac_kpa is None or self.r.vac_on is None:
            return None
        off = self.r.vac_off if self.r.vac_off is not None else self.r.vac_on * 0.8
        return self.vac_flag.update(vac_kpa > self.r.vac_on, vac_kpa < off)

    def _prox_vote(self, prox):
        if prox is None:
            return None
        return self.prox_flag.update(bool(prox), not prox)

    def _mass_vote(self, mass):
        if mass is None or self.r.mass_nom is None:
            return None
        return abs(mass - self.r.mass_nom) <= self.r.mass_tol

    def update(self, width=None, vac_kpa=None, prox=None, mass=None):
        votes = [self._width_vote(width), self._vacuum_vote(vac_kpa),
                 self._prox_vote(prox), self._mass_vote(mass)]
        votes = [v for v in votes if v is not None]
        if not votes:
            return "unknown"

        # 'wrong_part' needs positive evidence of a part with the wrong signature
        mass_v, width_v = self._mass_vote(mass), self._width_vote(width)
        occupied = (prox is not None and bool(prox)) or \
                   (vac_kpa is not None and self.r.vac_on is not None
                    and vac_kpa > self.r.vac_on)

        agree = all(votes) if self.require_all else any(votes)
        if agree:
            return "held"
        if occupied and (mass_v is False or width_v is False):
            return "wrong_part"
        return "not_held"
```

**Output**

`update` returns `"held"` when the required sources agree that the correct part is present, `"wrong_part"` when a presence source sees something but the width or mass signature does not match the recipe, `"not_held"` otherwise, and `"unknown"` when no evidence source was supplied. Because vacuum and proximity votes pass through a debounce, they need repeated calls at the control rate before they change state. Call `update` at defined checkpoints (after settle, during transport, after release) and compare against the state expected at that stage. Thresholds, tolerances, and debounce counts are starting values that must be tuned to the sensors and parts in the application.

### Testing and Validation

1. **Known-good and known-bad sets.** Run many cycles with good parts, missing parts, wrong parts, damaged parts, and misoriented parts, and record how each is classified.
2. **False-accept and false-reject rates.** Count each error type separately, because their costs differ. Use enough cycles to cover the target error rate, since detecting a rate of $10^{-3}$ needs on the order of thousands of trials.
3. **Boundary tests.** Test parts at the edges of tolerance, since windows fail at boundaries first.
4. **Disturbance tests.** Vary speed, acceleration, orientation, temperature, supply pressure, and contamination.
5. **Slip and drop tests.** Deliberately reduce grip force or remove a part mid-transport, and verify that detection and reaction occur in time.
6. **Fault injection.** Disconnect a sensor, short a signal, and drop air pressure, confirming that the system reaches a defined safe state and does not report "held" by default.
7. **Latency measurement.** Measure the time from the physical event to the controller's decision, and compare it with the stopping distance required.
8. **Long-run monitoring.** Log signal values per cycle and watch for trends caused by wear, dirt, or drift.

| Metric | Definition |
| --- | --- |
| False-accept rate | Fraction of empty or wrong-part cycles reported as "held" |
| False-reject rate | Fraction of good cycles reported as not held |
| Detection latency | Time from the physical event to the detected state |
| Diagnostic coverage | Fraction of sensor faults that the system detects |

### Common Problems and Troubleshooting

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Part reported present when absent | Sensor sees the background, fingers, or a residue on the face | Use background suppression, adjust sensing range, clean the sensor, mask the gripper's own surfaces |
| Part reported absent when present | Dark, transparent, or glossy surface for optical sensing, or sensor out of range | Change sensing principle, adjust sensitivity, reposition |
| Vacuum shows presence but part drops | Partial seal with high leakage, or hold force below need | Monitor decay and time-to-threshold, add cups, raise vacuum, use a seal check |
| One cup hides another's failure | Cups on a shared vacuum line | Add per-cup sensing or separate vacuum zones |
| Width classification flickers | Compliant part, noise, or window too tight | Widen the window, filter, or measure at a defined force |
| Good parts rejected by weight | Baseline drift, motion during measurement, wrong compensation | Re-zero, measure while stationary, re-identify tool weight |
| Double pick not detected | Width or vacuum signal identical for one or two parts | Add a weight, thickness, or ultrasonic double-sheet check |
| Detection works on the bench but not in production | Different lighting, contamination, vibration, or part variation | Test under production conditions with real parts |
| Sporadic false alarms during fast moves | Vibration or inertial effects on the signal | Add debounce, gate checks to steady phases, compensate acceleration |
| Sensor signal lost intermittently | Cable fatigue on the moving tool | Use flex-rated cable, strain relief, or a digital link with diagnostics |
| Part remains after release and causes a crash | No empty check after release | Add a post-release empty verification and a reaction |
| Sensors misbehave after a tool change | Wrong recipe or calibration loaded | Bind recipes and calibration to the tool and finger identity |

### Safety Considerations

- Presence and part-in-hand signals used for process confirmation are typically not safety-rated. Where a dropped or unexpectedly released part creates a hazard, address it in the application's risk assessment and use components and circuits suited to the required performance level.
- Power or air loss can release a part. Grippers can be spring-loaded or self-holding to retain parts on power loss, and vacuum systems can include check valves or accumulators. Sensing logic should reflect the state after such a loss.
- Treat "state unknown" as a stop-worthy condition rather than defaulting to "held" or "empty".
- Pinch, crush, and projectile hazards remain even with correct sensing. Follow the applicable standards and manufacturer instructions, and verify current editions of standards such as ISO 10218, ISO/TS 15066, and ISO 11593 for the application.

### Design Guidelines

1. Define which questions the cell must answer (present, correct, seated, still held, released) before selecting sensors.
2. Match each question to independent evidence, and combine at least two sources where a wrong decision is costly.
3. Check the state at defined points in the cycle, including an empty check after release.
4. Set windows and thresholds from measured distributions of good and bad parts, and apply hysteresis and debounce.
5. Choose the voting rule by the relative cost of false accepts and false rejects.
6. Define a reaction for every outcome, including sensor fault, and make the default state on uncertainty a safe one.
7. Store recipes and calibrations with the part and tool, and reload them on every change.
8. Prefer interfaces that carry diagnostics, and limit wires on moving tools.
9. Validate with real parts, real disturbances, and fault injection under production conditions.
10. Log per-cycle signal values to detect wear, contamination, and drift before failures occur.

**Conclusion**

Part presence and part-in-hand detection combine direct sensors, indirect gripper signals, and cycle-aware logic into a state estimate that tracks the part through pick, transport, place, and release. Jaw width, vacuum level, motor effort, proximity, weight, and vision each cover different failure modes, and no single source covers all of them. Windows, hysteresis, debounce, and voting turn noisy signals into reliable decisions, while a defined reaction for every outcome keeps a detected fault from becoming a crash or a dropped part. Presence checks should also cover the pick source, the placement seat, and the empty gripper, since many failures begin outside the grasp itself.

**Related Topics**

- Gripper position and stroke sensors
- Vacuum gripper sensing, leak detection, and seal monitoring
- Tactile sensing and slip detection
- Inductive, capacitive, and optical proximity sensor principles
- Force/torque-based weight and payload verification
- Vision-based grasp verification and pose checking
- IO-Link and fieldbus integration for end-effectors
- Gripper safety and end-effector standards (ISO 10218, ISO/TS 15066, ISO 11593)