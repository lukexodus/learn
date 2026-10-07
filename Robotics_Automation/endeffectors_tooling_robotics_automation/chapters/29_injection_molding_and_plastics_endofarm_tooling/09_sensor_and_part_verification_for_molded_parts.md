## Sensor and Part Verification for Molded Parts


### Overview

**Sensor and part verification** is the set of sensing, signal-processing, and decision-logic functions that confirm, on every cycle, that the **end-of-arm tooling (EOAT)** has actually acquired, held, and released the correct molded parts, runners, inserts, or labels, and that the parts are acceptable enough to be passed downstream. In an injection molding cell it serves two distinct purposes:

- **Mold protection (safety-critical):** Confirm that nothing remains in the open mold, and that every insert or label that should be loaded is present and seated, **before** the machine is allowed to close. A part left in the mold, a dropped sprue, or a missing insert can crush a cavity worth tens or hundreds of thousands of dollars.
- **Quality gating (process-critical):** Confirm that parts are complete, correctly oriented, free of gross defects, and traceable to a cavity, so bad parts are diverted instead of packed.

These two purposes have different consequences when they fail, and should be designed and validated differently. A missed quality defect ships a bad part. A missed mold-protection fault destroys tooling and can create a hazard.

Verification happens at several points in the cycle:

| Stage | Question Answered | Typical Sensors |
| --- | --- | --- |
| **Before entry** | Is the tool empty, correctly mounted, and are utilities healthy? | Lock-state, tool ID, vacuum/air pressure switches |
| **At pickup (in mold)** | Is every cavity's part now held by the tool? | Vacuum pressure, gripper position, fiber-optic/proximity part-present |
| **At exit** | Is the mold actually clear? | Part-present re-check, mold-area light curtain or beam sensors (where used) |
| **In transit** | Did a part drop? | Vacuum monitoring during travel, presence re-check |
| **At deposit** | Did every part release? | Part-absent confirmation, deposit-zone sensors |
| **Downstream** | Is the part good? | Vision, weight, gauging, leak or functional tests |
| **Loading (labels/inserts)** | Is each item present, oriented, and seated before the mold closes? | Fiber-optic, inductive, vision, vacuum level |

**Key Points**

- Treat **mold protection** as a safety-related function with defined diagnostic coverage, redundancy where required, and fail-safe defaults. Treat **quality gating** as a statistical process with false-accept and false-reject rates that must be measured.
- Use **direct** presence sensing (something looks at or touches the part) in preference to **inferred** presence (vacuum level, gripper stroke) whenever a miss would damage the mold. Inferred signals can be fooled, for example by a vacuum cup sealing on a runner fragment.
- A sensor reading is only as good as its **validation**: mounting rigidity, aiming, contamination tolerance, response time, and a defined behavior on signal loss.
- Every verification result should be tied to a **cavity and level identity** so faults can be diagnosed and traced.
- Values and behaviors given here are typical. Verify against sensor datasheets, the machine interface manual, the plant's risk assessment, and trials on real parts.

---

### Verification Architecture

```mermaid
flowchart TD
    A["Cycle start: tool at standby"] --> B{"Pre-entry checks: tool locked, ID match, utilities OK, tool empty?"}
    B -- "No" --> Z["Block entry, alarm"]
    B -- "Yes" --> C["Enter mold, grip parts / runner"]
    C --> D["Inferred checks: vacuum level, gripper position"]
    D --> E["Direct checks: part-present sensors per cavity"]
    E --> F{"All required items confirmed?"}
    F -- "No" --> G{"Retry allowed?"}
    G -- "Yes" --> C
    G -- "No" --> Y["Stop, hold mold open, alarm with cavity ID"]
    F -- "Yes" --> H["Exit mold"]
    H --> I{"Exit re-check: still held, mold clear?"}
    I -- "No" --> Y
    I -- "Yes" --> J["Signal mold area free, mold may close"]
    H --> K["Transit with vacuum monitoring"]
    K --> L["Deposit and release"]
    L --> M{"Parts released? Deposit zone confirmed?"}
    M -- "No" --> Y
    M -- "Yes" --> N["Quality gate: vision, weight, gauge"]
    N --> O{"Pass?"}
    O -- "Yes" --> P["Good-part path: stack, pack, convey"]
    O -- "No" --> Q["Reject path, log cavity and reason"]
```

