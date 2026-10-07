## Milking and Livestock Handling Tools


### Scope and Definitions

This topic covers the end-effectors, tooling, and supporting sensors that physically interact with dairy animals and other livestock: teat cups, robotic attach arms, teat-preparation and dipping tools, in-line milk sensors, restraint and sorting devices, and species-specific handling tools such as egg grippers and in-ovo injection heads.

Key terms used throughout:

- **Automatic Milking System (AMS):** A voluntary-milking installation in which a robot arm attaches teat cups without a human operator. The cow chooses when to visit.
- **Teat cup assembly:** The unit placed on a teat, consisting of a rigid shell, a flexible liner, and a short milk tube and short pulse tube leading to the claw.
- **Claw (cluster):** The manifold that collects milk from four teat cups and passes it to the long milk tube.
- **Pulsation:** The cyclic alternation of vacuum and atmospheric pressure in the chamber between shell and liner, which opens and collapses the liner around the teat.
- **Parlor:** A fixed milking station (herringbone, parallel, or rotary) where milking units are attached manually or by robot.

**Key Points**

- A milking end-effector is a food-contact, animal-contact, wet-environment tool that must be hygienic, compliant, quiet, and fail-safe.
- Milking quality is governed by vacuum, pulsation, and timing, so tooling design and control cannot be separated.
- Livestock handling tooling is dominated by passive restraint, routing, and measurement devices. Active robotic manipulation of the animal itself is rare.

### System Architecture

A milking installation has four cooperating subsystems.

1. **Vacuum and pulsation plant:** Vacuum pump, regulator, reserve tank, pulsators, and distribution lines.
2. **Milking unit:** Teat cups, claw, milk tubes, and automatic cluster remover.
3. **Manipulation layer (robotic systems only):** Arm, gripper or cup-magazine, teat-detection sensors, and spray or brush tools.
4. **Data layer:** Animal identification, per-cow teat positions, milk meters, and herd-management software.

```mermaid
flowchart TD
    A["Cow enters milking box"] --> B["RFID identification"]
    B --> C{"Milking permitted?"}
    C -- "No" --> X["Gate routes cow out"]
    C -- "Yes" --> D["Teat cleaning and stimulation"]
    D --> E["Teat detection with 3D or laser sensing"]
    E --> F{"All teats located?"}
    F -- "No, retry limited" --> E
    F -- "Retries exhausted" --> Y["Skip teat and flag for attendant"]
    F -- "Yes" --> G["Attach teat cups"]
    G --> H["Milking with flow and quality monitoring"]
    H --> I["Flow below threshold: remove cluster"]
    I --> J["Post-milking teat dip spray"]
    J --> K["Exit gate and cup flush"]
    Y --> H
```

### Teat Cup Assembly and Pulsation

#### Construction

The teat cup is the primary animal-contact tool. Its parts are:

- **Shell:** Usually stainless steel (grade 304 or 316) or food-grade polymer. It provides the rigid outer wall and contains the pulsation chamber.
- **Liner:** A flexible sleeve of silicone or rubber (nitrile, EPDM, or blends) that contacts the teat. Mouthpiece geometry, barrel shape (round or triangular), and wall thickness affect teat-end comfort and milking speed.
- **Short milk tube:** Carries milk from the liner to the claw.
- **Short pulse tube:** Connects the pulsation chamber to the claw's pulsation line.