The architecture separates **hard gates** (the mold cannot close without them) from **soft gates** (the part is diverted or flagged but production continues).

---

### Sensing Technologies

#### 1. Vacuum Pressure Sensing (Inferred Presence)

A pressure switch or analog transducer on the vacuum line reports whether the cup is sealed against a part.

- **Pressure switch:** a single threshold, low cost, a binary signal.
- **Analog vacuum sensor:** a continuous reading that supports trending, leak detection, and diagnostics.

**Interpretation:** An open (unsealed) cup draws little vacuum because air leaks through freely. A sealed cup reaches a deeper vacuum. The difference is the presence signal:

$$\Delta p_{presence}=p_{sealed}-p_{open}$$

Set the switching threshold between the two, with margin for supply variation:

$$p_{threshold}\approx p_{open}+k\,\left(p_{sealed}-p_{open}\right),\qquad 0.3\le k\le 0.7$$

[Inference] The mid-range $k$ values are a common starting point, but the best setting depends on leakage, part porosity, and generator characteristics, so determine it by measurement.

**Example**

With a generator at a given supply pressure, an open cup stabilizes at about 8 kPa below atmosphere, and a sealed cup on a part reaches 55 kPa below atmosphere. With $k=0.5$:

$$p_{threshold}\approx 8+0.5\times(55-8)=31.5\ \text{kPa}$$

**Output:** Switch at about 31.5 kPa of vacuum. A partially sealed cup (for example, a cup on a part edge) may read 25 kPa and be correctly rejected, while a fully sealed cup reads 55 kPa and is accepted.

**Strengths:** Already present in the vacuum circuit, no extra hardware at the cup, also detects drops during transit.

**Weaknesses:**

- It senses a **seal**, not a **part**. A cup can seal on flash, a runner fragment, or a different part.
- Porous or textured parts may never reach the threshold.
- Response time depends on circuit volume, so slow circuits delay confirmation:

$$t_{evac}\approx\frac{V}{Q}\ln\!\left(\frac{p_{0}}{p_{t}}\right)$$

[Inference] This is a lower bound, because real generators lose flow as vacuum deepens.

**Per-cup vs. per-zone sensing:** A zone sensor covering several cups cannot tell which cup failed, and one good cup can mask several bad ones if the threshold is set loosely. Use per-cup sensing where a single missed part is unacceptable.

#### 2. Gripper Position Sensing (Inferred Presence)

Magnetic reed, Hall-effect, or analog position sensors on a gripper report jaw opening.

| Jaw State | Typical Meaning |
| --- | --- |
| Fully open | Not yet closed |
| Intermediate (stopped at expected width) | Part held |
| Fully closed | Closed on nothing: **missed part** |

The expected intermediate window is set from the part's dimension with tolerance:

$$w_{min}\le w_{jaw}\le w_{max},\qquad w_{nom}\pm\Delta w$$

**Weakness:** A different object or debris of similar width can produce a valid reading, and a part that is held but deformed or rotated may fall outside the window. Analog or electric-gripper feedback (width and force) gives better discrimination than a single switch.

#### 3. Fiber-Optic and Photoelectric Sensors (Direct Presence)

Photoelectric sensors detect a part by reflection or beam interruption. Fiber-optic heads allow very small sensing tips to be mounted close to the part in tight tooling.

| Mode | Principle | Best For | Limitations |
| --- | --- | --- | --- |
| **Through-beam** | Emitter and receiver on opposite sides, part breaks the beam | Reliable detection of opaque parts, long range | Needs access on both sides; transparent parts may pass light |
| **Retro-reflective** | Reflector returns the beam | Moderate range, simpler mounting | Shiny parts can false-trigger; transparent parts are difficult |
| **Diffuse (proximity) reflective** | Part reflects the emitter's light back | One-sided access, close range | Sensitive to color, gloss, and background |
| **Background suppression (BGS)** | Triangulation ignores objects beyond a set distance | Part in front of a bright or variable background | Needs a defined sensing distance |
| **Polarized retro-reflective** | Filters out direct reflections from shiny parts | Glossy parts, polished plastics | Needs a prismatic reflector |
| **Luminescence / contrast** | Detects mark or color difference | Labels, colored regions | Environment-dependent |

**Challenges specific to plastics:**

- **Clear and translucent parts** (syringes, lenses, clear packaging) transmit light, so standard through-beam sensors can fail. Use sensors designed for transparent objects, or detect by edge refraction or a retro-reflective setup with polarization. [Inference] Results vary strongly with part geometry, wall thickness, and surface condition, so test with real parts.
- **Glossy and mirror-finish surfaces** reflect unpredictably. Polarized or background-suppression modes help.
- **Dark and black parts** absorb light, reducing diffuse return signal.
- **Dust, mold release, and resin fog** coat optics over time and reduce signal margin.

**Signal margin (excess gain)**

$$\text{Excess gain}=\frac{I_{received}}{I_{threshold}}$$

A margin well above 1 tolerates contamination. [Inference] Many installers target an excess gain of several times the threshold in dirty environments, but the actual requirement depends on the sensor and the process. Monitor the margin through sensor diagnostics and alarm when it falls.

#### 4. Inductive and Capacitive Proximity Sensors

- **Inductive sensors** detect metal. They are well suited to verifying **metal inserts** (threaded inserts, pins, terminals) in a nest or on a mold pin, and to checking gripper or cylinder positions. Switching distance depends on target material and size, and is reduced for non-ferrous metals compared with steel. [Inference] Use the manufacturer's correction factors.
- **Capacitive sensors** can detect non-metallic objects, including plastics, and can sense through thin walls. They are sensitive to moisture, contamination, and nearby objects, and need careful adjustment.

#### 5. Contact and Mechanical Sensing

Spring-loaded plungers, limit switches, and touch probes detect presence by contact. They are robust and simple but can mark parts, wear, and respond slowly. They are used for large, rigid parts and as backup sensing.

#### 6. Ultrasonic and Distance Sensors

Ultrasonic and laser distance sensors measure distance to an object and can verify presence, stack height, or tray fill. They suit transparent or irregular objects where optical switching is unreliable, at the cost of size and a larger minimum range.

#### 7. Vision Systems

Cameras and processing software (2D, and 3D where needed) detect presence, orientation, position, and defects.

| Task | Typical Vision Method |
| --- | --- |
| Presence per cavity | Blob or pattern detection in a region of interest |
| Orientation and position | Pattern matching, edge detection, with offset feedback to the robot |
| Short shots, flash, burn marks | Contrast, area, and shape analysis, or trained classification |
| Dimensional checks | Calibrated edge measurement (accuracy depends on optics and calibration) |
| Label and print verification | OCR, code reading, color checks |
| Cavity identification | Reading molded cavity numbers or marks |
| Foreign material and contamination | Anomaly detection, comparison to a golden reference |

**Lighting is usually the decisive factor.** Backlighting suits silhouettes of opaque parts, dark-field and dome lighting reveal surface defects, and polarized light helps with glossy surfaces. Clear parts often need specialized lighting. [Inference] Plan for lighting and optics trials with actual parts before committing to a vision design.

**Vision cycle-time impact**

$$t_{vision}=t_{trigger}+t_{exposure}+t_{transfer}+t_{processing}+t_{result}$$

Vision should happen **outside the mold** where it does not extend the mold-open window, for example during transit, at a deposit station, or during the next cycle's cooling time. If vision gates mold closing (for example, verifying inserts loaded), its time adds directly to in-mold time.