Liner service life is manufacturer-specific and is usually stated as a number of milkings. Silicone liners generally outlast rubber ones, but actual replacement intervals depend on the product and should follow the manufacturer's specification.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 360" width="620" height="360" role="img">
<title>Teat Cup Cross-Section (svg_diagram)</title>
<rect x="0" y="0" width="620" height="360" fill="#ffffff" />
<text x="310" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold">Teat Cup Cross-Section (svg_diagram)</text>
<rect x="190" y="70" width="180" height="230" rx="10" fill="#cfe8ff" stroke="#333333" stroke-width="3" />
<path d="M240 73 L320 73 L320 240 L290 282 L270 282 L240 240 Z" fill="#ffffff" />
<polyline points="240,73 240,240 270,282" fill="none" stroke="#444444" stroke-width="6" />
<polyline points="320,73 320,240 290,282" fill="none" stroke="#444444" stroke-width="6" />
<path d="M262 73 L262 170 Q262 192 280 192 Q298 192 298 170 L298 73 Z" fill="#f3c9a8" stroke="#8a5a3c" stroke-width="2" />
<rect x="270" y="282" width="20" height="58" fill="#bbbbbb" stroke="#333333" stroke-width="2" />
<rect x="370" y="250" width="30" height="14" fill="#bbbbbb" stroke="#333333" stroke-width="2" />
<g stroke="#666666" stroke-width="1" fill="none">
<line x1="150" y1="106" x2="192" y2="106" />
<line x1="150" y1="190" x2="215" y2="190" />
<line x1="403" y1="100" x2="298" y2="100" />
<line x1="403" y1="150" x2="322" y2="150" />
<line x1="403" y1="215" x2="300" y2="215" />
<line x1="296" y1="318" x2="292" y2="318" />
</g>
<g font-family="sans-serif" font-size="12" fill="#222222">
<text x="10" y="110">Shell (stainless steel)</text>
<text x="10" y="194">Pulsation chamber</text>
<text x="10" y="210">(alternating vacuum / air)</text>
<text x="408" y="104">Teat (enters from above)</text>
<text x="408" y="154">Liner (flexible sleeve)</text>
<text x="408" y="219">Bore: constant milking vacuum</text>
<text x="408" y="268">Pulsation port</text>
<text x="300" y="322">Short milk tube to claw</text>
</g>
</svg>

#### Pulsation Phases and Timing

One pulsation cycle has four phases:

- **a:** Liner opening, as the pulsation chamber is evacuated.
- **b:** Liner open, so milk flows.
- **c:** Liner closing, as air is admitted to the chamber.
- **d:** Liner closed, the rest or massage phase that restores circulation at the teat end.

The cycle time depends on the pulsation rate $f$ in cycles per minute:

$$T = \frac{60\,000}{f}\ \text{ms}$$

The pulsation ratio is the share of the cycle spent in the opening and open phases:

$$r = \frac{a + b}{T} \times 100\%$$

Commonly used ranges are about 50 to 65 cycles per minute and ratios from 60:40 to 65:35. These are typical figures and vary by manufacturer and regional guidance.

**Example**

A pulsator is set to 60 cycles per minute at a 60:40 ratio, with $a = 150$ ms and $c = 100$ ms. The code derives the remaining phase durations.

```python
def pulsation_timing(rate_cpm: float, ratio_pct: float, a_ms: float, c_ms: float) -> dict:
    cycle_ms = 60_000.0 / rate_cpm
    open_ms = cycle_ms * ratio_pct / 100.0   # phases a + b
    rest_ms = cycle_ms - open_ms             # phases c + d
    b_ms = open_ms - a_ms
    d_ms = rest_ms - c_ms
    if b_ms < 0 or d_ms < 0:
        raise ValueError("Phase a or c is too long for this rate and ratio")
    return {
        "cycle_ms": cycle_ms,
        "a_ms": a_ms,
        "b_ms": b_ms,
        "c_ms": c_ms,
        "d_ms": d_ms,
        "b_pct": b_ms / cycle_ms * 100.0,
        "d_pct": d_ms / cycle_ms * 100.0,
    }

print(pulsation_timing(60, 60, 150, 100))
```

**Output**



```
{'cycle_ms': 1000.0, 'a_ms': 150.0, 'b_ms': 450.0, 'c_ms': 100.0, 'd_ms': 300.0, 'b_pct': 45.0, 'd_pct': 30.0}
```

#### Vacuum Levels

Regulated system vacuum is commonly around 40 to 50 kPa. The vacuum actually seen at the claw during peak milk flow is lower because of flow-related drops. A frequently cited guideline is roughly 32 to 42 kPa, but recommended values vary by liner design, installation type, and regional standards, so verify against the manufacturer's and national guidance. Excessive vacuum fluctuation at the teat end is associated with teat tissue stress and liner slips. Tooling must therefore maintain adequate vacuum reserve and keep air admission controlled.