**Inline vs. offline:** Inline checks protect the process and divert rejects immediately. Offline checks (sampling by CMM, gauges, or lab tests) verify dimensions and properties that inline systems cannot measure.

#### 8. Weight Verification

In-line scales weigh a part, a tray, or a full shot. Weight is a strong indicator of short shots and missing material, and also detects a missing cavity when weighing a group.

$$m_{lower}\le m_{measured}\le m_{upper}$$

Limits are often set statistically from process capability data:

$$m_{limits}=\bar{m}\pm k\,\sigma$$

where $\bar{m}$ is the mean part (or group) mass, $\sigma$ is the standard deviation, and $k$ is chosen to balance false rejects and false accepts (commonly 3 for a first estimate). [Inference] For group weighing, a missing small part may be smaller than the natural variation of the total, so group weighing is a coarse check unless the resolution is high relative to part mass.

**Example**

A cavity part has $\bar{m}=7.50\ \text{g}$ and $\sigma=0.04\ \text{g}$. With $k=3$:

$$m_{limits}=7.50\pm 0.12=7.38\ \text{to}\ 7.62\ \text{g}$$

A 16-cavity group has total mean 120.0 g and group $\sigma=0.16\ \text{g}$ (assuming independent variation, $\sigma_{group}\approx\sqrt{16}\times 0.04=0.16\ \text{g}$). A missing 7.5 g part is $7.5/0.16\approx 47\sigma$ away, easily detected, but a short shot of 0.3 g on one part is only about 1.9σ, which group weighing would often miss.

**Output:** Group weight reliably flags **missing parts** but not subtle **short shots** on a single cavity. Use per-part weighing or vision for that.

#### 9. Other Verification Methods

- **Leak and flow testing:** for valves, caps, and sealed components.
- **Functional tests:** fit, force, torque, or electrical continuity.
- **Spectral and color checks:** for color consistency and material verification.
- **Barcode and data-matrix readers:** for traceability and label presence.
- **RFID:** for tool, tray, and lot identification.

---

### Mold Protection Verification

This is the most safety-critical use of sensing. The question is: **Is the mold empty and ready to close?**

#### Design Principles

1. **Use direct sensing for the final check** where practical. A fiber-optic or proximity sensor that looks at the part on the tool, or a sensor that looks into the mold, is stronger evidence than a vacuum level alone.
2. **Combine independent signals** for critical holds, for example vacuum level **and** a direct presence sensor. Diverse methods fail in different ways, which lowers the chance of a common miss.
3. **Re-check at exit.** A part can drop during retraction. Confirm presence again just before declaring the mold clear.
4. **Make the safe state the default.** Loss of sensor power, cable break, or signal fault must be interpreted as **not present** or **not clear**.
5. **Cover every cavity.** In multi-cavity and stack molds, every cavity on every level needs verification.
6. **Verify the sensors themselves.** Include self-test or known-state checks (for example, the sensor must see "absent" when the tool is empty at standby, and "present" when loaded).

$$\text{Mold clear}=\bigwedge_{l=1}^{L}\ \bigwedge_{c=1}^{n}\ \text{held}_{l,c}\ \wedge\ \text{runner held}\ \wedge\ \text{exit re-check OK}\ \wedge\ \text{sensors healthy}$$

#### Fail-Safe Signal Behavior

Use sensors and wiring such that a fault is detected:

| Design Choice | Rationale |
| --- | --- |
| Normally-closed wiring for "held" signals, where appropriate | A broken wire reads as "not held", which is the safe interpretation |
| Dual-channel or complementary outputs | Detects stuck or shorted outputs |
| Signal-state plausibility checks | A sensor that never changes state across many cycles is probably failed |
| Watchdog timers on verification steps | A missing confirmation is a fault, not an assumption |

[Inference] Whether a mold-protection function counts as safety-related under **ISO 13849-1** depends on the plant's risk assessment. Mold protection is often treated as a machine-protection function rather than a personnel-safety function, but the classification and required performance level should come from a documented risk assessment, not from assumption.