### Robotic Milking End-Effectors

#### Manipulator and Tool Head

AMS manufacturers use different arm kinematics and approach directions (from the rear, between the hind legs, or from the side). The common design constraints are the same:

- **Limited workspace:** The arm works in a narrow space beneath the udder, so it is usually compact and often only 3 to 5 degrees of freedom.
- **Compliance:** Cows move, shift weight, and kick. Compliant joints, spring-loaded or pneumatic elements, and quick-release or retract behavior limit the forces transmitted to the animal and the arm.
- **Actuation:** Pneumatic, hydraulic, and electric drives are all used. Pneumatics are common because of washdown tolerance and inherent compliance. Electric drives give finer positioning. [Inference] Many systems combine them.
- **Cup handling:** Depending on the design, cups are held by a mechanical clamp, magnetic coupling, or a docking mechanism in a magazine. They are picked one at a time or presented together. The vendor determines the specific method.

#### Teat Detection Sensing

The robot must locate each teat's tip in three dimensions before attaching. Sensor families in use include:

- **Laser line scanners or triangulation sensors.**
- **Time-of-flight (ToF) 3D cameras**, which produce depth images of the udder region.
- **Structured-light and stereo vision**, which are used less often in the barn, where lighting and dirt are difficult.
- **Ultrasonic or capacitive sensors** for proximity confirmation.

A common design pattern stores each cow's previous teat coordinates in the herd database and uses them as a prior. The sensor then searches a bounded window around the expected position instead of scanning the whole region. This shortens attach time and reduces failures when a teat is partially occluded.

Learning-based detectors (object detection or segmentation on depth or intensity images) are an active area of development. [Unverified] Specific commercial systems differ in how much they rely on learned models versus geometric methods.

#### Gripper Force Sizing

**Example**

A teat cup with a mass of $m = 0.4$ kg is held by a two-finger gripper with a friction coefficient $\mu = 0.4$. The arm's peak acceleration is $a = 5\ \text{m/s}^2$, and a safety factor of 2 is applied.

The required total friction force is:

$$2\mu F_n \ge SF \cdot m(g + a)$$

Substituting values:

$$m(g+a) = 0.4 \times (9.81 + 5) = 5.92\ \text{N}$$



$$2\mu F_n \ge 2 \times 5.92 = 11.85\ \text{N} \quad\Rightarrow\quad F_n \ge \frac{11.85}{0.8} \approx 14.8\ \text{N per finger}$$

The gripper must produce at least about 14.8 N of normal force per finger. Because the cup is wet and contaminated in service, the effective $\mu$ can fall well below dry values, so real designs verify friction on wet, soiled surfaces. Magnetic or mechanically keyed coupling avoids relying on friction entirely.

#### Attach Sequence Control

A robot controller generally runs a finite-state sequence per cow. The sketch below shows a retry-limited attach loop with a stubbed sensor and arm. Real controllers add force limits, kick detection, vacuum checks, and abort paths. Treat it as an illustration, not a vendor implementation.

```python
class StubArm:
    def __init__(self):
        self.attempts = {}

    def detect_teat(self, teat: str) -> bool:
        n = self.attempts.get(teat, 0) + 1
        self.attempts[teat] = n
        return (teat != "RR") or n >= 2   # RR needs a second look

    def attach(self, teat: str) -> bool:
        return True


def run_cycle(arm, teats=("LF", "RF", "LR", "RR"), max_retries=3):
    log = ["IDENTIFY", "PREPARE"]
    attached = []
    for teat in teats:
        for attempt in range(1, max_retries + 1):
            if arm.detect_teat(teat) and arm.attach(teat):
                log.append(f"ATTACH {teat} (attempt {attempt})")
                attached.append(teat)
                break
            log.append(f"RETRY {teat} (attempt {attempt} failed)")
        else:
            log.append(f"SKIP {teat}: flag for attendant")
    log += ["MILK", "DETACH", "DIP", "EXIT"]
    return attached, log


attached, log = run_cycle(StubArm())
print("\n".join(log))
```

**Output**



```
IDENTIFY
PREPARE
ATTACH LF (attempt 1)
ATTACH RF (attempt 1)
ATTACH LR (attempt 1)
RETRY RR (attempt 1 failed)
ATTACH RR (attempt 2)
MILK
DETACH
DIP
EXIT
```

### Teat Preparation and Post-Milking Tools

- **Cleaning and stimulation:** Rotating brushes, cleaning cups that use water or air-water pulses, and combined stimulation cycles remove dirt and prompt oxytocin release for milk letdown. Brush heads are wear items and must be sanitized between cows.
- **Pre-dip applicators:** Spray nozzles or dip cups apply a germicide before attachment.
- **Post-dip sprayers:** After cluster removal, a nozzle on the arm or a fixed manifold sprays the teat with an approved germicide (iodine-based, chlorhexidine, lactic acid, and others, subject to regional regulation). Coverage depends on nozzle pattern, spray angle, and teat position, so the sprayer must be coordinated with the arm's teat-position data.
- **Cup flush and backflush:** Cups and liners are rinsed or disinfected between animals to limit cross-contamination. Specific procedures are manufacturer-defined.

### In-Line Sensing and Milk Quality

Sensors embedded in the milk path and tool head provide both quality control and process feedback.

| Sensor | Typical Measurement | Use |
| --- | --- | --- |
| Milk flow meter (optical, electromagnetic, or weighing) | Instantaneous and total yield | Yield recording, cluster removal trigger |
| Conductivity probe | Electrical conductivity of milk | Early indicator for udder health screening |
| Colorimetric or optical sensor | Milk color | Blood or abnormal milk detection |
| Temperature sensor | Milk temperature | Health indicator, process control |
| NIR analyzer | Fat, protein, lactose | Compositional monitoring |
| Vacuum transducers | Claw and line vacuum | Fluctuation and slip detection |

**Automatic cluster removal (ACR)** typically detaches the cluster when milk flow drops below a set threshold for a defined delay. Thresholds in the range of about 0.2 to 0.5 kg/min are commonly cited for conventional systems, but the actual setting depends on the system and herd practice. Over-milking raises teat-end stress, and early removal leaves milk behind, so the threshold is a tuned parameter.

### Rotary and Parlor Automation

Rotary parlors move cows on a rotating platform past a worker or robot station. Robotic rotary installations place attach arms alongside the platform so each stall is served as it passes. Typical tooling considerations are:

- **Moving-target attach:** The arm must compensate for platform motion, so timing and tracking become part of the control problem.
- **Cup-magazine management:** Multiple units must be stocked, cleaned, and presented in sequence.
- **Stall geometry:** Fixed positioning relative to the platform simplifies teat location compared with a free-standing box, but cow size variation still matters.

Product families exist from several vendors in this category. Check each manufacturer's documentation for current configurations.

### Livestock Handling Tools

Most handling tooling controls animal position, flow, and identity rather than manipulating the animal. The main categories follow.

#### Restraint and Positioning

- **Self-locking feed barriers and headgates:** Hold animals for examination, breeding, or treatment.
- **Squeeze chutes and crushes:** Apply controlled lateral pressure. Load cells and pressure-limited actuators help prevent over-squeezing.
- **Tilt tables and hoof-trimming chutes:** Lift or rotate the animal to expose hooves.
- **Parlor stalls and breast rails:** Position cows for milking.

#### Sorting and Routing

- **Smart gates:** RFID readers, gate actuators, and logic rules route animals to milking, feeding, treatment, or pasture.
- **Traffic modes:** Free flow, guided flow (one-way gates), milk-first, and feed-first layouts, each trading cow freedom against throughput.
- **Drafting systems:** Sort animals into pens by weight, group, or treatment flag.

Animal identification commonly uses low-frequency RFID per ISO 11784 and ISO 11785, with 134.2 kHz full-duplex (FDX-B) and half-duplex (HDX) technologies.

#### Weighing and Measurement