#### Mold-Area-Free Logic

The robot reports **mold area free** to the machine only after verification passes. A common pattern:

```mermaid
flowchart TD
    A["Robot exits mold gap"] --> B{"Robot physically outside mold area?"}
    B -- "No" --> Z["Withhold signal"]
    B -- "Yes" --> C{"All holds confirmed at exit?"}
    C -- "No" --> Y["Withhold signal, alarm, flag cavity"]
    C -- "Yes" --> D{"Sensor health OK? Signals plausible?"}
    D -- "No" --> Y
    D -- "Yes" --> E["Send mold area free to machine"]
    E --> F["Machine closes mold"]
```

Machine-robot interfaces commonly follow **Euromap 12**, **Euromap 67 / 67.1**, **Euromap 73**, or **SPI AN-102**. Signal names and numbering vary by standard and version, so confirm against the machine's interface manual. [Inference] Some interfaces provide a dedicated "reject" or "part not removed" output, which stops the machine from closing and is the correct way to report a verification failure.

---

### Insert and Label Verification

For loading processes (see in-mold labeling and insert loading), verification must confirm the item is **present, correct, oriented, and seated** before the mold closes.

| Check | Typical Method |
| --- | --- |
| **Presence at pickup** | Fiber-optic, inductive (metal), or vision at the feeder, before the tool picks |
| **Orientation** | Vision, or mechanical orientation features at the feeder, with a check |
| **Correct type** (right insert for this mold) | Inductive size discrimination, vision, or code reading |
| **Held on tool** | Vacuum level, magnet sensor, or direct presence |
| **Seated in mold** | Proximity sensors in the mold, tool-mounted sensors that look at the cavity, or vacuum level in the mold's retention ports |
| **Double pick** | Weight, thickness sensing, or vision |
| **Label position** | Vision on the label before and after placement, or sensors detecting edge location |

**Seating verification** often needs sensors **in the mold**. Those sensors must tolerate heat, pressure, and flash. [Inference] Mold-mounted sensors require coordination with the mold maker, and sensor wiring routes through the mold's service connections.

**Double-loaded items** are a major mold-damage risk, because two inserts stacked in one position prevent proper closing. Detect them by thickness, height, or weight checks, not just presence.

---

### Quality Gating and Reject Handling

#### Statistical Behavior of Gates

Every inspection has two error types:

- **False accept (escape):** a bad part passes.
- **False reject:** a good part is rejected.

For a defect rate $d$, a detection probability $P_{det}$, and a false-reject probability $P_{fr}$ on good parts, the escape rate per part and the good-part loss rate are:

$$r_{escape}=d\,(1-P_{det}),\qquad r_{loss}=(1-d)\,P_{fr}$$

**Example**

$d=0.5\%$, $P_{det}=95\%$, $P_{fr}=0.2\%$:

$$r_{escape}=0.005\times 0.05=0.00025=250\ \text{ppm},\qquad r_{loss}=0.995\times 0.002\approx 0.2\%$$

**Output:** 250 ppm of parts escape, while about 0.2% of good parts are wrongly rejected. Tightening thresholds to catch more defects raises false rejects, so the thresholds should be tuned using labeled samples of known good and known bad parts, with the cost of each error type considered. [Inference] The detection rate must be validated on real defect samples, because a rate claimed for ideal samples often drops in production.

#### Challenge Testing

Periodically present **known-bad samples** (a deliberately short shot, a part with flash, a missing feature) and **known-good samples** to the system and confirm correct reaction. For regulated products, this challenge testing is typically part of process validation, with documented acceptance criteria.

#### Reject Handling