- **Walk-over and platform scales** with load cells.
- **Vision-based systems** for body condition scoring and gait analysis for lameness detection. [Unverified] Accuracy varies by system and herd conditions.
- **Activity and rumination collars or ear tags** for heat and health monitoring.

#### Intervention Tools

- **Needle-free and automatic injectors** for vaccination, usually integrated into a chute or passage.
- **Applicators:** Ear-tag applicators, spray stations, and hoof baths.
- **Treatment stations:** A gate and restraint combination that holds a flagged animal for a specific procedure.

#### Mobile Robots

Mobile platforms handle chores around the animals rather than the animals themselves. Examples are feed pushers, manure scrapers, and poultry-house robots that collect floor eggs or monitor birds. Their tooling is a blade, pusher, brush, or sensor boom rather than a gripper.

#### Poultry and Egg Handling End-Effectors

- **Vacuum cup and soft-finger grippers** pick eggs in packing and hatchery lines. Cup geometry and vacuum level are chosen to avoid shell cracks.
- **In-ovo injection heads** pierce the shell of incubating eggs and deliver a vaccine or other agent. Needle sanitization between eggs and precise depth control are the main design issues.
- **Chick handling** in hatcheries relies on conveyors, gentle transfer chutes, and vision-based sorting rather than gripping.

### Animal-Centered Design Principles

Livestock behavior shapes tool design as much as mechanical requirements do.

- **Flight zone and point of balance:** Animals move away from perceived threats, and approach angle relative to the shoulder influences direction of movement. Handling layouts therefore use curved races with solid sides and avoid forcing animals toward a visible dead end.
- **Noise:** Sudden or high-frequency noises startle animals. Pneumatic exhaust hiss is a well-known problem, so mufflers and quiet valves are common on pneumatic tooling.
- **Visual distractions:** Reflections, shadows, and moving objects can cause balking. Smooth lighting and non-reflective surfaces help.
- **Force limits:** Restraint and robotic contact use compliance, pressure limiting, and quick-release to avoid injury.
- **Positive association:** In voluntary systems, feed rewards and low-stress experiences encourage repeat visits. Painful or frightening events can reduce voluntary participation. [Inference] This is a primary reason AMS arms are designed for gentle, predictable motion.

### Materials, Hygiene, and Environmental Protection

- **Food-contact materials:** Stainless steel 304 or 316, and elastomers and polymers that meet applicable regulations. Examples include FDA 21 CFR 177.2600 for repeated-use rubber articles and EU Regulation 1935/2004 for materials in contact with food.
- **Ingress protection:** Washdown environments often call for high IP ratings. IP69K, defined for high-pressure, high-temperature water jets, is commonly specified for exposed electronics and actuators.
- **Corrosion and chemical resistance:** Milking equipment is exposed to acidic and alkaline cleaners, chlorine-based sanitizers, and teat dips.
- **Clean-in-place (CIP):** Milk-contact circuits are cleaned by circulating water, alkaline detergent, and acid solutions at specified temperatures and times. Regimens vary by manufacturer and local dairy regulations.
- **Design for cleanability:** Smooth surfaces, no dead legs, sloped drainage, and minimal crevices around joints and seals.

### Standards and Safety

| Standard | Subject |
| --- | --- |
| ISO 3918 | Milking machine installations: vocabulary |
| ISO 5707 | Milking machine installations: construction and performance |
| ISO 6690 | Milking machine installations: mechanical tests |
| ISO 20966 | Automatic milking installations: requirements and testing |
| ISO 11784 / ISO 11785 | RFID for animals: code structure and technical concepts |
| ISO 17532 | Data communication network for livestock farming (ISOagriNET) |
| ISO 13849 | Safety-related parts of machinery control systems |
| ISO 4254 | Agricultural machinery safety |
| IEC 60529 / ISO 20653 | Ingress protection ratings |

ICAR (the international animal-recording body) also publishes guidelines for milk recording and for approval of milking-related equipment. Standard editions and applicable regional regulations change, so confirm current versions before design or certification work.

Operator and animal safety requirements include guarded pinch points, emergency stops, safe behavior when power or air is lost (arm retracts or releases), and lockout procedures for service access.

### Throughput and Performance Metrics