- **Divert with confidence:** The robot places a flagged part in a reject container, separate from the good path, with positive confirmation that it reached the reject position.
- **Prevent re-entry:** The reject container should be physically separated and, for regulated products, locked or labeled.
- **Log the reason:** Record the failed check, cavity, level, and time.
- **Escalate on trends:** A single reject may be noise, but repeated rejects from one cavity indicate a mold or process problem. Define alarm thresholds, for example a number of consecutive or total rejects per cavity within a time window.
- **Track sampled and quarantined lots** in line with the quality system.

---

### Cavity Identification and Traceability

Verification data is most useful when tied to a source.

| Scheme | Description | Notes |
| --- | --- | --- |
| **Position tracking** | Preserve cavity order through the tool, deposit sequence, and tray slot | Needs correct mapping and tray-presence checks |
| **Molded cavity marks** | Numbers or codes molded into each cavity's parts | Read by vision or by operators; may not be allowed on cosmetic surfaces |
| **Level separation** | In stack molds, route each level's parts separately | Helps isolate level-specific problems |
| **Per-cavity data log** | Store sensor and inspection results by cavity and shot counter | Supports statistical analysis and traceability |
| **Lot and tray ID** | RFID or barcode on trays and containers | Links parts to a production record |

[Inference] Required traceability depth depends on customer and regulatory requirements, and is usually strictest for medical and automotive parts.

---

### Sensor Installation and Integration

#### Mounting and Aiming

- Mount sensors on **rigid** brackets. Vibration and tool bounce cause intermittent faults.
- Provide **adjustment with lock-down** and a defined reference, so aim can be restored after maintenance. Where possible, use fixed, dowel-located mounts that do not need adjustment.
- Protect cables with strain relief and routing away from pinch points and hot surfaces.
- Shield optics from **resin fog, mold release spray, and dust**. Use air purge shields where contamination is heavy, but make sure purge air does not disturb parts or bring particles into a cleanroom.
- Keep sensors away from **radiated heat** from the mold and hot runner. Check the sensor's temperature rating, and use heat shields or remote amplifiers (fiber-optic) where needed.

#### Response Time and Timing

A sensor and its signal path must respond fast enough for the cycle:

$$t_{response}=t_{sensor}+t_{filter}+t_{IO}+t_{PLC\ scan}+t_{logic}$$

The verification must complete before the tool exits, or before the mold-area-free signal is due:

$$t_{grip}+t_{response}\le t_{exit\ start}$$

Debouncing and filtering reduce false triggers from vibration, but add delay. Use the shortest filter that gives stable results.

**Moving-part detection:** If a part passes the sensor while the tool moves, the detection window depends on speed and part length:

$$t_{detect}=\frac{l_{part}}{v_{tool}}$$

**Example**

Part length 20 mm, tool speed 1.5 m/s:

$$t_{detect}=\frac{0.020}{1.5}=13.3\ \text{ms}$$

**Output:** The sensor and input chain must respond within a few milliseconds to be sure of seeing the part. Standard PLC scan times of 10 ms or more may miss it, so use a fast input, a hardware latch, or sample while the tool is stationary.

#### Signal Types and Communication

| Interface | Notes |
| --- | --- |
| **Discrete (PNP/NPN) outputs** | Simple, robust, widely used; one signal per sensor |
| **IO-Link** | Digital point-to-point link: carries process data, diagnostics, and parameters; supports remote configuration, parameter backup on tool change, and excess-gain monitoring |
| **Analog (4–20 mA, 0–10 V)** | For vacuum, distance, or weight; subject to noise |
| **Fieldbus (PROFINET, EtherNet/IP, EtherCAT, others)** | Vision and smart sensors, and IO hubs on the tool |
| **Smart camera / vision controller** | Own processing; reports results to the robot or PLC |

On a **quick-change** tool, a tool-mounted IO-Link or fieldbus hub reduces the number of signal pins through the coupling and allows sensor parameters to be stored per tool.

#### Calibration and Thresholds

- Record sensor settings (thresholds, distances, teach values) per tool and mold.
- Perform a **teach** or calibration at setup, with parts in place, and again after any change.
- Review thresholds when part, resin, color, or lighting changes, because a color change can alter optical sensor response.