Common performance indicators for robotic milking include:

- **Milkings per cow per day**, often in the range of about 2 to 3.
- **Box time per visit:** Milking time plus entry, preparation, and exit time.
- **Robot utilization:** The share of the day the robot is occupied.
- **Attach success rate** and **attach time**.
- **Failed or incomplete milkings** and **rejected visits**.

Robot utilization can be estimated as:

$$U = \frac{N_{\text{cows}} \cdot n_{\text{milk}} \cdot t_{\text{box}}}{1440}$$

where $N_{\text{cows}}$ is the herd size per robot, $n_{\text{milk}}$ is milkings per cow per day, and $t_{\text{box}}$ is minutes of box time per milking.

**Example**

With 60 cows, 2.8 milkings per cow per day, and 7.5 minutes of box time per milking:

$$U = \frac{60 \times 2.8 \times 7.5}{1440} = \frac{1260}{1440} = 0.875 = 87.5\%$$

This figure is illustrative. Actual herd size per robot, utilization targets, and box times depend on cow flow, genetics, feed strategy, and robot design. High utilization leaves little margin for downtime or cleaning cycles.

### Failure Modes and Troubleshooting

| Symptom | Possible Cause | Typical Response |
| --- | --- | --- |
| Teat not detected | Dirt or moisture on sensor, occluded teat, wrong prior coordinates | Clean sensor window, retry with wider search, flag cow |
| Repeated attach failures | Cow movement, kicking, poor teat position | Limit retries, release cow, flag for attendant |
| Cup kick-off | Poor attachment, vacuum drop, cow disturbance | Check liner fit, vacuum, and claw weight support |
| Liner slip or air admission | Worn liner, poor teat-liner fit, vacuum instability | Replace liner, check vacuum reserve, inspect cups |
| Incomplete milking | Early cluster removal, poor stimulation | Adjust removal threshold and preparation routine |
| Over-milking | Late cluster removal, flow sensor drift | Recalibrate flow sensor, review removal logic |
| High conductivity or abnormal milk alerts | Udder health problem, sensor fouling | Separate milk, inspect cow, clean sensor |
| Pneumatic arm drift or sluggish response | Air leak, contaminated filter, worn seals | Inspect air supply, replace seals and filters |
| Cow reluctance to enter | Noise, rough handling, poor feed reward | Inspect for startling noise, review gate and feed settings |

Behavior and failure rates vary by manufacturer, installation, and herd, so site-specific commissioning and monitoring are essential.

### Emerging Trends

- **Learning-based perception:** Deep networks for teat detection, body-condition scoring, and lameness detection.
- **Multi-modal sensing:** Fusing depth, infrared, and RGB imagery for robustness against dirt and lighting changes.
- **Soft and compliant end-effectors:** Reducing contact force and improving tolerance to animal motion. [Speculation] Soft grippers may become more common for cup handling and for egg and chick handling.
- **Per-quarter milk analysis:** Sensors that evaluate each quarter's milk for early health signals.
- **Integrated herd analytics:** Linking tool-level data (attach times, flow curves, vacuum traces) to herd health and productivity models.
- **Hygiene automation:** More automated liner and brush disinfection, and reduced chemical use through better dosing control.

**Conclusion**

Milking and livestock handling tools combine hygienic, food-contact hardware with animal-aware motion control and sensing. Successful designs treat the animal as a variable, moving, sentient part of the system. They keep forces low, motion predictable, and noise limited, and they use sensors and data to adapt to individual animals. Standards such as ISO 5707 and ISO 20966 define baseline performance and testing, while manufacturer documentation governs the specifics of any given installation.

**Related Topics**

- Teat detection with 3D vision and machine learning
- Pneumatic actuator design and noise control in barn environments
- Soft grippers for food and agricultural handling
- Clean-in-place cycle design and validation
- Milk quality sensors and herd health analytics
- RFID and ISOagriNET data integration
- Rotary parlor robotics and moving-target attachment
- Poultry in-ovo injection and egg handling automation
- Animal welfare and handling facility design
- Functional safety for agricultural robots (ISO 13849)