---

### Sensor Selection Guide

| Verification Need | First Choice | Backup or Complement |
| --- | --- | --- |
| Opaque plastic part held by a cup | Fiber-optic diffuse or BGS sensor at the tool | Per-cup vacuum sensing |
| Clear plastic part | Sensor designed for transparent objects, or vision | Vacuum level, gripper position |
| Sprue or runner held by a gripper | Gripper position (intermediate window) | Fiber-optic presence near the jaws, check at exit |
| Metal insert on the tool or mold pin | Inductive sensor | Vacuum or magnet-hold monitoring |
| Label on a vacuum plate | Vacuum level per zone, optical edge sensor | Vision |
| Drop detection in transit | Continuous vacuum monitoring | Presence re-check at deposit |
| Short shot or missing material | Weight, vision | Cavity pressure data from the machine |
| Flash, burn marks, surface defects | Vision with suitable lighting | Operator audit sampling |
| Cavity identity | Position tracking, vision of cavity marks | Level separation |
| Tool correctness | RFID or IO-Link tool ID | Coded pins |

---

### Safety Considerations

- **Mold protection is a critical function.** Define its required performance through a documented risk assessment, and design the sensing, wiring, and logic to match. [Inference] Where it is treated as a safety-related control function, performance levels from ISO 13849-1 and the requirements of ISO 20430 may apply.
- **Never bypass verification** without a controlled, authorized procedure. Bypass switches that remain set unnoticed are a common cause of crushed molds. If bypasses exist, they should be key-controlled, time-limited, alarmed, and logged.
- **Fail-safe defaults** apply to sensors, cables, power, and logic. A fault must read as "not verified".
- **Light curtains and area sensors** around the mold, where installed, are personnel-safety devices and follow ISO 13855 and ISO 13849-1 requirements. They are separate from part-present sensors.
- **Laser and LED hazards:** Vision and sensor lighting may include lasers or bright LEDs. Follow the device's class rating and eye-safety guidance.
- **Hot surfaces and radiated heat** affect sensor life and technician safety.
- **Electrostatic and cleanroom constraints** apply to sensors near open product (shed particles, purge air).
- **Applicable standards (verify current editions):** ISO 10218-1/-2, ISO 13849-1, ISO 20430, ANSI/PMMI B151.1, ISO 13855, and IEC 60204-1.

---

### Design Workflow

1. **Classify each verification need** as mold protection (hard gate) or quality gating (soft gate), and determine required integrity from a risk assessment.
2. **Collect inputs:** part geometry, material, color, surface finish, cavity layout, mold open stroke, tool layout, cycle target, environment (heat, dust, cleanliness).
3. **Choose sensing methods** per need, combining direct and inferred sensing where a miss is costly.
4. **Plan sensor placement** to give a clear, stable view with adequate margin, away from heat and contamination.
5. **Define the logic:** AND conditions, retry policy, timeouts, plausibility checks, and fail-safe defaults.
6. **Define the timing:** when each check occurs, how long it takes, and how it overlaps with motion.
7. **Design the communication path:** discrete, IO-Link, or fieldbus, and how it passes through the quick-change coupling.
8. **Define data logging:** per-cavity results, rejects, alarms, sensor health, and traceability links.
9. **Prototype and tune** on real parts, including worst-case parts (dark, glossy, clear, warm, deformed).
10. **Validate:** run long cycles, perform challenge tests (missing part per cavity, double pick, partial grip, unplugged sensor, lost air), and confirm that the mold cannot close in each fault case. Record the results.
11. **Document** sensor types, settings, thresholds, wiring, and test results, and place changes under change control.

---

### Common Failure Modes and Troubleshooting

| Symptom | Likely Causes | Typical Countermeasures |
| --- | --- | --- |
| Intermittent "part not present" faults | Sensor misaligned, dirty optics, vibration, marginal excess gain | Re-aim, clean, stiffen bracket, raise margin, add air purge, use IO-Link diagnostics |
| Part present but reported absent | Threshold too high, dark or clear part, aiming off | Re-teach, change sensor type, adjust distance, check lighting |
| Part absent but reported present | Sensor sees runner fragment, flash, background, or reflection | Use background suppression, restrict sensing zone, add second sensor, add vision |
| Vacuum reads "held" but no part (seal on debris) | Cup sealed on flash or runner piece | Add direct presence sensor, clean cups, check mold flash |
| Vacuum never reaches threshold on a held part | Porous or textured surface, worn cup, high leakage, slow circuit | Lower threshold with margin, replace cups, shorten lines, upgrade generator |
| Gripper reports held but sprue missing | Jaws closed on debris or a stub | Narrow the position window, add a presence sensor |
| Missed double-loaded insert | Presence-only sensing | Add height, weight, or vision check |
| False rejects increase after color or resin change | Optical response changed, lighting drift | Re-teach, adjust lighting, widen limits based on data |
| False accepts rise gradually | Lens contamination, lighting aging, drift | Clean, calibrate, schedule challenge tests, trend sensor margin |
| Fault only at high speed | Response time too slow, filter too long, tool bounce | Use faster inputs, sample at rest, stiffen tool, adjust filter |
| Cable or connector failures | Flex fatigue, heat, pinch | Use high-flex cable, strain relief, re-route, replace on schedule |
| Verification passes but mold still damaged | Missed part elsewhere in the mold (not on the tool), insert shifted after loading | Add mold-side or area sensing, verify seating, review coverage |
| Wrong tool accepted | No ID check | Add tool ID and program match interlock |
| Group weight check misses defects | Resolution too coarse for single-part variation | Use per-part weight or vision |

---

### Maintenance and Best Practices

- **Clean sensor optics and vision lenses** on a schedule suited to the environment, and record the cleaning.
- **Trend sensor health data** (excess gain, vacuum levels, response times) and alarm before the margin is exhausted, rather than after a failure.
- **Run periodic challenge tests** with known-bad samples and simulated faults, and include them in the preventive maintenance plan.
- **Replace sensors, cables, and connectors on a schedule,** particularly flexing cables and those near heat.
- **Back up sensor parameters** (IO-Link parameter servers, camera job files) and keep them under version control.
- **Re-teach after any change** to mold, resin, color, tool, or lighting.
- **Prevent unauthorized bypass:** control access to bypass functions, and log their use.
- **Keep spare sensors, fibers, and brackets** of the same model, so replacements behave identically.
- **Standardize sensor types and mounting patterns** across tools to reduce spares and errors.
- **Review reject and alarm data regularly** to find recurring problems by cavity, level, shift, or material lot.
- **Document each setup per mold:** sensor positions, thresholds, vacuum levels, and vision programs.

**Conclusion**

Sensor and part verification protects the mold and the product with two different disciplines. Mold protection is a fail-safe function built on direct and diverse sensing, exit re-checks, plausibility monitoring, and signals that default to "not verified" on any fault. Quality gating is a statistical function built on well-lit vision, weight and gauging, tuned thresholds, challenge testing, and cavity-level traceability. Reliable systems choose sensors to suit the part's material, color, and finish, mount them rigidly and protect them from heat and contamination, monitor sensor health instead of assuming it, and validate behavior under deliberate fault conditions on real parts before releasing the cell to production.

**Related Topics**

- Part-present sensing in multi-cavity and stack mold take-out
- Machine vision for injection molded parts: lighting, optics, and defect classification
- IO-Link sensors and tool-mounted IO hubs
- Fail-safe circuit design and ISO 13849-1 performance levels for molding cells
- Cavity pressure monitoring and process-data-based quality prediction
- Inline weighing, gauging, and statistical process control
- Insert, label, and double-pick detection
- Reject handling, quarantine, and traceability in regulated molding
- Machine-robot interfaces: Euromap 12/67/73 and OPC UA
- Quick-change tooling and sensor parameter management